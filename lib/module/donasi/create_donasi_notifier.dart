import 'dart:async';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:apps/models/users_models.dart';
import 'package:apps/models/transaksi_models.dart';
import 'package:apps/pref/pref.dart';
import 'package:apps/utils/dialog_custom.dart';
import 'package:apps/network/network.dart';
import 'package:apps/repository/donasi_repository.dart';

class CreateDonasiNotifier extends ChangeNotifier {
  final BuildContext context;
  final int campaignId;

  CreateDonasiNotifier({required this.context, required this.campaignId}) {
    init();
  }

  UsersModels? users;

  final messageC = TextEditingController();
  bool isAnonymous = false;

  final presetAmounts = const [10000, 20000, 30000, 50000, 100000, 500000];
  int selectedAmount = 30000;

  bool useCustomAmount = false;
  final customAmountC = TextEditingController();

  bool isSubmitting = false;
  TransaksiModels? trx;

  Timer? _pollTimer;
  int _pollCount = 0;
  bool _disposed = false;

  Future<void> init() async {
    users = await Pref().getUser();
    notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    _pollTimer?.cancel();
    messageC.dispose();
    customAmountC.dispose();
    super.dispose();
  }

  int get finalAmount {
    if (!useCustomAmount) return selectedAmount;
    final raw = customAmountC.text
        .replaceAll('.', '')
        .replaceAll(',', '')
        .trim();
    return int.tryParse(raw) ?? 0;
  }

  void selectPreset(int amount) {
    selectedAmount = amount;
    useCustomAmount = false;
    customAmountC.clear();
    notifyListeners();
  }

  void toggleCustom(bool v) {
    useCustomAmount = v;
    if (!v) customAmountC.clear();
    notifyListeners();
  }

  void toggleAnon(bool v) {
    isAnonymous = v;
    notifyListeners();
  }

  Future<void> submit() => submitCreateAndPay();

  Future<void> submitCreateAndPay() async {
    if (users == null) return;

    final amount = finalAmount;
    if (amount <= 0) {
      CustomDialog.messageResponse(context, "Nominal harus > 0");
      return;
    }

    isSubmitting = true;
    notifyListeners();

    try {
      final created = await DonasiRepository.createDonation(
        token,
        NetworkUrl.createDonation(),
        users!.loginToken,
        campaignId: campaignId,
        amountIdr: amount,
        message: messageC.text.trim(),
        isAnonymous: isAnonymous,
      );

      trx = created;
      await Pref().setLastOrderId(created.orderId);
      notifyListeners();

      final uri = Uri.parse(created.redirectUrl);
      final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!ok) {
        CustomDialog.messageResponse(
          context,
          "Gagal membuka halaman pembayaran.",
        );
        isSubmitting = false;
        notifyListeners();
        return;
      }

      // ✅ polling
      startPolling(created.orderId);
    } catch (e) {
      CustomDialog.messageResponse(context, e.toString());
    }

    isSubmitting = false;
    notifyListeners();
  }

  void startPolling(String orderId) {
    _pollTimer?.cancel();
    _pollCount = 0;

    _pollTimer = Timer.periodic(const Duration(seconds: 3), (_) async {
      _pollCount++;

      try {
        final tx = await DonasiRepository.checkPaymentFirst(
          token,
          NetworkUrl.checkPayment(),
          users!.loginToken,
          orderId: orderId,
        );

        final status = (tx['transaction_status'] ?? '')
            .toString()
            .toLowerCase();
        final donationStatus = (tx['donation_status'] ?? '')
            .toString()
            .toUpperCase();

        final isPaid =
            donationStatus == 'PAID' ||
            status == 'settlement' ||
            status == 'capture';

        final isFailed =
            status == 'cancel' ||
            status == 'expire' ||
            status == 'deny' ||
            donationStatus == 'FAILED';

        if (isPaid) {
          _pollTimer?.cancel();

          if (!_disposed) {
            CustomDialog.messageResponse(context, "Pembayaran berhasil ✅");
          }

          // ✅ jangan sync onchain di sini
          // biarin backend cron yang urus
          return;
        }

        if (isFailed) {
          _pollTimer?.cancel();
          if (!_disposed) {
            CustomDialog.messageResponse(context, "Pembayaran gagal ($status)");
          }
          return;
        }
      } catch (_) {}

      if (_pollCount >= 20) {
        _pollTimer?.cancel();
      }
    });
  }

  String rupiah(int value) {
    final f = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 0,
    );
    return f.format(value);
  }
}
