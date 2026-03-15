import 'package:apps/models/users_models.dart';
import 'package:apps/module/auth/auth_page.dart';
import 'package:apps/module/menu/menu_page.dart';
import 'package:apps/pref/pref.dart';
import 'package:flutter/material.dart';

class SplashNotifier extends ChangeNotifier {
  final BuildContext context;

  SplashNotifier({required this.context}) {
    getProfile();
  }

  UsersModels? users;

  Future<void> getProfile() async {
    await Future.delayed(const Duration(seconds: 2));

    final isLoggedIn = await Pref().getIsLoggedIn();
    users = await Pref().getUser();

    final userId = users?.id ?? 0;
    final token = users?.loginToken ?? "";
    if (isLoggedIn && userId != 0 && token.isNotEmpty) {
      login();
    } else {
      nothing();
    }

    notifyListeners();
  }

  void login() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const MenuPage()),
      (route) => false,
    );
  }

  void nothing() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const AuthPage()),
      (route) => false,
    );
  }
}
