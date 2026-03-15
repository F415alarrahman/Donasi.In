import 'package:apps/models/users_models.dart';
import 'package:apps/module/menu/menu_page.dart';
import 'package:apps/network/network.dart';
import 'package:apps/pref/pref.dart';
import 'package:apps/repository/creator_repository.dart';
import 'package:apps/utils/dialog_custom.dart';
import 'package:apps/utils/dialog_loading.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CreatorRequestNotifier extends ChangeNotifier {
  final BuildContext context;

  CreatorRequestNotifier({required this.context}) {
    getProfile();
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

  TextEditingController note = TextEditingController();
  final keyForm = GlobalKey<FormState>();
  cek() {
    if (keyForm.currentState!.validate()) {
      simpan();
    }
  }

  simpan() async {
    DialogCustom().showLoading(context);
    CreatorRepository.requestCreator(
          token,
          NetworkUrl.creatorRequest(),
          users!.loginToken,
          note.text.trim(),
        )
        .then((value) {
          Navigator.pop(context);
          if (value['value'] == 1) {
            CustomDialog.messageResponse(context, value['message']);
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
