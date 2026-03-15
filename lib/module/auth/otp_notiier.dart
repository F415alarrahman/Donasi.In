import 'package:apps/models/users_models.dart';
import 'package:apps/module/auth/auth_page.dart';
import 'package:apps/network/network.dart';
import 'package:apps/pref/pref.dart';
import 'package:apps/repository/auth_repository.dart';
import 'package:apps/utils/dialog_custom.dart';
import 'package:apps/utils/dialog_loading.dart';
import 'package:flutter/material.dart';

class OtpNotiier extends ChangeNotifier {
  final BuildContext context;

  OtpNotiier({required this.context}) {
    init();
  }

  final keyForm = GlobalKey<FormState>();

  TextEditingController otp = TextEditingController();

  String email = "";
  String otpValue = "";

  init() async {
    email = await Pref().getRegisterEmail();
    getProfile();
    notifyListeners();
  }

  UsersModels? users;
  var isLoading = true;

  Future<void> getProfile() async {
    isLoading = true;
    notifyListeners();

    users = await Pref().getUser();

    isLoading = false;
    notifyListeners();
  }

  cek() {
    if (keyForm.currentState!.validate()) {
      simpan();
    }
  }

  simpan() async {
    if (email.isEmpty) {
      CustomDialog.messageResponse(
        context,
        "Email tidak ditemukan. Silakan register ulang.",
      );
      return;
    }

    DialogCustom().showLoading(context);

    AuthRepository.verifyOtp(
          token,
          NetworkUrl.verifyOtp(),
          email.trim(),
          otp.text.trim(),
        )
        .then((value) {
          Navigator.pop(context);

          if (value['value'] == 1) {
            CustomDialog.messageResponse(context, value['message']);

            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => const AuthPage()),
              (route) => false,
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

  @override
  void dispose() {
    otp.dispose();
    super.dispose();
  }
}
