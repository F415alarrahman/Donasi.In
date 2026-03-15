import 'dart:async';
import 'package:apps/utils/colors.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:material_dialogs/material_dialogs.dart';
import 'package:material_dialogs/widgets/buttons/icon_outline_button.dart';

Future<Map<String, String>?> showForgotPasswordDialog(
  BuildContext context,
) async {
  final completer = Completer<Map<String, String>?>();

  final emailC = TextEditingController();
  final recoveryC = TextEditingController();
  final newPassC = TextEditingController();
  final confirmC = TextEditingController();

  final formKey = GlobalKey<FormState>();
  bool obscure1 = true;
  bool obscure2 = true;

  Widget fieldCard({required Widget child, Color? color, Widget? trailing}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: color ?? Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black12),
      ),
      child: Row(
        children: [
          Expanded(child: child),
          if (trailing != null) ...[const SizedBox(width: 10), trailing],
        ],
      ),
    );
  }

  Dialogs.materialDialog(
    context: context,
    color: Colors.white,
    dialogWidth: kIsWeb ? 0.38 : null,
    onClose: (_) {
      if (!completer.isCompleted) completer.complete(null);
    },
    customView: StatefulBuilder(
      builder: (ctx, setState) {
        return Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Form(
            key: formKey,
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    "Lupa Password",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                  ),
                  const Text(
                    "Recovery Key di dapatkan saat pembuatan akun. Jika kamu tidak memiliki recovery key, kamu tidak dapat mengatur ulang password.",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 12, color: Colors.black54),
                  ),
                  fieldCard(
                    child: TextFormField(
                      controller: emailC,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(
                        isDense: true,
                        border: InputBorder.none,
                        labelText: "Email",
                        hintText: "user@example.com",
                        prefixIcon: Icon(Icons.email_outlined),
                      ),
                      validator: (v) {
                        final s = (v ?? "").trim();
                        if (s.isEmpty) return "Email wajib diisi";
                        if (!s.contains("@")) return "Format email tidak valid";
                        return null;
                      },
                    ),
                  ),

                  fieldCard(
                    child: TextFormField(
                      controller: recoveryC,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(
                        isDense: true,
                        border: InputBorder.none,
                        labelText: "Recovery Key",
                        hintText: "Paste recovery key di sini",
                        prefixIcon: Icon(Icons.key_outlined),
                      ),
                      validator: (v) {
                        final s = (v ?? "").trim();
                        if (s.isEmpty) return "Recovery key wajib diisi";
                        return null;
                      },
                    ),
                    trailing: InkWell(
                      onTap: () async {
                        final clip = await Clipboard.getData('text/plain');
                        final text = clip?.text ?? "";
                        if (text.trim().isEmpty) return;

                        recoveryC.text = text.trim();
                        recoveryC.selection = TextSelection.fromPosition(
                          TextPosition(offset: recoveryC.text.length),
                        );
                        setState(() {});
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.green.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.green.withOpacity(0.35),
                          ),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.content_paste,
                              size: 18,
                              color: colorPrimary,
                            ),
                            SizedBox(width: 6),
                            Text(
                              "Paste",
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                color: colorPrimary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  fieldCard(
                    child: TextFormField(
                      controller: newPassC,
                      obscureText: obscure1,
                      textInputAction: TextInputAction.next,
                      decoration: InputDecoration(
                        isDense: true,
                        border: InputBorder.none,
                        labelText: "Password Baru",
                        hintText: "Minimal 6 karakter",
                        prefixIcon: const Icon(Icons.lock_outline),
                        suffixIcon: IconButton(
                          onPressed: () => setState(() => obscure1 = !obscure1),
                          icon: Icon(
                            obscure1 ? Icons.visibility_off : Icons.visibility,
                          ),
                        ),
                      ),
                      validator: (v) {
                        final s = (v ?? "");
                        if (s.isEmpty) return "Password baru wajib diisi";
                        if (s.length < 6) return "Minimal 6 karakter";
                        return null;
                      },
                    ),
                  ),

                  fieldCard(
                    child: TextFormField(
                      controller: confirmC,
                      obscureText: obscure2,
                      textInputAction: TextInputAction.done,
                      decoration: InputDecoration(
                        isDense: true,
                        border: InputBorder.none,
                        labelText: "Konfirmasi Password",
                        hintText: "Ulangi password baru",
                        prefixIcon: const Icon(Icons.lock_outline),
                        suffixIcon: IconButton(
                          onPressed: () => setState(() => obscure2 = !obscure2),
                          icon: Icon(
                            obscure2 ? Icons.visibility_off : Icons.visibility,
                          ),
                        ),
                      ),
                      validator: (v) {
                        final s = (v ?? "");
                        if (s.isEmpty) return "Konfirmasi wajib diisi";
                        if (s != newPassC.text) return "Konfirmasi tidak sama";
                        return null;
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    ),
    actions: [
      IconsOutlineButton(
        onPressed: () {
          Navigator.of(context).pop();
          if (!completer.isCompleted) completer.complete(null);
        },
        text: "Batal",
        textStyle: const TextStyle(color: Colors.grey),
        iconColor: Colors.grey,
      ),
      IconsOutlineButton(
        onPressed: () {
          if (formKey.currentState?.validate() != true) return;

          final result = <String, String>{
            "email": emailC.text.trim(),
            "recovery_key": recoveryC.text.trim(),
            "new_password": newPassC.text,
            "new_password_confirmation": confirmC.text,
          };

          Navigator.of(context).pop();
          if (!completer.isCompleted) completer.complete(result);
        },
        text: "Reset",
        color: colorPrimary,
        textStyle: const TextStyle(color: Colors.white),
        iconColor: Colors.white,
      ),
    ],
  );

  return completer.future;
}
