import 'package:flutter/foundation.dart';

String resolveLocalhost(String url, {String? lanIpForPhone}) {
  if (url.isEmpty) return url;

  // kalau bukan localhost, biarin
  if (!url.contains('127.0.0.1') && !url.contains('localhost')) return url;

  // WEB: 127.0.0.1 itu PC user, jadi harus pakai host yang bener (domain / ip server)
  if (kIsWeb) {
    // kalau kamu punya domain public, ganti ke situ:
    return url
        .replaceFirst('127.0.0.1', 'api.faisalarrp.online')
        .replaceFirst('localhost', 'api.faisalarrp.online');
  }

  // MOBILE:
  // - Emulator android pakai 10.0.2.2
  // - HP fisik pakai IP laptop di LAN (lanIpForPhone)
  final phoneHost = (lanIpForPhone ?? '10.0.2.2');

  return url
      .replaceFirst('127.0.0.1', phoneHost)
      .replaceFirst('localhost', phoneHost);
}
