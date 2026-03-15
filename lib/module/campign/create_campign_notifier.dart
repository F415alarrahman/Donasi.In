import 'dart:typed_data';

import 'package:apps/module/menu/menu_page.dart';
import 'package:apps/network/network.dart';
import 'package:apps/pref/pref.dart';
import 'package:apps/repository/campign_repository.dart';
import 'package:apps/utils/dialog_custom.dart';
import 'package:apps/utils/dialog_loading.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

class CreateCampaignNotifier extends ChangeNotifier {
  final BuildContext context;

  CreateCampaignNotifier({required this.context}) {
    getUser();
  }

  var isLoading = false;
  final keyForm = GlobalKey<FormState>();

  late String loginToken;

  // ===== Cover =====
  Uint8List? coverBytes;
  String? coverFileName;

  // ===== Form =====
  TextEditingController title = TextEditingController();
  TextEditingController description = TextEditingController();
  TextEditingController targetIdr = TextEditingController();
  TextEditingController startAt = TextEditingController();
  TextEditingController endAt = TextEditingController();

  // ===== Hardcode categories (sesuai tabel kamu) =====
  final List<Map<String, dynamic>> categories = const [
    {"id": 1, "name": "Kesehatan"},
    {"id": 2, "name": "Pendidikan"},
    {"id": 3, "name": "Bencana Alam"},
    {"id": 4, "name": "Sosial"},
    {"id": 5, "name": "Lingkungan"},
  ];

  int? selectedCategoryId;

  getUser() async {
    final user = await Pref().getUser();
    loginToken = user!.loginToken;
  }

  void selectCategory(int id) {
    selectedCategoryId = id;
    notifyListeners();
  }

  // ===== Dokumen Verifikasi =====
  Uint8List? ktpBytes;
  String? ktpFileName;

  Uint8List? selfieKtpBytes;
  String? selfieKtpFileName;

  Uint8List? kkBytes;
  String? kkFileName;

  // ===== Persetujuan =====
  bool agreeDataTruth = false;
  bool agreePersonalData = false;
  bool agreeAudit = false;

  Future<(Uint8List?, String?)> _pickImageOrFile() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['jpg', 'jpeg', 'png', 'pdf'],
      allowMultiple: false,
      withData: true,
    );

    if (result == null || result.files.isEmpty) {
      return (null, null);
    }

    final f = result.files.first;
    return (f.bytes, f.name);
  }

  Future<void> pickKtp() async {
    final result = await _pickImageOrFile();
    ktpBytes = result.$1;
    ktpFileName = result.$2;
    notifyListeners();
  }

  void removeKtp() {
    ktpBytes = null;
    ktpFileName = null;
    notifyListeners();
  }

  Future<void> pickSelfieKtp() async {
    final result = await _pickImageOrFile();
    selfieKtpBytes = result.$1;
    selfieKtpFileName = result.$2;
    notifyListeners();
  }

  void removeSelfieKtp() {
    selfieKtpBytes = null;
    selfieKtpFileName = null;
    notifyListeners();
  }

  Future<void> pickKk() async {
    final result = await _pickImageOrFile();
    kkBytes = result.$1;
    kkFileName = result.$2;
    notifyListeners();
  }

  void removeKk() {
    kkBytes = null;
    kkFileName = null;
    notifyListeners();
  }

  void setAgreeDataTruth(bool value) {
    agreeDataTruth = value;
    notifyListeners();
  }

  void setAgreePersonalData(bool value) {
    agreePersonalData = value;
    notifyListeners();
  }

  void setAgreeAudit(bool value) {
    agreeAudit = value;
    notifyListeners();
  }

  Future<void> pickCover() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.image,
      allowMultiple: false,
      withData: true, // penting untuk web
    );

    if (result == null || result.files.isEmpty) return;

    final f = result.files.first;
    coverBytes = f.bytes;
    coverFileName = f.name;
    notifyListeners();
  }

  void removeCover() {
    coverBytes = null;
    coverFileName = null;
    notifyListeners();
  }

  Future<void> pickDateTime(TextEditingController controller) async {
    // 1) pilih tanggal (kalender)
    final now = DateTime.now();
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 5),
    );

    if (pickedDate == null) return;

    // 2) pilih jam
    final pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(now),
    );

    if (pickedTime == null) return;

    final dt = DateTime(
      pickedDate.year,
      pickedDate.month,
      pickedDate.day,
      pickedTime.hour,
      pickedTime.minute,
    );

    controller.text = _formatDateTime(dt);
    notifyListeners();
  }

  String _formatDateTime(DateTime dt) {
    String two(int n) => n.toString().padLeft(2, '0');
    return "${dt.year}-${two(dt.month)}-${two(dt.day)} "
        "${two(dt.hour)}:${two(dt.minute)}:${two(dt.second)}";
  }

  void cek() {
    if (!keyForm.currentState!.validate()) return;

    if (selectedCategoryId == null) {
      CustomDialog.messageResponse(context, "Kategori wajib dipilih!");
      return;
    }

    if (coverBytes == null || coverFileName == null) {
      CustomDialog.messageResponse(context, "Cover image wajib dipilih!");
      return;
    }

    if (ktpBytes == null || ktpFileName == null) {
      CustomDialog.messageResponse(context, "Dokumen KTP wajib diunggah!");
      return;
    }

    if (selfieKtpBytes == null || selfieKtpFileName == null) {
      CustomDialog.messageResponse(
        context,
        "Selfie dengan KTP wajib diunggah!",
      );
      return;
    }

    if (kkBytes == null || kkFileName == null) {
      CustomDialog.messageResponse(context, "Dokumen KK wajib diunggah!");
      return;
    }

    if (!agreeDataTruth) {
      CustomDialog.messageResponse(
        context,
        "Kamu wajib menyetujui pernyataan kebenaran data.",
      );
      return;
    }

    if (!agreePersonalData) {
      CustomDialog.messageResponse(
        context,
        "Kamu wajib menyetujui pemrosesan data pribadi.",
      );
      return;
    }

    if (!agreeAudit) {
      CustomDialog.messageResponse(
        context,
        "Kamu wajib menyetujui proses verifikasi/audit.",
      );
      return;
    }

    simpan();
  }

  Future<void> _autoSyncCampaign({
    required int campaignIdDb,
    required String txHash,
  }) async {
    // coba 8x, interval 3 detik (total ~24 detik)
    for (int i = 0; i < 8; i++) {
      await Future.delayed(const Duration(seconds: 3));

      try {
        final res = await CampignRepository.syncCampaign(
          token,
          NetworkUrl.syncCampaign(),
          loginToken,
          campaignIdDb: campaignIdDb,
          txHash: txHash,
        );

        final v = res['value'] is int
            ? res['value']
            : int.tryParse(res['value'].toString()) ?? 0;
        if (v == 1) {
          // kalau sudah ACTIVE, stop
          final data = (res['data'] as List?) ?? [];
          if (data.isNotEmpty) {
            final st = (data.first['status'] ?? '').toString().toUpperCase();
            if (st == "ACTIVE") {
              return;
            }
          }
        }
      } catch (e) {
        Navigator.pop(context);
        CustomDialog.messageResponse(context, e.toString());
      }
    }
  }

  simpan() async {
    DialogCustom().showLoading(context);
    CampignRepository.createCampaign(
          token,
          NetworkUrl.createCampaign(),
          loginToken,
          selectedCategoryId.toString(), // ✅ tetap ngirim id kategori
          title.text.trim(),
          description.text.trim(),
          targetIdr.text.trim(),
          startAt.text.trim(),
          endAt.text.trim(),
          coverBytes!,
          coverFileName!,
        )
        .then((value) async {
          Navigator.pop(context);

          if (value['value'] == 1) {
            final data0 = (value['data'] as List).first;
            final campaign = data0['campaign'] as Map;

            final int campaignIdDb = campaign['campaign_id_db'] ?? 0;
            final String txHash = (campaign['tx_hash'] ?? '').toString();
            final String status = (campaign['status'] ?? '').toString();

            CustomDialog.messageResponse(context, value['message']);

            if (status.toUpperCase() == "PROCESSING" && campaignIdDb != 0) {
              await _autoSyncCampaign(
                campaignIdDb: campaignIdDb,
                txHash: txHash,
              );
            }
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const MenuPage()),
            );
          } else {
            CustomDialog.messageResponse(context, value['message']);
          }
        })
        .catchError((e) {
          Navigator.pop(context);
          CustomDialog.messageResponse(context, e.toString());
        });
  }
}
