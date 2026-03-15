import 'package:apps/models/users_models.dart';
import 'package:apps/module/auth/otp_page.dart';
import 'package:apps/network/network.dart';
import 'package:apps/pref/pref.dart';
import 'package:apps/repository/auth_repository.dart';
import 'package:apps/splash_page.dart';
import 'package:apps/utils/dialog_custom.dart';
import 'package:apps/utils/dialog_loading.dart';
import 'package:flutter/material.dart';

class RegisterNotifier extends ChangeNotifier {
  final BuildContext context;

  RegisterNotifier({required this.context});

  TextEditingController namaLengkap = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController confirmPassword = TextEditingController();
  var obscure = true;
  gantiobscure() async {
    obscure = !obscure;
    notifyListeners();
  }

  var obscureConfirm = true;
  confimGantiObscure() async {
    obscureConfirm = !obscureConfirm;
    notifyListeners();
  }

  final keyForm = GlobalKey<FormState>();

  cek() {
    if (keyForm.currentState!.validate()) {
      simpan();
    }
  }

  simpan() async {
    DialogCustom().showLoading(context);
    AuthRepository.register(
          token,
          NetworkUrl.register(),
          namaLengkap.text.trim(),
          email.text.trim(),
          password.text.trim(),
        )
        .then((value) async {
          Navigator.pop(context);
          if (value['value'] == 1) {
            final data = (value['data'] as List).first as Map<String, dynamic>;
            final emailReg = (data['email'] ?? email.text.trim()).toString();
            final userId = (data['user_id'] ?? 0);
            await Pref().setRegisterEmail(emailReg);
            await Pref().setRegisterUserId(
              userId is int ? userId : int.tryParse('$userId') ?? 0,
            );

            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => const OtpPage()),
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
}
