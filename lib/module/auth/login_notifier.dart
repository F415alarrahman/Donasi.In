import 'package:apps/models/users_models.dart';
import 'package:apps/module/menu/menu_page.dart';
import 'package:apps/network/network.dart';
import 'package:apps/pref/pref.dart';
import 'package:apps/repository/auth_repository.dart';
import 'package:apps/utils/dialog_custom.dart';
import 'package:apps/utils/dialog_loading.dart';
import 'package:flutter/material.dart';

class LoginNotifier extends ChangeNotifier {
  final BuildContext context;

  LoginNotifier({required this.context});

  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  var obscure = true;
  gantiobscure() async {
    obscure = !obscure;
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
    AuthRepository.login(
          token,
          NetworkUrl.login(),
          email.text.trim(),
          password.text.trim(),
        )
        .then((value) {
          Navigator.pop(context);
          if (value['value'] == 1) {
            final userJson =
                (value['data'] as List).first as Map<String, dynamic>;
            final users = UsersModels.fromJson(userJson);
            Pref().simpanUser(users);

            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => const MenuPage()),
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
