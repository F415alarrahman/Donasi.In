import 'package:apps/models/creator_models.dart';
import 'package:apps/models/users_models.dart';
import 'package:apps/network/network.dart';
import 'package:apps/pref/pref.dart';
import 'package:apps/repository/admin_repository.dart';
import 'package:apps/repository/creator_repository.dart';
import 'package:apps/utils/dialog_custom.dart';
import 'package:apps/utils/dialog_loading.dart';
import 'package:flutter/material.dart';

class AdminNotifier extends ChangeNotifier {
  final BuildContext context;

  AdminNotifier({required this.context}) {
    getProfile();
  }
  UsersModels? users;
  CreatorModels? creator;
  var isLoading = true;
  var list = <CreatorModels>[];

  Future<void> getProfile() async {
    isLoading = true;
    notifyListeners();
    users = await Pref().getUser();
    isLoading = false;
    getRequest();
    notifyListeners();
  }

  getRequest() async {
    list.clear();
    isLoading = true;
    notifyListeners();

    AdminRepository.creatorRequestList(
      token,
      NetworkUrl.admincreatorList(),
      users!.loginToken,
    ).then((value) {
      if (value['value'] == 1) {
        for (Map<String, dynamic> i in value['data']) {
          list.add(CreatorModels.fromJson(i));
        }
        list.sort((a, b) => a.name.compareTo(b.name));
        isLoading = false;
        notifyListeners();
      } else {
        isLoading = false;
        notifyListeners();
      }
    });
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

  TextEditingController note = TextEditingController();

  // optional: untuk menandai item yg sedang diproses (biar tombol bisa disable)
  bool isSubmitting = false;

  Future<void> approve(int targetUserId) async {
    await decideCreator(targetUserId: targetUserId, action: "APPROVE");
  }

  Future<void> reject(int targetUserId) async {
    await decideCreator(targetUserId: targetUserId, action: "REJECT");
  }

  Future<void> decideCreator({
    required int targetUserId,
    required String action,
  }) async {
    if (users == null) return;

    isSubmitting = true;
    notifyListeners();

    DialogCustom().showLoading(context);

    try {
      final value = await CreatorRepository.updateCreator(
        token,
        NetworkUrl.admincreatorUpdate(),
        users!.loginToken,
        action,
        creator?.userId ?? targetUserId,
        note.text.trim(),
      );

      Navigator.pop(context); // tutup loading

      if (value['value'] == 1) {
        note.clear();
        await getRequest();
      } else {
        CustomDialog.messageResponse(context, value['message'] ?? 'Gagal');
      }
    } catch (e) {
      Navigator.pop(context);
      CustomDialog.messageResponse(context, e.toString());
    } finally {
      isSubmitting = false;
      notifyListeners();
    }
  }
}
