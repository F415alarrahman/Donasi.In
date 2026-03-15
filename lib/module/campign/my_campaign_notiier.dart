import 'dart:typed_data';

import 'package:apps/models/my_campign_models.dart';
import 'package:apps/models/users_models.dart';
import 'package:apps/network/network.dart';
import 'package:apps/pref/pref.dart';
import 'package:apps/repository/campign_repository.dart';
import 'package:apps/utils/dialog_custom.dart';
import 'package:apps/utils/dialog_loading.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

class MyCampaignNotiier extends ChangeNotifier {
  final BuildContext context;

  MyCampaignNotiier({required this.context}) {
    getProfile();
  }

  UsersModels? users;
  MyCampignModels? myCampignModels;

  var isLoading = true;
  var isLoadMore = false;
  var last = false;
  int page = 1;
  int perPage = 10;

  var list = <MyCampignModels>[]; // 🔥 tetap sama seperti kamu

  Future<void> getProfile() async {
    isLoading = true;
    notifyListeners();

    users = await Pref().getUser();

    isLoading = false;
    getMyCampaign(reset: true);

    notifyListeners();
  }

  getMyCampaign({bool reset = false}) async {
    if (reset) {
      list.clear();
      page = 1; // ✅ backend kamu pakai page mulai 1
      last = false;
    }

    if (last) return;

    isLoading = page == 1;
    isLoadMore = page > 1;
    notifyListeners();

    CampignRepository.myCampaignLits(
      token,
      NetworkUrl.myCampaigns(), // pastikan ini endpoint my_campaigns.php
      users!.loginToken,
      page,
      perPage,
    ).then((value) {
      try {
        final data = value['data'];

        if (value['value'] == 1 && data is Map) {
          // ✅ meta harus Map (sesuai model)
          final meta = (data['meta'] is Map)
              ? Map<String, dynamic>.from(data['meta'])
              : <String, dynamic>{};

          // ✅ items harus List<Map>
          final rawItems = (data['items'] is List)
              ? data['items'] as List
              : <dynamic>[];

          final items = <Map<String, dynamic>>[];

          for (final e in rawItems) {
            if (e is! Map) continue;

            final m = Map<String, dynamic>.from(e);

            // --- sanitize angka wajib int ---
            int toInt(dynamic v, {int def = 0}) {
              if (v == null) return def;
              if (v is int) return v;
              return int.tryParse(v.toString()) ?? def;
            }

            // --- onchain wajib Map, dan campaign_id_onchain wajib int ---
            final onchainRaw = m['onchain'];
            final onchain = (onchainRaw is Map)
                ? Map<String, dynamic>.from(onchainRaw)
                : <String, dynamic>{};

            onchain['campaign_id_onchain'] = toInt(
              onchain['campaign_id_onchain'],
              def: 0,
            );

            // beberapa backend kadang null -> jadikan string kosong biar aman
            onchain['chain_name'] = (onchain['chain_name'] ?? '').toString();
            onchain['contract_address'] = (onchain['contract_address'] ?? '')
                .toString();
            onchain['tx_hash'] = (onchain['tx_hash'] ?? '').toString();
            onchain['onchain_error'] = (onchain['onchain_error'] ?? '')
                .toString();
            onchain['error_message'] = (onchain['error_message'] ?? '')
                .toString();

            // set balik
            m['onchain'] = onchain;

            // sanitize field int item
            m['campaign_id_db'] = toInt(m['campaign_id_db']);
            m['category_id'] = toInt(m['category_id']);
            m['creator_user_id'] = toInt(m['creator_user_id']);
            m['target_idr'] = toInt(m['target_idr']);
            m['collected_idr'] = toInt(m['collected_idr']);

            // sanitize string yg mungkin null
            m['title'] = (m['title'] ?? '').toString();
            m['slug'] = (m['slug'] ?? '').toString();
            m['description'] = (m['description'] ?? '').toString();
            m['start_at'] = (m['start_at'] ?? '').toString();
            m['end_at'] = (m['end_at'] ?? '').toString();
            m['status'] = (m['status'] ?? '').toString();
            m['cover_image_url'] = (m['cover_image_url'] ?? '').toString();
            m['created_at'] = (m['created_at'] ?? '').toString();
            m['updated_at'] = (m['updated_at'] ?? '').toString();

            items.add(m);
          }

          final normalized = <String, dynamic>{'meta': meta, 'items': items};

          // ✅ sekarang aman masuk ke model kamu
          final model = MyCampignModels.fromJson(normalized);

          // kamu tadi list-nya List<MyCampignModels> (per style kamu)
          list.add(model);

          // pagination
          if (model.items.length < perPage) {
            last = true;
          } else {
            page++;
          }
        } else {
          last = true;
        }
      } catch (e) {
        // biar ga crash kalau ada data aneh
        last = true;
      }

      isLoading = false;
      isLoadMore = false;
      notifyListeners();
    });
  }

  void getMore() {
    if (!last && !isLoadMore) {
      getMyCampaign();
    }
  }

  String formatTanggalIndo(String input, {bool timeFirst = false}) {
    final safe = input.trim().replaceFirst(' ', 'T');
    final dt = DateTime.tryParse(safe);
    if (dt == null) return input;

    const hari = [
      '',
      'Senin',
      'Selasa',
      'Rabu',
      'Kamis',
      'Jumat',
      'Sabtu',
      'Minggu',
    ];
    const bulan = [
      '',
      'Januari',
      'Februari',
      'Maret',
      'April',
      'Mei',
      'Juni',
      'Juli',
      'Agustus',
      'September',
      'Oktober',
      'November',
      'Desember',
    ];

    String two(int n) => n.toString().padLeft(2, '0');

    final namaHari = hari[dt.weekday];
    final namaBulan = bulan[dt.month];
    final tanggal = "${dt.day} $namaBulan ${dt.year}";
    final jam = "${two(dt.hour)}:${two(dt.minute)}";

    if (timeFirst) {
      return "$jam • $namaHari, $tanggal";
    }
    return "$namaHari, $tanggal • $jam";
  }

  TextEditingController noteDelete = TextEditingController();

  TextEditingController editTitle = TextEditingController();
  TextEditingController editDescription = TextEditingController();
  TextEditingController editTargetIdr = TextEditingController();
  TextEditingController editStartAt = TextEditingController();
  TextEditingController editEndAt = TextEditingController();
  TextEditingController editCoverImageUrl = TextEditingController();
  Uint8List? editCoverBytes;
  String? editCoverFileName;

  Future<void> pickEditCover() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.image,
      allowMultiple: false,
      withData: true,
    );

    if (result == null || result.files.isEmpty) return;

    final f = result.files.first;

    // ✅ bytes bisa null pada kondisi tertentu
    if (f.bytes == null) {
      CustomDialog.messageResponse(
        context,
        "Gagal ambil file bytes. Coba pilih ulang.",
      );
      return;
    }

    editCoverBytes = f.bytes!;
    editCoverFileName = f.name;

    notifyListeners();
  }

  void fillEditForm(Item item) {
    editTitle.text = item.title;
    editDescription.text = item.description;
    editTargetIdr.text = item.targetIdr.toString();
    editStartAt.text = item.startAt;
    editEndAt.text = item.endAt;

    // ✅ reset cover baru supaya preview bersih
    editCoverBytes = null;
    editCoverFileName = null;

    notifyListeners();
  }

  Future<void> deleteCampaignAction(int campaignIdDb) async {
    if (users == null) return;

    if (noteDelete.text.trim().isEmpty) {
      CustomDialog.messageResponse(context, "Note wajib diisi.");
      return;
    }

    DialogCustom().showLoading(context);

    try {
      final value = await CampignRepository.deleteCampaign(
        token,
        NetworkUrl.campaignDelete(),
        users!.loginToken,
        campaignIdDb,
        noteDelete.text.trim(),
      );

      Navigator.pop(context);

      if (value['value'] == 1) {
        noteDelete.clear();
        getMyCampaign(reset: true); // refresh list
        CustomDialog.messageResponse(context, "Campaign berhasil dihapus.");
      } else {
        CustomDialog.messageResponse(context, value['message'] ?? "Gagal");
      }
    } catch (e) {
      Navigator.pop(context);
      CustomDialog.messageResponse(context, e.toString());
    }
  }

  void clearEditCover() {
    editCoverBytes = null;
    editCoverFileName = null;
    notifyListeners();
  }

  Future<void> updateCampaignAction(int campaignIdDb) async {
    if (users == null) return;

    DialogCustom().showLoading(context);

    try {
      final value = await CampignRepository.updateCampaignWithCover(
        token,
        NetworkUrl.campaignUpdate(),
        users!.loginToken,
        campaignIdDb,
        title: editTitle.text,
        description: editDescription.text,
        targetIdr: editTargetIdr.text,
        startAt: editStartAt.text,
        endAt: editEndAt.text,
        coverBytes: editCoverBytes,
        coverFileName: editCoverFileName,
      );

      Navigator.pop(context);

      if (value['value'] == 1) {
        getMyCampaign(reset: true);
        CustomDialog.messageResponse(context, "Campaign berhasil diupdate.");
      } else {
        CustomDialog.messageResponse(context, value['message'] ?? "Gagal");
      }
    } catch (e) {
      Navigator.pop(context);
      CustomDialog.messageResponse(context, e.toString());
    }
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
}
