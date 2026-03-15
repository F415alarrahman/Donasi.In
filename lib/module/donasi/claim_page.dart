import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'claim_notifier.dart';

class ClaimPage extends StatelessWidget {
  final String orderId;
  const ClaimPage({super.key, required this.orderId});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ClaimNotifier(context: context, orderId: orderId),
      child: Consumer<ClaimNotifier>(
        builder: (context, v, child) => Scaffold(
          appBar: AppBar(title: const Text("Claim NFT Badge")),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text("Order ID: $orderId"),
                const SizedBox(height: 12),

                ElevatedButton(
                  onPressed: v.loading ? null : v.connectWallet,
                  child: Text(
                    v.walletAddress == null
                        ? "Connect Wallet"
                        : "Wallet Connected",
                  ),
                ),

                const SizedBox(height: 8),
                Text(v.walletAddress ?? "Belum connect"),

                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: (v.walletAddress == null || v.loading)
                      ? null
                      : v.claim,
                  child: const Text("Claim Badge"),
                ),

                const SizedBox(height: 16),
                if (v.txHash != null) Text("TxHash:\n${v.txHash}"),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
