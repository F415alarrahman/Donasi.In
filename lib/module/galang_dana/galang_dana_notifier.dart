import 'package:apps/models/index.dart';
import 'package:apps/network/network.dart';
import 'package:apps/pref/pref.dart';
import 'package:apps/repository/creator_repository.dart';
import 'package:flutter/widgets.dart';

class GalangDanaNotifier extends ChangeNotifier {
  final BuildContext context;

  GalangDanaNotifier({required this.context}) {
    getProfile();
  }
  UsersModels? users;
  var isLoading = true;
  var list = <StatusModels>[];

  Future<void> getProfile() async {
    isLoading = true;
    notifyListeners();
    users = await Pref().getUser();
    isLoading = false;
    getStatus();
    notifyListeners();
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

  getStatus() async {
    list.clear();
    isLoading = true;
    notifyListeners();

    CreatorRepository.statusCreator(
      token,
      NetworkUrl.creatorStatus(),
      users!.loginToken,
    ).then((value) {
      if (value['value'] == 1) {
        for (Map<String, dynamic> i in value['data']) {
          list.add(StatusModels.fromJson(i));
        }
        list.sort((a, b) => a.email.compareTo(b.email));
        isLoading = false;
        notifyListeners();
      } else {
        isLoading = false;
        notifyListeners();
      }
    });
  }
}
