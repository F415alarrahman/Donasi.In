// import 'dart:async';
// import 'package:uni_links/uni_links.dart';

// class DeepLinkService {
//   DeepLinkService._();
//   static final DeepLinkService I = DeepLinkService._();

//   StreamSubscription? _sub;

//   Future<void> start({required void Function(Uri uri) onUri}) async {
//     // 1) initial link (kalau app dibuka dari deeplink)
//     try {
//       final initial = await getInitialUri();
//       if (initial != null) onUri(initial);
//     } catch (_) {}

//     // 2) listen stream
//     _sub?.cancel();
//     _sub = uriLinkStream.listen((uri) {
//       if (uri != null) onUri(uri);
//     }, onError: (_) {});
//   }

//   void dispose() {
//     _sub?.cancel();
//     _sub = null;
//   }
// }
