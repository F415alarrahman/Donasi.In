import 'dart:async';
import 'package:flutter/material.dart';

import 'package:apps/network/network.dart';
import 'package:apps/pref/pref.dart';
import 'package:apps/models/users_models.dart';
import 'package:apps/repository/donasi_repository.dart';
import 'package:apps/utils/colors.dart';

class PaymentStatusSheet extends StatefulWidget {
  final String orderId;
  const PaymentStatusSheet({super.key, required this.orderId});

  @override
  State<PaymentStatusSheet> createState() => _PaymentStatusSheetState();
}

class _PaymentStatusSheetState extends State<PaymentStatusSheet> {
  UsersModels? users;
  Timer? _timer;
  int _count = 0;

  bool loading = true;
  String statusText = "checking...";
  String subtitle = "Sedang mengecek status pembayaran...";
  bool isSuccess = false;
  bool isFailed = false;

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    users = await Pref().getUser();
    if (!mounted) return;

    await _checkOnce();
    _startPolling();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startPolling() {
    _timer?.cancel();
    _count = 0;

    _timer = Timer.periodic(const Duration(seconds: 3), (_) async {
      _count++;
      await _checkOnce();

      if (_count >= 20 || isSuccess || isFailed) {
        _timer?.cancel();
      }
    });
  }

  Future<void> _checkOnce() async {
    if (users == null) return;

    try {
      // ✅ ambil 1 transaksi pertama (Map)
      final tx = await DonasiRepository.checkPaymentFirst(
        token,
        NetworkUrl.checkPayment(),
        users!.loginToken,
        orderId: widget.orderId,
      );

      final ts = (tx['transaction_status'] ?? '').toString().toLowerCase();
      final ds = (tx['donation_status'] ?? '').toString().toUpperCase();

      if (!mounted) return;

      setState(() {
        loading = false;
        statusText = ds.isNotEmpty ? ds : (ts.isNotEmpty ? ts : "pending");

        // sukses
        if (ds == "PAID" || ts == "settlement" || ts == "capture") {
          isSuccess = true;
          isFailed = false;
          subtitle = "Pembayaran berhasil ✅";
        }
        // gagal
        else if (ts == "cancel" ||
            ts == "expire" ||
            ts == "deny" ||
            ds == "FAILED") {
          isFailed = true;
          isSuccess = false;
          subtitle = "Pembayaran gagal ($statusText)";
        }
        // masih pending
        else {
          isSuccess = false;
          isFailed = false;
          subtitle = "Menunggu konfirmasi... (auto refresh)";
        }
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        loading = false;
        subtitle = "Gagal cek status, coba lagi...";
      });
    }
  }

  Color get _badgeColor {
    if (isSuccess) return Colors.green;
    if (isFailed) return Colors.red;
    return Colors.orange;
  }

  IconData get _icon {
    if (isSuccess) return Icons.check_circle;
    if (isFailed) return Icons.cancel;
    return Icons.hourglass_bottom;
  }

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.of(context).viewInsets.bottom;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(left: 12, right: 12, bottom: bottom + 12),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            boxShadow: const [
              BoxShadow(
                blurRadius: 18,
                offset: Offset(0, 10),
                color: Color(0x22000000),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 48,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.black12,
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        "Status Pembayaran",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),
                const SizedBox(height: 6),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: _badgeColor.withOpacity(0.10),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: _badgeColor.withOpacity(0.35)),
                  ),
                  child: Row(
                    children: [
                      Icon(_icon, color: _badgeColor),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          subtitle,
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            color: _badgeColor,
                          ),
                        ),
                      ),
                      if (!isSuccess && !isFailed && loading)
                        const SizedBox(
                          height: 18,
                          width: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                    ],
                  ),
                ),

                const SizedBox(height: 10),
                _metaRow("Order ID", widget.orderId),
                _metaRow("Status", statusText),

                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: _checkOnce,
                        child: const Text(
                          "Cek Sekarang",
                          style: TextStyle(fontWeight: FontWeight.w800),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: colorPrimary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () => Navigator.pop(context),
                        child: const Text(
                          "Tutup",
                          style: TextStyle(
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _metaRow(String k, String v) {
    return Container(
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black12),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 80,
            child: Text(
              k,
              style: const TextStyle(
                color: Colors.black54,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          Expanded(
            child: Text(
              v,
              style: const TextStyle(fontWeight: FontWeight.w800),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
