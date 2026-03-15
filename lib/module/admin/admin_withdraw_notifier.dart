import 'dart:typed_data';

import 'package:apps/models/users_models.dart';
import 'package:apps/models/withdraw_models.dart';
import 'package:apps/network/network.dart';
import 'package:apps/pref/pref.dart';
import 'package:apps/repository/withdraw_repository.dart';
import 'package:apps/utils/colors.dart';
import 'package:apps/utils/dialog_custom.dart';
import 'package:apps/utils/dialog_loading.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class AdminWithdrawNotifier extends ChangeNotifier {
  final BuildContext context;

  AdminWithdrawNotifier({required this.context}) {
    init();
  }

  UsersModels? users;

  var isLoading = true;
  var list = <Item>[];

  // filter
  final statusOptions = const ["PENDING", "APPROVED", "REJECTED", "PAID"];
  String statusFilter = "PENDING";

  // action state
  bool isSubmitting = false;

  // paid dialog controllers
  TextEditingController payoutRef = TextEditingController();
  TextEditingController note = TextEditingController();
  Uint8List? proofBytes;
  String? proofFileName;
  String? proofUrl; // hasil upload endpoint

  Future<void> init() async {
    users = await Pref().getUser();
    await getList();
  }

  void setStatus(String status) {
    statusFilter = status;
    getList();
    notifyListeners();
  }

  Future<void> getList() async {
    if (users == null) return;

    isLoading = true;
    notifyListeners();

    try {
      final value = await WithdrawRepository.getWithdrawList(
        token,
        NetworkUrl.adminWithdrawList(),
        users!.loginToken,
        statusFilter,
        1,
        20,
      );

      list.clear();

      if (value['value'] == 1 && value['data'] != null) {
        final raw = value['data'];

        if (raw is Map<String, dynamic>) {
          final metaRaw = raw['meta'] ?? {};
          final itemsRaw = raw['items'] ?? [];

          // ===== sanitize meta =====
          final safeMeta = Map<String, dynamic>.from(metaRaw);

          int toInt(dynamic v) =>
              v == null ? 0 : int.tryParse(v.toString()) ?? 0;

          safeMeta['page'] = toInt(safeMeta['page']);
          safeMeta['per_page'] = toInt(safeMeta['per_page']);
          safeMeta['total'] = toInt(safeMeta['total']);
          safeMeta['total_pages'] = toInt(safeMeta['total_pages']);
          safeMeta['status_filter'] = (safeMeta['status_filter'] ?? '')
              .toString();

          // ===== sanitize items =====
          final safeItems = <Map<String, dynamic>>[];

          if (itemsRaw is List) {
            for (final e in itemsRaw) {
              if (e is! Map) continue;
              final m = Map<String, dynamic>.from(e);

              // int
              m['withdraw_id'] = toInt(m['withdraw_id']);
              m['amount_idr'] = toInt(m['amount_idr']);
              m['fee_idr'] = toInt(m['fee_idr']);
              m['net_amount_idr'] = toInt(m['net_amount_idr']);
              m['approved_by'] = toInt(m['approved_by']);
              m['paid_by'] = toInt(m['paid_by']);

              // string
              m['status'] = (m['status'] ?? '').toString();
              m['approved_at'] = (m['approved_at'] ?? '').toString();
              m['paid_at'] = (m['paid_at'] ?? '').toString();
              m['payout_ref'] = (m['payout_ref'] ?? '').toString();
              m['payout_proof_url'] = (m['payout_proof_url'] ?? '').toString();
              m['created_at'] = (m['created_at'] ?? '').toString();
              m['updated_at'] = (m['updated_at'] ?? '').toString();

              // nested Map wajib
              m['creator'] = m['creator'] ?? {};
              m['campaign'] = m['campaign'] ?? {};
              m['bank'] = m['bank'] ?? {};

              // nested minimum fields supaya model kamu gak crash
              final creator = Map<String, dynamic>.from(m['creator']);
              creator['user_id'] = toInt(creator['user_id']);
              creator['name'] = (creator['name'] ?? '').toString();
              creator['email'] = (creator['email'] ?? '').toString();
              m['creator'] = creator;

              final campaign = Map<String, dynamic>.from(m['campaign']);
              campaign['campaign_id_db'] = toInt(campaign['campaign_id_db']);
              campaign['title'] = (campaign['title'] ?? '').toString();
              m['campaign'] = campaign;

              final bank = Map<String, dynamic>.from(m['bank']);
              bank['bank_name'] = (bank['bank_name'] ?? '').toString();
              bank['bank_account_name'] = (bank['bank_account_name'] ?? '')
                  .toString();
              bank['bank_account_number'] = (bank['bank_account_number'] ?? '')
                  .toString();
              m['bank'] = bank;

              safeItems.add(m);
            }
          }

          final normalized = {'meta': safeMeta, 'items': safeItems};
          final model = WithdrawModels.fromJson(normalized);

          list.addAll(model.items);
        }
      }
    } catch (e) {
      debugPrint("Withdraw error: $e");
    }

    isLoading = false;
    notifyListeners();
  }

  String formatTanggalIndo(String input) {
    final safe = input.trim().replaceFirst(' ', 'T');
    final dt = DateTime.tryParse(safe);
    if (dt == null) return input;

    String two(int n) => n.toString().padLeft(2, '0');
    return "${two(dt.day)}/${two(dt.month)}/${dt.year} ${two(dt.hour)}:${two(dt.minute)}";
  }

  // ==========================
  // APPROVE / REJECT
  // ==========================
  Future<void> approve(int withdrawId) async {
    await decideWithdraw(withdrawId: withdrawId, action: "APPROVE");
  }

  Future<void> reject(int withdrawId) async {
    await decideWithdraw(withdrawId: withdrawId, action: "REJECT");
  }

  Future<void> decideWithdraw({
    required int withdrawId,
    required String action,
    String payoutRefValue = "",
    String payoutProofUrlValue = "",
  }) async {
    if (users == null) return;

    isSubmitting = true;
    notifyListeners();

    DialogCustom().showLoading(context);

    try {
      final value = await WithdrawRepository.decideWithdraw(
        token,
        NetworkUrl.adminWithdrawDecide(),
        users!.loginToken,
        withdrawId,
        action,
        note: note.text.trim(),
        payoutRef: payoutRefValue,
        payoutProofUrl: payoutProofUrlValue,
      );

      Navigator.pop(context);

      if (value is Map && (value['value'] == 1 || value['status'] == 1)) {
        note.clear();
        payoutRef.clear();
        proofBytes = null;
        proofFileName = null;
        proofUrl = null;

        await getList();
        CustomDialog.messageResponse(context, "Berhasil: $action");
      } else {
        CustomDialog.messageResponse(
          context,
          value['message']?.toString() ?? "Gagal",
        );
      }
    } catch (e) {
      Navigator.pop(context);
      CustomDialog.messageResponse(context, e.toString());
    } finally {
      isSubmitting = false;
      notifyListeners();
    }
  }

  // ==========================
  // PAID FLOW: Pick file -> upload -> decide PAID
  // ==========================
  Future<void> pickProofFile() async {
    final result = await FilePicker.platform.pickFiles(
      allowMultiple: false,
      withData: true,
      type: FileType.custom,
      allowedExtensions: ['jpg', 'jpeg', 'png', 'webp', 'pdf'],
    );

    if (result == null || result.files.isEmpty) return;

    final f = result.files.first;
    if (f.bytes == null) {
      CustomDialog.messageResponse(context, "Gagal ambil file bytes.");
      return;
    }

    proofBytes = f.bytes!;
    proofFileName = f.name;
    notifyListeners();
  }

  Future<void> uploadProof(int withdrawId) async {
    if (users == null) return;
    if (proofBytes == null || proofFileName == null) {
      CustomDialog.messageResponse(context, "Pilih file bukti dulu.");
      return;
    }

    DialogCustom().showLoading(context);

    try {
      final value = await WithdrawRepository.uploadWithdrawProof(
        token,
        NetworkUrl.withdrawProofUpload(),
        users!.loginToken,
        withdrawId,
        proofBytes!,
        proofFileName!,
      );

      Navigator.pop(context);

      if (value is Map && value['value'] == 1 && value['data'] != null) {
        // data: [ { withdraw_id, proof_url } ]
        final data = value['data'];
        if (data is List && data.isNotEmpty && data.first is Map) {
          final first = Map<String, dynamic>.from(data.first);
          proofUrl = (first['proof_url'] ?? '').toString();
          notifyListeners();
        }
      } else {
        CustomDialog.messageResponse(
          context,
          value['message']?.toString() ?? "Upload gagal",
        );
      }
    } catch (e) {
      Navigator.pop(context);
      CustomDialog.messageResponse(context, e.toString());
    }
  }

  Future<void> openPaidDialog(int withdrawId) async {
    // reset temp
    payoutRef.clear();
    note.clear();
    proofBytes = null;
    proofFileName = null;
    proofUrl = null;
    notifyListeners();

    await showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Mark as PAID"),
        content: StatefulBuilder(
          builder: (ctx, setState) => SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  "Payout Ref (wajib)",
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 6),
                TextField(
                  controller: payoutRef,
                  decoration: InputDecoration(
                    hintText: "contoh: TRF-123456",
                    isDense: true,
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.grey.shade300),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: colorPrimary),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  "Note (opsional)",
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 6),
                TextField(
                  controller: note,
                  minLines: 2,
                  maxLines: 4,
                  decoration: InputDecoration(
                    hintText: "Catatan admin (opsional)",
                    isDense: true,
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.grey.shade300),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: colorPrimary),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: isSubmitting
                      ? null
                      : () async {
                          await pickProofFile();
                          setState(() {});
                        },
                  child: Text(
                    proofFileName == null
                        ? "Pilih Bukti (jpg/png/webp/pdf)"
                        : "File: $proofFileName",
                  ),
                ),
                const SizedBox(height: 6),
                if (proofUrl != null && proofUrl!.isNotEmpty)
                  Text(
                    "Uploaded: $proofUrl",
                    style: const TextStyle(fontSize: 12, color: Colors.green),
                  ),
                const SizedBox(height: 10),

                // upload proof
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                  onPressed: isSubmitting
                      ? null
                      : () async {
                          await uploadProof(withdrawId);
                          setState(() {});
                        },
                  child: const Text(
                    "Upload Bukti",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: isSubmitting ? null : () => Navigator.pop(ctx),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
            onPressed: isSubmitting
                ? null
                : () async {
                    if (payoutRef.text.trim().isEmpty) {
                      CustomDialog.messageResponse(
                        context,
                        "payout_ref wajib diisi.",
                      );
                      return;
                    }
                    if (proofUrl == null || proofUrl!.isEmpty) {
                      CustomDialog.messageResponse(
                        context,
                        "Upload bukti dulu (proof_url kosong).",
                      );
                      return;
                    }

                    Navigator.pop(ctx); // tutup dialog
                    await decideWithdraw(
                      withdrawId: withdrawId,
                      action: "PAID",
                      payoutRefValue: payoutRef.text.trim(),
                      payoutProofUrlValue: proofUrl!,
                    );
                  },
            child: const Text(
              "Mark Paid",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
