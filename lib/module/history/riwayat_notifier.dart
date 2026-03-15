import 'package:apps/module/web3/claim_wc_metamask.dart';
import 'package:apps/module/web3/claim_metamask.dart';
import 'package:apps/utils/dialog_loading.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:apps/models/my_donasi_models.dart';
import 'package:apps/network/network.dart';
import 'package:apps/pref/pref.dart';
import 'package:apps/repository/donasi_repository.dart';
import 'package:apps/utils/dialog_custom.dart';

class RiwayatNotifier extends ChangeNotifier {
  final BuildContext context;

  RiwayatNotifier({required this.context}) {
    init();
  }

  // ====== state list ======
  bool isLoading = true;
  List<MyDonasiModels> list = [];

  // ====== wallet state ======
  String? abiJson;
  String? walletAddress;

  // ganti ini ya
  static const wcProjectId = "ISI_PROJECT_ID_KAMU";

  ClaimWebMetaMask? _web;
  ClaimWcMetaMask? _mobile;

  Future<void> init() async {
    await fetch();
  }

  Future<void> _loadAbi() async {
    abiJson ??= await rootBundle.loadString(
      'assets/abi/CrowdfundingFiatReceipt.json',
    );
    _web = ClaimWebMetaMask(abiJson!);
    _mobile = ClaimWcMetaMask(projectId: wcProjectId, abiJson: abiJson!);
  }

  Future<void> fetch() async {
    try {
      isLoading = true;
      notifyListeners();

      final users = await Pref().getUser();
      if (users == null) {
        isLoading = false;
        notifyListeners();
        return;
      }

      final resp = await DonasiRepository.myDonations(
        token,
        NetworkUrl.myDonations(),
        users.loginToken,
        offset: 0,
        limit: 50,
      );

      if ((resp['value'] ?? 0) != 1) {
        isLoading = false;
        notifyListeners();
        CustomDialog.messageResponse(context, resp['message'].toString());
        return;
      }

      final data = (resp['data'] as List).cast<Map<String, dynamic>>();
      list = data.map((e) => MyDonasiModels.fromJson(e)).toList();
    } catch (e) {
      CustomDialog.messageResponse(context, e.toString());
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  // ====== connect wallet (dipakai buat ambil address) ======
  Future<void> connectWallet() async {
    try {
      await _loadAbi();

      DialogCustom().showLoading(context);

      if (kIsWeb) {
        walletAddress = await _web!.connect(chainId: 11155111);
      } else {
        walletAddress = await _mobile!.connectMetaMask(chainId: 11155111);
      }

      if (Navigator.canPop(context)) Navigator.pop(context);
      notifyListeners();

      CustomDialog.messageResponse(context, "Wallet: $walletAddress");
    } catch (e) {
      if (Navigator.canPop(context)) Navigator.pop(context);
      CustomDialog.messageResponse(context, e.toString());
    }
  }

  Future<void> disconnectWallet() async {
    if (_mobile != null) {
      await _mobile!.disconnect();
    }
    walletAddress = null;
    notifyListeners();
  }

  // ====== helper: apakah bisa mint? (pakai flag dari API) ======
  bool canMint(MyDonasiModels d) {
    return d.nft.canMint == true;
  }

  // ====== helper: apakah sudah minted? ======
  bool isMinted(MyDonasiModels d) {
    return (d.nft.nftStatus.toUpperCase() == "MINTED");
  }

  // ====== text tombol ======
  String mintButtonText(MyDonasiModels d) {
    if (isMinted(d)) return "Sudah Mint";
    if (!canMint(d)) return "Belum Bisa Mint";
    return "Mint NFT";
  }

  // ====== tombol enable/disable ======
  bool mintButtonEnabled(MyDonasiModels d) {
    if (isMinted(d)) return false;
    return canMint(d);
  }

  Future<void> claimBadge(MyDonasiModels d) async {
    if (walletAddress == null || walletAddress!.isEmpty) {
      CustomDialog.messageResponse(context, "Connect wallet dulu");
      return;
    }

    final users = await Pref().getUser();
    if (users == null) {
      CustomDialog.messageResponse(context, "Session invalid");
      return;
    }

    try {
      DialogCustom().showLoading(context);

      final resp = await DonasiRepository.claimPrepare(
        token,
        NetworkUrl.claimPepare(),
        users.loginToken,
        d.orderId,
        walletAddress!,
      );

      if ((resp['value'] ?? 0) != 1) {
        Navigator.pop(context);
        CustomDialog.messageResponse(context, resp['message']);
        return;
      }

      final prep = (resp['data'] as List).first;

      final chainId = int.parse(prep['chain_id'].toString());
      final contractAddress = prep['contract_address'].toString();
      final receiptId = prep['receipt_id'].toString();
      final recipientWallet = prep['recipient_wallet'].toString();
      final signature = prep['signature'].toString();

      if (kIsWeb) {
        await _web!.claim(
          chainId: chainId,
          contractAddress: contractAddress,
          receiptId: receiptId,
          recipientWallet: recipientWallet,
          signature: signature,
        );
      } else {
        await _mobile!.claim(
          chainId: chainId,
          fromAddress: walletAddress!,
          contractAddress: contractAddress,
          receiptId: receiptId,
          recipientWallet: recipientWallet,
          signature: signature,
        );
      }

      Navigator.pop(context);
      CustomDialog.messageResponse(context, "Badge berhasil di-claim ✅");

      await fetch();
    } catch (e) {
      if (Navigator.canPop(context)) Navigator.pop(context);
      CustomDialog.messageResponse(context, e.toString());
    }
  }

  // ====== ACTION: MINT per order ======
  Future<void> mintNft(MyDonasiModels d) async {
    if (!mintButtonEnabled(d)) {
      // biar gak spam klik
      CustomDialog.messageResponse(context, mintButtonText(d));
      return;
    }

    if (walletAddress == null || walletAddress!.isEmpty) {
      CustomDialog.messageResponse(context, "Connect wallet dulu");
      return;
    }

    final users = await Pref().getUser();
    if (users == null) {
      CustomDialog.messageResponse(
        context,
        "Session user tidak ada, login ulang",
      );
      return;
    }

    try {
      DialogCustom().showLoading(context);

      final mintResp = await DonasiRepository.mintNft(
        token,
        NetworkUrl.mintNft(),
        users.loginToken,
        orderId: d.orderId,
        walletAddress: walletAddress!,
      );

      if (Navigator.canPop(context)) Navigator.pop(context);

      if ((mintResp['value'] ?? 0) != 1) {
        CustomDialog.messageResponse(
          context,
          "Mint gagal:\n${mintResp['message']}",
        );
        return;
      }

      final data = mintResp['data'];
      String tx = "";
      String tokenId = "";

      if (data is List && data.isNotEmpty && data.first is Map) {
        tx = (data.first as Map)['mint_tx_hash']?.toString() ?? "";
        tokenId = (data.first as Map)['token_id']?.toString() ?? "";
      } else if (data is Map) {
        tx = data['mint_tx_hash']?.toString() ?? "";
        tokenId = data['token_id']?.toString() ?? "";
      }

      final shortTx = tx.length > 12
          ? "${tx.substring(0, 10)}...${tx.substring(tx.length - 6)}"
          : tx;

      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text("Mint dikirim (Pending) ⏳"),
          content: SelectableText("TokenID: $tokenId\nTX: $shortTx"),
          actions: [
            TextButton(
              onPressed: () async {
                await Clipboard.setData(ClipboardData(text: tx));
                Navigator.pop(context);
                CustomDialog.messageResponse(context, "TX copied ✅");
              },
              child: const Text("Copy TX"),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("OK"),
            ),
          ],
        ),
      );

      await fetch();
    } catch (e) {
      if (Navigator.canPop(context)) Navigator.pop(context);
      CustomDialog.messageResponse(context, e.toString());
    }
  }
}
