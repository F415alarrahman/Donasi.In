import 'dart:async';
import 'package:apps/network/network.dart';
import 'package:apps/pref/pref.dart';
import 'package:apps/repository/donasi_repository.dart';

class PaymentSyncManager {
  PaymentSyncManager._();
  static final I = PaymentSyncManager._();

  bool _running = false;
  Timer? _timer;

  void startPolling({
    required String loginToken,
    Duration interval = const Duration(seconds: 5),
  }) {
    _timer?.cancel();
    _timer = Timer.periodic(interval, (_) => runOnce(loginToken: loginToken));
  }

  void stop() {
    _timer?.cancel();
    _timer = null;
  }

  Future<void> runOnce({required String loginToken}) async {
    if (_running) return;
    _running = true;

    try {
      final orders = await Pref().getPendingOrders();
      if (orders.isEmpty) return;

      // cek satu-satu (biar aman rate limit)
      for (final orderId in List<String>.from(orders)) {
        final tx = await DonasiRepository.checkPaymentFirst(
          token,
          NetworkUrl.checkPayment(),
          loginToken,
          orderId: orderId,
        );

        final ts = (tx['transaction_status'] ?? '').toString().toLowerCase();
        final ds = (tx['donation_status'] ?? '').toString().toUpperCase();
        final paid = ds == 'PAID' || ts == 'settlement' || ts == 'capture';

        if (!paid) continue;

        // kalau sudah paid -> sync
        await DonasiRepository.syncOnchainReceipts(
          token,
          NetworkUrl.syncOnchainReceipts(),
          loginToken,
        );

        // selesai -> hapus dari queue (biar ga diulang terus)
        await Pref().removePendingOrder(orderId);
      }
    } finally {
      _running = false;
    }
  }
}
