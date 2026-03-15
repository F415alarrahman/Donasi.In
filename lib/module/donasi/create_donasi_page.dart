import 'package:apps/module/donasi/create_donasi_notifier.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:apps/utils/colors.dart';

class CreateDonasiPage extends StatelessWidget {
  final int campaignId;
  const CreateDonasiPage({super.key, required this.campaignId});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) =>
          CreateDonasiNotifier(context: context, campaignId: campaignId),
      child: Consumer<CreateDonasiNotifier>(
        builder: (context, v, _) {
          final amountText = v.useCustomAmount
              ? "Rp ${v.rupiah(v.finalAmount)}"
              : "Rp ${v.rupiah(v.selectedAmount)}";

          return Padding(
            padding: EdgeInsets.only(
              left: 16,
              right: 16,
              top: 16,
              bottom: MediaQuery.of(context).viewInsets.bottom + 16,
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      const Expanded(
                        child: Text(
                          "Konfirmasi Donasi",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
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

                  // Ringkasan nominal
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade50,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.black12),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.payments_outlined, size: 18),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            "Nominal: $amountText",
                            style: const TextStyle(fontWeight: FontWeight.w800),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 12),

                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Pilih nominal",
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        color: Colors.grey.shade800,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),

                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: v.presetAmounts.map((amt) {
                      final selected =
                          !v.useCustomAmount && v.selectedAmount == amt;
                      return ChoiceChip(
                        label: Text("Rp ${v.rupiah(amt)}"),
                        selected: selected,
                        onSelected: (_) => v.selectPreset(amt),
                        selectedColor: colorPrimary.withOpacity(0.18),
                        labelStyle: TextStyle(
                          fontWeight: FontWeight.w800,
                          color: selected ? colorPrimary : Colors.black87,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(999),
                          side: BorderSide(
                            color: selected
                                ? colorPrimary.withOpacity(0.5)
                                : Colors.black12,
                          ),
                        ),
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 12),

                  // Nominal lain
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black12),
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.white,
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            const Expanded(
                              child: Text(
                                "Nominal lain",
                                style: TextStyle(fontWeight: FontWeight.w800),
                              ),
                            ),
                            Switch(
                              value: v.useCustomAmount,
                              onChanged: v.toggleCustom,
                            ),
                          ],
                        ),
                        if (v.useCustomAmount) ...[
                          const SizedBox(height: 8),
                          TextField(
                            controller: v.customAmountC,
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              hintText: "Masukkan nominal (contoh: 75000)",
                              prefixText: "Rp ",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            onChanged: (_) => v.notifyListeners(),
                          ),
                          const SizedBox(height: 6),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              "Nominal dipakai: Rp ${v.rupiah(v.finalAmount)}",
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.black54,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Message
                  TextField(
                    controller: v.messageC,
                    maxLines: 3,
                    decoration: InputDecoration(
                      labelText: "Pesan (opsional)",
                      hintText: "Contoh: Semoga bermanfaat 🤍",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  // Anonymous
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        const Expanded(
                          child: Text(
                            "Donasi sebagai anonim",
                            style: TextStyle(fontWeight: FontWeight.w800),
                          ),
                        ),
                        Switch(value: v.isAnonymous, onChanged: v.toggleAnon),
                      ],
                    ),
                  ),

                  const SizedBox(height: 14),

                  SizedBox(
                    width: double.infinity,
                    height: 46,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: colorPrimary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: v.isSubmitting ? null : v.submitCreateAndPay,
                      child: Text(
                        v.isSubmitting ? "Memproses..." : "Lanjut Bayar",
                        style: const TextStyle(
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
