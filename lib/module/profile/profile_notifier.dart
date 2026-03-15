import 'package:apps/models/users_models.dart';
import 'package:apps/network/network.dart';
import 'package:apps/pref/pref.dart';
import 'package:apps/repository/auth_repository.dart';
import 'package:apps/splash_page.dart';
import 'package:apps/utils/dialog_custom.dart';
import 'package:apps/utils/dialog_loading.dart';
import 'package:flutter/material.dart';

class ProfileNotifier extends ChangeNotifier {
  final BuildContext context;

  ProfileNotifier({required this.context}) {
    getProfile();
  }

  UsersModels? users;
  bool isLoading = true;

  // ===== helpers tampilan (anti null) =====
  String get displayName {
    final u = users;
    if (u == null) return "-";
    // sesuaikan kalau field kamu beda
    final name = (u.name ?? "").toString().trim();
    if (name.isNotEmpty) return name;
    final username = (u.name ?? "").toString().trim();
    return username.isNotEmpty ? username : "-";
  }

  String get displayUsername => (users?.name ?? "").toString().trim().isEmpty
      ? "-"
      : users!.name.toString().trim();

  String get displayEmail => (users?.email ?? "").toString().trim().isEmpty
      ? "-"
      : users!.email.toString().trim();

  String get displayRole => (users?.role ?? "").toString().trim().isEmpty
      ? "-"
      : users!.role.toString().trim();

  String get displayLoginToken =>
      (users?.loginToken ?? "").toString().trim().isEmpty
      ? "-"
      : users!.loginToken.toString().trim();

  Future<void> getProfile() async {
    isLoading = true;
    notifyListeners();

    users = await Pref().getUser();

    isLoading = false;
    notifyListeners();
  }

  Future<void> logout() async {
    if (users == null || (users!.loginToken).toString().isEmpty) {
      CustomDialog.messageResponse(context, "Session invalid, login ulang.");
      return;
    }

    DialogCustom().showLoading(context);

    try {
      final resp = await AuthRepository.logout(
        token,
        NetworkUrl.logout(),
        users!.loginToken,
      );

      if (Navigator.canPop(context)) Navigator.pop(context);

      if ((resp['value'] ?? 0) == 1) {
        await Pref().logout();
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const SplashPage()),
          (route) => false,
        );
      } else {
        CustomDialog.messageResponse(context, resp['message'].toString());
      }
    } catch (e) {
      if (Navigator.canPop(context)) Navigator.pop(context);
      CustomDialog.messageResponse(context, e.toString());
    }
  }
}
