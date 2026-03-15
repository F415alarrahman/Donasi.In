import 'dart:async';
import 'package:flutter/material.dart';

import 'package:apps/models/donasi_models.dart';
import 'package:apps/models/users_models.dart';
import 'package:apps/network/network.dart';
import 'package:apps/pref/pref.dart';
import 'package:apps/repository/campign_repository.dart';

class DonasiNotifier extends ChangeNotifier {
  final BuildContext context;

  DonasiNotifier({required this.context}) {
    getProfile();
  }

  UsersModels? users;

  var isLoading = true;
  var isLoadMore = false;
  var last = false;
  int page = 1;
  int perPage = 10;

  final list = <DonasiModels>[];

  // search
  final TextEditingController searchC = TextEditingController();
  Timer? _debounce;
  String currentSearch = '';

  Future<void> getProfile() async {
    isLoading = true;
    notifyListeners();

    users = await Pref().getUser();

    isLoading = false;
    notifyListeners();

    await getDonasi(reset: true);
  }

  void onSearchChanged(String v) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 450), () {
      currentSearch = v.trim();
      getDonasi(reset: true);
    });
  }

  void clearSearch() {
    searchC.clear();
    currentSearch = '';
    getDonasi(reset: true);
    notifyListeners();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    searchC.dispose();
    super.dispose();
  }

  Future<void> getDonasi({bool reset = false}) async {
    if (users == null) return;

    if (reset) {
      list.clear();
      page = 1;
      last = false;
    }

    if (last) return;

    isLoading = page == 1;
    isLoadMore = page > 1;
    notifyListeners();

    try {
      final value = await CampignRepository.donasiList(
        token,
        NetworkUrl.campaignList(),
        users!.loginToken,
        page,
        perPage,
        search: currentSearch,
      );

      final data = value['data'];

      if (value['value'] == 1 && data is Map) {
        final metaRaw = data['meta'];
        final meta = (metaRaw is Map)
            ? Map<String, dynamic>.from(metaRaw)
            : <String, dynamic>{};

        final rawItems = (data['items'] is List) ? data['items'] as List : [];
        final items = <Map<String, dynamic>>[];

        int toInt(dynamic v, {int def = 0}) {
          if (v == null) return def;
          if (v is int) return v;
          return int.tryParse(v.toString()) ?? def;
        }

        for (final e in rawItems) {
          if (e is! Map) continue;
          final m = Map<String, dynamic>.from(e);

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
          m['created_at'] = (m['created_at'] ?? '').toString();
          m['updated_at'] = (m['updated_at'] ?? '').toString();

          items.add(m);
        }

        meta['page'] = toInt(meta['page'], def: page);
        meta['per_page'] = toInt(meta['per_page'], def: perPage);
        meta['total'] = toInt(meta['total'], def: 0);
        meta['total_pages'] = toInt(meta['total_pages'], def: 1);

        final normalized = <String, dynamic>{'meta': meta, 'items': items};
        final model = DonasiModels.fromJson(normalized);

        list.add(model);

        final totalPages = model.meta.totalPages;
        if (page >= totalPages) {
          last = true;
        } else {
          page++;
        }
      } else {
        last = true;
      }
    } catch (_) {
      last = true;
    }

    isLoading = false;
    isLoadMore = false;
    notifyListeners();
  }

  void getMore() {
    if (!last && !isLoadMore) getDonasi();
  }
}
