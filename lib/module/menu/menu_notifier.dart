import 'dart:async';

import 'package:apps/network/network.dart';
import 'package:apps/pref/pref.dart';
import 'package:apps/repository/donasi_repository.dart';
import 'package:flutter/material.dart';

class MenuNotifier extends ChangeNotifier with WidgetsBindingObserver {
  final BuildContext context;
  int page;

  MenuNotifier({required this.context, int initialPage = 0})
    : page = initialPage {
    mobile = MediaQuery.of(context).size.width <= 500;

    WidgetsBinding.instance.addObserver(this);

    // init
    getProfile();

    // cek sekali saat pertama masuk
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _tryProcessLastOrder();
    });
  }

  bool mobile = false;
  bool _handling = false;
  DateTime? _lastRun;
  bool _dialogShowing = false;
  bool _disposed = false;

  @override
  void dispose() {
    _disposed = true;
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  // dipanggil saat app balik dari browser
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _tryProcessLastOrder();
    }
  }

  // ========= UI State =========
  void setPage(int index) {
    page = index;
    notifyListeners();
  }

  void openDonasiTab() {
    setPage(2);
  }

  // ========= Profile =========
  dynamic users; // kalau kamu mau, ganti ke UsersModels?
  Future<void> getProfile() async {
    users = await Pref().getUser();
    if (_disposed) return;
    notifyListeners();
  }

  // ========= Payment Check =========
  Future<void> _tryProcessLastOrder() async {
    if (_disposed || _handling) return;

    // anti spam: minimal jeda 2 detik
    final now = DateTime.now();
    if (_lastRun != null && now.difference(_lastRun!).inSeconds < 2) return;
    _lastRun = now;

    _handling = true;
    try {
      final u = await Pref().getUser();
      if (_disposed || u == null) return;

      final orderId = await Pref().getLastOrderId();
      if (orderId == null || orderId.trim().isEmpty) return;

      await _processOrder(u.loginToken, orderId.trim());
    } finally {
      _handling = false;
    }
  }

  bool _isPaid(Map<String, dynamic> tx) {
    final ts = (tx['transaction_status'] ?? '').toString().toLowerCase();
    final ds = (tx['donation_status'] ?? '').toString().toUpperCase();
    return ds == 'PAID' || ts == 'settlement' || ts == 'capture';
  }

  bool _isFailed(Map<String, dynamic> tx) {
    final ts = (tx['transaction_status'] ?? '').toString().toLowerCase();
    final ds = (tx['donation_status'] ?? '').toString().toUpperCase();
    return ts == 'cancel' || ts == 'expire' || ts == 'deny' || ds == 'FAILED';
  }

  Future<Map<String, dynamic>?> _waitUntilFinal({
    required String loginToken,
    required String orderId,
    int maxTries = 20,
    Duration interval = const Duration(seconds: 3),
  }) async {
    for (int i = 0; i < maxTries; i++) {
      if (_disposed) return null;

      final tx = await DonasiRepository.checkPaymentFirst(
        token,
        NetworkUrl.checkPayment(),
        loginToken,
        orderId: orderId,
      );

      if (_isPaid(tx) || _isFailed(tx)) return tx;
      await Future.delayed(interval);
    }
    return null;
  }

  Future<void> _processOrder(String loginToken, String orderId) async {
    if (_disposed) return;

    Map<String, dynamic> tx = await DonasiRepository.checkPaymentFirst(
      token,
      NetworkUrl.checkPayment(),
      loginToken,
      orderId: orderId,
    );

    // kalau masih pending -> tampilkan loading + polling
    if (!_isPaid(tx) && !_isFailed(tx)) {
      _showLoadingDialog();

      final waited = await _waitUntilFinal(
        loginToken: loginToken,
        orderId: orderId,
      );

      _hideDialogIfAny();

      if (_disposed) return;
      if (waited == null) {
        // belum final: nanti dicek lagi pas resumed berikutnya
        return;
      }
      tx = waited;
    }

    final ts = (tx['transaction_status'] ?? '').toString().toLowerCase();
    final ds = (tx['donation_status'] ?? '').toString().toUpperCase();
    final isPaid = _isPaid(tx);
    final isFailed = _isFailed(tx);

    _showResultDialog(
      title: isPaid ? "Pembayaran berhasil ✅" : "Pembayaran gagal ❌",
      message: "Order: $orderId\nStatus: ${ds.isNotEmpty ? ds : ts}",
    );

    if (isPaid || isFailed) {
      await Pref().clearLastOrderId();
    }

    // pindah tab Donasi
    openDonasiTab();
  }

  void _showLoadingDialog() {
    if (_disposed || _dialogShowing) return;
    _dialogShowing = true;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const AlertDialog(
        title: Text("Mengecek pembayaran"),
        content: Row(
          children: [
            SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
            SizedBox(width: 12),
            Expanded(child: Text("Menunggu update dari payment gateway...")),
          ],
        ),
      ),
    );
  }

  void _hideDialogIfAny() {
    if (_disposed) return;
    if (_dialogShowing && Navigator.canPop(context)) {
      Navigator.pop(context);
    }
    _dialogShowing = false;
  }

  void _showResultDialog({required String title, required String message}) {
    if (_disposed) return;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Tutup"),
          ),
        ],
      ),
    );
  }
}
