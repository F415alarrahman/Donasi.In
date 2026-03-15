import 'package:apps/module/history/riwayat_notifier.dart';
import 'package:apps/utils/colors.dart';
import 'package:apps/utils/images_path.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class RiwayatPage extends StatelessWidget {
  const RiwayatPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => RiwayatNotifier(context: context),
      child: Consumer<RiwayatNotifier>(
        builder: (context, v, child) => Scaffold(
          backgroundColor: Colors.grey[300],
          body: SafeArea(
            child: Center(
              child: Container(
                color: Colors.white,
                width: MediaQuery.of(context).size.width > 600
                    ? 400
                    : MediaQuery.of(context).size.width,
                child: Column(
                  children: [
                    // TOPBAR
                    Container(
                      height: 56,
                      width: double.infinity,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(ImageAssets.bgPatern),
                          fit: BoxFit.cover,
                          alignment: Alignment.topCenter,
                        ),
                      ),
                      child: Row(
                        children: [
                          const SizedBox(width: 8),
                          const Text(
                            "Riwayat Donasi",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Spacer(),
                          // CONNECT WALLET BUTTON
                          Padding(
                            padding: const EdgeInsets.only(right: 10),
                            child: InkWell(
                              onTap: () {
                                if (v.walletAddress == null) {
                                  v.connectWallet();
                                } else {
                                  v.disconnectWallet();
                                }
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  v.walletAddress == null
                                      ? "Connect"
                                      : "Disconnect",
                                  style: const TextStyle(
                                    color: colorPrimary,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // BODY
                    Expanded(
                      child: v.isLoading
                          ? const Center(child: CircularProgressIndicator())
                          : v.list.isEmpty
                          ? const Center(child: Text("Belum ada donasi."))
                          : ListView.builder(
                              padding: const EdgeInsets.all(12),
                              itemCount: v.list.length,
                              itemBuilder: (context, i) {
                                final d = v.list[i];

                                final isMinted =
                                    d.nft.nftStatus.toUpperCase() == "MINTED";
                                final canClaim = d.claim.canClaim == true;

                                // helper kecil biar rapi
                                Widget rowInfo(
                                  String label,
                                  String value, {
                                  bool copyable = false,
                                }) {
                                  return Padding(
                                    padding: const EdgeInsets.only(bottom: 6),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        SizedBox(
                                          width: 105,
                                          child: Text(
                                            label,
                                            style: TextStyle(
                                              color: Colors.grey[700],
                                              fontSize: 12,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          child: Text(
                                            value.isEmpty ? "-" : value,
                                            style: const TextStyle(
                                              fontSize: 12,
                                            ),
                                          ),
                                        ),
                                        if (copyable && value.isNotEmpty) ...[
                                          const SizedBox(width: 6),
                                          InkWell(
                                            onTap: () async {
                                              await Clipboard.setData(
                                                ClipboardData(text: value),
                                              );
                                              ScaffoldMessenger.of(
                                                context,
                                              ).showSnackBar(
                                                const SnackBar(
                                                  content: Text("Disalin"),
                                                ),
                                              );
                                            },
                                            child: const Icon(
                                              Icons.copy,
                                              size: 16,
                                            ),
                                          ),
                                        ],
                                      ],
                                    ),
                                  );
                                }

                                Widget pill(String text, Color bg, Color fg) {
                                  return Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 6,
                                    ),
                                    decoration: BoxDecoration(
                                      color: bg,
                                      borderRadius: BorderRadius.circular(999),
                                    ),
                                    child: Text(
                                      text,
                                      style: TextStyle(
                                        fontSize: 11,
                                        color: fg,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  );
                                }

                                Color statusColor(String s) {
                                  final up = s.toUpperCase();
                                  if (up.contains("SUCCESS") ||
                                      up.contains("PAID") ||
                                      up.contains("MINTED")) {
                                    return Colors.green;
                                  }
                                  if (up.contains("FAILED") ||
                                      up.contains("CANCEL") ||
                                      up.contains("REJECT")) {
                                    return Colors.red;
                                  }
                                  if (up.contains("PENDING") ||
                                      up.contains("PROCESS")) {
                                    return Colors.orange;
                                  }
                                  return Colors.blueGrey;
                                }

                                final donationCol = statusColor(
                                  d.donationStatus,
                                );
                                final onchainCol = statusColor(
                                  d.onchainReceipt.status,
                                );
                                final nftCol = statusColor(d.nft.nftStatus);

                                final contract =
                                    d.campaign.contractAddress ?? "";
                                final chain = (d.campaign.chainName ?? "")
                                    .toLowerCase();
                                final explorerBase = chain == "sepolia"
                                    ? "https://sepolia.etherscan.io/tx/"
                                    : "https://etherscan.io/tx/"; // fallback

                                return Container(
                                  margin: const EdgeInsets.only(bottom: 12),
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(
                                      color: Colors.grey[300]!,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        blurRadius: 12,
                                        spreadRadius: 0,
                                        offset: const Offset(0, 6),
                                        color: Colors.black.withOpacity(0.06),
                                      ),
                                    ],
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: [
                                      // Header: title + status pills
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Expanded(
                                            child: Text(
                                              d.campaign.title,
                                              style: const TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 14,
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 8),
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.end,
                                            children: [
                                              pill(
                                                d.donationStatus,
                                                donationCol.withOpacity(0.12),
                                                donationCol,
                                              ),
                                              const SizedBox(height: 6),
                                              pill(
                                                "Onchain: ${d.onchainReceipt.status}",
                                                onchainCol.withOpacity(0.12),
                                                onchainCol,
                                              ),
                                              const SizedBox(height: 6),
                                              pill(
                                                "NFT: ${d.nft.nftStatus}",
                                                nftCol.withOpacity(0.12),
                                                nftCol,
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),

                                      const SizedBox(height: 10),
                                      rowInfo(
                                        "Order ID",
                                        d.orderId,
                                        copyable: true,
                                      ),
                                      rowInfo(
                                        "Amount (IDR)",
                                        d.amountIdr?.toString() ?? "0",
                                      ),
                                      rowInfo(
                                        "Campaign ID",
                                        "${d.campaign.campaignIdDb} (DB) / ${d.campaign.campaignIdOnchain} (Onchain)",
                                      ),

                                      // Expand detail
                                      const SizedBox(height: 6),
                                      Theme(
                                        data: Theme.of(context).copyWith(
                                          dividerColor: Colors.transparent,
                                        ),
                                        child: ExpansionTile(
                                          tilePadding: EdgeInsets.zero,
                                          childrenPadding:
                                              const EdgeInsets.only(top: 6),
                                          title: const Text(
                                            "Detail Lengkap",
                                            style: TextStyle(
                                              fontWeight: FontWeight.w800,
                                              fontSize: 13,
                                            ),
                                          ),
                                          subtitle: Text(
                                            "Klik untuk lihat contract, tx hash, tanggal, claim & receipt",
                                            style: TextStyle(
                                              fontSize: 11,
                                              color: Colors.grey[600],
                                            ),
                                          ),
                                          children: [
                                            // Campaign
                                            Container(
                                              padding: const EdgeInsets.all(10),
                                              decoration: BoxDecoration(
                                                color: Colors.grey[50],
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                                border: Border.all(
                                                  color: Colors.grey[200]!,
                                                ),
                                              ),
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.stretch,
                                                children: [
                                                  const Text(
                                                    "Campaign",
                                                    style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.w800,
                                                      fontSize: 12,
                                                    ),
                                                  ),
                                                  const SizedBox(height: 8),
                                                  rowInfo(
                                                    "Target",
                                                    (d.campaign.targetIdr ?? 0)
                                                        .toString(),
                                                  ),
                                                  rowInfo(
                                                    "Collected",
                                                    (d.campaign.collectedIdr ??
                                                            0)
                                                        .toString(),
                                                  ),
                                                  rowInfo(
                                                    "Start",
                                                    d.campaign.startAt ?? "-",
                                                  ),
                                                  rowInfo(
                                                    "End",
                                                    d.campaign.endAt ?? "-",
                                                  ),
                                                  rowInfo(
                                                    "Status",
                                                    d.campaign.status ?? "-",
                                                  ),
                                                  rowInfo(
                                                    "Chain",
                                                    d.campaign.chainName ?? "-",
                                                  ),
                                                  rowInfo(
                                                    "Contract",
                                                    contract,
                                                    copyable: true,
                                                  ),
                                                ],
                                              ),
                                            ),

                                            const SizedBox(height: 10),

                                            // Onchain receipt
                                            Container(
                                              padding: const EdgeInsets.all(10),
                                              decoration: BoxDecoration(
                                                color: Colors.grey[50],
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                                border: Border.all(
                                                  color: Colors.grey[200]!,
                                                ),
                                              ),
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.stretch,
                                                children: [
                                                  const Text(
                                                    "On-chain Receipt",
                                                    style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.w800,
                                                      fontSize: 12,
                                                    ),
                                                  ),
                                                  const SizedBox(height: 8),
                                                  rowInfo(
                                                    "Status",
                                                    d.onchainReceipt.status ??
                                                        "-",
                                                  ),
                                                  rowInfo(
                                                    "Provider",
                                                    d.onchainReceipt.provider ??
                                                        "-",
                                                  ),
                                                  rowInfo(
                                                    "Reference",
                                                    d
                                                            .onchainReceipt
                                                            .reference ??
                                                        "-",
                                                    copyable: true,
                                                  ),
                                                  rowInfo(
                                                    "Ref Hash",
                                                    d
                                                            .onchainReceipt
                                                            .referenceHash ??
                                                        "-",
                                                    copyable: true,
                                                  ),
                                                  rowInfo(
                                                    "Receipt ID",
                                                    d
                                                            .onchainReceipt
                                                            .receiptId ??
                                                        "-",
                                                    copyable: true,
                                                  ),
                                                  rowInfo(
                                                    "TX Hash",
                                                    d
                                                            .onchainReceipt
                                                            .recordTxHash ??
                                                        "-",
                                                    copyable: true,
                                                  ),
                                                  rowInfo(
                                                    "Block",
                                                    d.onchainReceipt.blockNumber
                                                            ?.toString() ??
                                                        "-",
                                                  ),
                                                  rowInfo(
                                                    "Recorded At",
                                                    d
                                                            .onchainReceipt
                                                            .recordedAt ??
                                                        "-",
                                                  ),
                                                  if ((d
                                                              .onchainReceipt
                                                              .recordTxHash ??
                                                          "")
                                                      .isNotEmpty)
                                                    SizedBox(height: 8),
                                                  SizedBox(
                                                    width: double.infinity,
                                                    height: 45,
                                                    child: ElevatedButton(
                                                      style: ElevatedButton.styleFrom(
                                                        backgroundColor:
                                                            colorPrimary,
                                                        shape: RoundedRectangleBorder(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                10,
                                                              ),
                                                        ),
                                                      ),
                                                      onPressed: () async {
                                                        final url =
                                                            "$explorerBase${d.onchainReceipt.recordTxHash}";
                                                        await launchUrl(
                                                          Uri.parse(url),
                                                          mode: LaunchMode
                                                              .externalApplication,
                                                        );
                                                      },
                                                      child: const Text(
                                                        "Lihat TX Receipt di Explorer",
                                                        style: TextStyle(
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          color: Colors.white,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  if ((d
                                                              .onchainReceipt
                                                              .errorMessage ??
                                                          "")
                                                      .isNotEmpty)
                                                    Text(
                                                      "Error: ${d.onchainReceipt.errorMessage}",
                                                      style: const TextStyle(
                                                        color: Colors.red,
                                                        fontSize: 12,
                                                      ),
                                                    ),
                                                ],
                                              ),
                                            ),

                                            const SizedBox(height: 10),

                                            // Claim + NFT
                                            Container(
                                              padding: const EdgeInsets.all(10),
                                              decoration: BoxDecoration(
                                                color: Colors.grey[50],
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                                border: Border.all(
                                                  color: Colors.grey[200]!,
                                                ),
                                              ),
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.stretch,
                                                children: [
                                                  const Text(
                                                    "Claim & NFT",
                                                    style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.w800,
                                                      fontSize: 12,
                                                    ),
                                                  ),
                                                  const SizedBox(height: 8),
                                                  rowInfo(
                                                    "Claim Status",
                                                    d.claim.claimStatus ?? "-",
                                                  ),
                                                  rowInfo(
                                                    "Can Claim",
                                                    (d.claim.canClaim ?? false)
                                                        .toString(),
                                                  ),
                                                  rowInfo(
                                                    "Claim TX",
                                                    d.claim.claimTxHash ?? "-",
                                                    copyable: true,
                                                  ),
                                                  rowInfo(
                                                    "Claim Wallet",
                                                    d.claim.claimedWalletAddress ??
                                                        "-",
                                                    copyable: true,
                                                  ),
                                                  rowInfo(
                                                    "Claimed At",
                                                    d.claim.claimedAt ?? "-",
                                                  ),

                                                  const SizedBox(height: 8),
                                                  rowInfo(
                                                    "NFT Status",
                                                    d.nft.nftStatus ?? "-",
                                                  ),
                                                  rowInfo(
                                                    "Can Mint",
                                                    (d.nft.canMint ?? false)
                                                        .toString(),
                                                  ),
                                                  rowInfo(
                                                    "Token ID",
                                                    d.nft.tokenId?.toString() ??
                                                        "-",
                                                  ),
                                                  rowInfo(
                                                    "Mint Wallet",
                                                    d.nft.walletAddress ?? "-",
                                                    copyable: true,
                                                  ),
                                                  rowInfo(
                                                    "Mint TX",
                                                    d.nft.mintTxHash ?? "-",
                                                    copyable: true,
                                                  ),
                                                  rowInfo(
                                                    "Minted At",
                                                    d.nft.mintedAt ?? "-",
                                                  ),

                                                  if (canClaim)
                                                    SizedBox(height: 8),
                                                  SizedBox(
                                                    width: double.infinity,
                                                    height: 45,
                                                    child: ElevatedButton(
                                                      style: ElevatedButton.styleFrom(
                                                        backgroundColor:
                                                            colorPrimary,
                                                        shape: RoundedRectangleBorder(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                10,
                                                              ),
                                                        ),
                                                      ),
                                                      onPressed: () async {
                                                        v.claimBadge(d);
                                                      },
                                                      child: const Text(
                                                        "Claim Badge",
                                                        style: TextStyle(
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          color: Colors.white,
                                                        ),
                                                      ),
                                                    ),
                                                  ),

                                                  if (isMinted &&
                                                      (d.nft.mintTxHash ?? "")
                                                          .isNotEmpty)
                                                    SizedBox(
                                                      width: double.infinity,
                                                      height: 45,
                                                      child: ElevatedButton(
                                                        style: ElevatedButton.styleFrom(
                                                          backgroundColor:
                                                              colorPrimary,
                                                          shape: RoundedRectangleBorder(
                                                            borderRadius:
                                                                BorderRadius.circular(
                                                                  10,
                                                                ),
                                                          ),
                                                        ),
                                                        onPressed: () async {
                                                          final url =
                                                              "$explorerBase${d.nft.mintTxHash}";
                                                          await launchUrl(
                                                            Uri.parse(url),
                                                            mode: LaunchMode
                                                                .externalApplication,
                                                          );
                                                        },
                                                        child: const Text(
                                                          "Lihat NFT di Explorer",
                                                          style: TextStyle(
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            color: Colors.white,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
