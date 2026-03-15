import 'package:flutter/material.dart';

import 'package:apps/models/donasi_models.dart';
import 'package:apps/models/my_donasi_models.dart';
import 'package:apps/models/users_models.dart';
import 'package:apps/network/network.dart';
import 'package:apps/pref/pref.dart';
import 'package:apps/repository/campign_repository.dart';
import 'package:apps/repository/donasi_repository.dart';

class HomeNotifier extends ChangeNotifier {
  final BuildContext context;

  HomeNotifier({required this.context}) {
    init();
  }

  UsersModels? users;

  bool isLoading = true;
  bool isLoadingDonasi = true;
  bool isLoadingRiwayat = true;

  // ===== Donasi horizontal =====
  List<Item> donasiActive = [];

  // ===== Riwayat preview =====
  List<MyDonasiModels> riwayat = [];

  Future<void> init() async {
    await getProfile();
    await refreshAll();
  }

  Future<void> getProfile() async {
    users = await Pref().getUser();
    notifyListeners();
  }

  Future<void> refreshAll() async {
    isLoading = true;
    notifyListeners();

    await Future.wait([fetchDonasiHorizontal(), fetchRiwayatPreview()]);

    isLoading = false;
    notifyListeners();
  }

  Future<void> fetchDonasiHorizontal() async {
    if (users == null) {
      isLoadingDonasi = false;
      notifyListeners();
      return;
    }

    try {
      isLoadingDonasi = true;
      notifyListeners();

      // ambil page 1 saja untuk home preview
      final resp = await CampignRepository.donasiList(
        token,
        NetworkUrl.campaignList(),
        users!.loginToken,
        1,
        10,
        search: '',
      );

      if ((resp['value'] ?? 0) != 1) {
        donasiActive = [];
        return;
      }

      final data = resp['data'];
      if (data is! Map) {
        donasiActive = [];
        return;
      }

      final rawItems = (data['items'] is List) ? data['items'] as List : [];

      int toInt(dynamic v, {int def = 0}) {
        if (v == null) return def;
        if (v is int) return v;
        return int.tryParse(v.toString()) ?? def;
      }

      final normalizedItems = <Map<String, dynamic>>[];

      for (final e in rawItems) {
        if (e is! Map) continue;
        final m = Map<String, dynamic>.from(e);

        // normalisasi seperti yang kamu lakukan di DonasiNotifier
        m['id'] = toInt(m['id']);
        m['category_id'] = toInt(m['category_id']);
        m['creator_user_id'] = toInt(m['creator_user_id']);
        m['target_idr'] = toInt(m['target_idr']);
        m['collected_idr'] = toInt(m['collected_idr']);
        m['progress_percent'] = toInt(m['progress_percent']);
        m['days_left'] = toInt(m['days_left']);
        m['campaign_id_onchain'] = toInt(m['campaign_id_onchain']);

        m['title'] = (m['title'] ?? '').toString();
        m['slug'] = (m['slug'] ?? '').toString();
        m['description'] = (m['description'] ?? '').toString();
        m['cover_image_url'] = (m['cover_image_url'] ?? '').toString();
        m['start_at'] = (m['start_at'] ?? '').toString();
        m['end_at'] = (m['end_at'] ?? '').toString();
        m['status'] = (m['status'] ?? '').toString();
        m['chain_name'] = (m['chain_name'] ?? '').toString();
        m['contract_address'] = (m['contract_address'] ?? '').toString();

        normalizedItems.add(m);
      }

      // filter ACTIVE untuk home
      donasiActive = normalizedItems
          .map((e) => Item.fromJson(e))
          .where((it) => it.status.toUpperCase().trim() == "ACTIVE")
          .take(10)
          .toList();
    } catch (_) {
      donasiActive = [];
    } finally {
      isLoadingDonasi = false;
      notifyListeners();
    }
  }

  Future<void> fetchRiwayatPreview() async {
    if (users == null) {
      isLoadingRiwayat = false;
      notifyListeners();
      return;
    }

    try {
      isLoadingRiwayat = true;
      notifyListeners();

      final resp = await DonasiRepository.myDonations(
        token,
        NetworkUrl.myDonations(),
        users!.loginToken,
        offset: 0,
        limit: 5,
      );

      if ((resp['value'] ?? 0) != 1) {
        riwayat = [];
        return;
      }

      final data = (resp['data'] as List).cast<Map<String, dynamic>>();
      riwayat = data.map((e) => MyDonasiModels.fromJson(e)).toList();
    } catch (_) {
      riwayat = [];
    } finally {
      isLoadingRiwayat = false;
      notifyListeners();
    }
  }
}
