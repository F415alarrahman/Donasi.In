// import 'package:apps/utils/app_nav.dart';

// class DeepLinkHandler {
//   static Future<void> handle(Uri uri) async {
//     // contoh: donasiapps://payment?order_id=...
//     final host = uri.host; // "payment"
//     if (host != 'payment') return;

//     final orderId = (uri.queryParameters['order_id'] ?? '').trim();
//     if (orderId.isEmpty) return;

//     // 1) balik ke Menu tab Donasi
//     AppNav.goMenuDonasi();

//     // 2) munculin popup status
//     await Future.delayed(const Duration(milliseconds: 350));
//     await AppNav.showPaymentPopup(orderId: orderId);
//   }
// }
