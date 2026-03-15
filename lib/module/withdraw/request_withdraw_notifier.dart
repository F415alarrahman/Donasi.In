import 'package:apps/models/my_campign_models.dart';
import 'package:apps/models/users_models.dart';
import 'package:apps/network/network.dart';
import 'package:apps/pref/pref.dart';
import 'package:apps/repository/campign_repository.dart';
import 'package:apps/repository/withdraw_repository.dart';
import 'package:apps/utils/dialog_custom.dart';
import 'package:apps/utils/dialog_loading.dart';
import 'package:flutter/material.dart';

class RequestWithdrawNotifier extends ChangeNotifier {
  final BuildContext context;

  RequestWithdrawNotifier({required this.context}) {
    init();
  }

  final keyForm = GlobalKey<FormState>();

  UsersModels? users;
  MyCampignModels? myCampignModels;

  bool isLoading = true;
  bool isSubmitting = false;

  TextEditingController bankName = TextEditingController();
  TextEditingController bankAccountName = TextEditingController();
  TextEditingController bankAccountNumber = TextEditingController();
  TextEditingController note = TextEditingController();

  Future<void> init() async {
    isLoading = true;
    notifyListeners();

    users = await Pref().getUser();
    await getMyCampaign();

    isLoading = false;
    notifyListeners();
  }

  // Ambil 1 campaign (sesuai style kamu yang pakai items.first)
  Future<void> getMyCampaign() async {
    if (users == null) return;

    try {
      final value = await CampignRepository.myCampaignLits(
        token,
        NetworkUrl.myCampaigns(),
        users!.loginToken,
        1,
        1,
      );

      if (value is Map && value['value'] == 1 && value['data'] != null) {
        final data = value['data'];

        final meta = (data is Map && data['meta'] is Map)
            ? Map<String, dynamic>.from(data['meta'])
            : <String, dynamic>{};

        final rawItems = (data is Map && data['items'] is List)
            ? data['items'] as List
            : <dynamic>[];

        final items = <Map<String, dynamic>>[];
        for (final e in rawItems) {
          if (e is Map) items.add(Map<String, dynamic>.from(e));
        }

        final normalized = <String, dynamic>{'meta': meta, 'items': items};

        myCampignModels = MyCampignModels.fromJson(normalized);
      }
    } catch (_) {
      // biar ga crash
    }

    notifyListeners();
  }

  // helper buat UI
  int get collectedIdrSafe {
    if (myCampignModels == null) return 0;
    if (myCampignModels!.items.isEmpty) return 0;
    return myCampignModels!.items.first.collectedIdr;
  }

  int get campaignIdSafe {
    if (myCampignModels == null) return 0;
    if (myCampignModels!.items.isEmpty) return 0;
    return myCampignModels!.items.first.campaignIdDb;
  }

  String get campaignTitleSafe {
    if (myCampignModels == null) return "-";
    if (myCampignModels!.items.isEmpty) return "-";
    return myCampignModels!.items.first.title;
  }

  void cek() {
    if (isSubmitting) return;

    if (users == null) {
      CustomDialog.messageResponse(
        context,
        "Session tidak ditemukan. Login ulang.",
      );
      return;
    }

    if (myCampignModels == null || myCampignModels!.items.isEmpty) {
      CustomDialog.messageResponse(context, "Campaign belum tersedia.");
      return;
    }

    if (keyForm.currentState == null || !keyForm.currentState!.validate()) {
      return;
    }

    // ✅ tanpa endpoint tambahan: amount pakai collectedIdr,
    // backend akan cek ENDED + available + fee + double withdraw.
    final campaignId = campaignIdSafe;
    final amount = collectedIdrSafe;

    simpan(campaignId, amount);
  }

  Future<void> simpan(int campaignIdDb, int amount) async {
    if (users == null) return;

    isSubmitting = true;
    notifyListeners();

    DialogCustom().showLoading(context);

    try {
      final value = await WithdrawRepository.requestWithdraw(
        token,
        NetworkUrl.creatorWithdrawRequest(),
        users!.loginToken,
        campaignIdDb,
        amount,
        bankName.text.trim(),
        bankAccountName.text.trim(),
        bankAccountNumber.text.trim(),
        note.text.trim(),
      );

      Navigator.pop(context); // tutup loading

      if (value is Map && value['value'] == 1) {
        CustomDialog.messageResponse(
          context,
          value['message'] ?? "Request withdraw berhasil.",
        );
        Navigator.pop(context); // balik ke page sebelumnya
      } else {
        CustomDialog.messageResponse(
          context,
          (value is Map ? value['message'] : null)?.toString() ??
              "Request withdraw gagal.",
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

  @override
  void dispose() {
    bankName.dispose();
    bankAccountName.dispose();
    bankAccountNumber.dispose();
    note.dispose();
    super.dispose();
  }
}
