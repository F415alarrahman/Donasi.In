import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'webview_page.dart';

Future<void> openLink(
  BuildContext context,
  String url, {
  String title = "Open",
}) async {
  final u = url.trim();
  if (u.isEmpty) return;

  final uri = Uri.tryParse(u);
  if (uri == null) return;

  // Mobile (Android/iOS) -> in-app WebView
  final isMobile =
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS);

  if (isMobile) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => WebviewPage(url: u, title: title),
      ),
    );
    return;
  }

  // Web / Desktop -> buka di browser
  await launchUrl(uri, mode: LaunchMode.externalApplication);
}
