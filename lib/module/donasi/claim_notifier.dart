import 'package:apps/module/web3/claim_wc_metamask.dart';
import 'package:apps/module/web3/claim_metamask.dart';
import 'package:apps/utils/dialog_loading.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../network/network.dart';
import '../../pref/pref.dart';
import '../../repository/donasi_repository.dart';
import '../../utils/dialog_custom.dart';

class ClaimNotifier extends ChangeNotifier {
  final BuildContext context;
  final String orderId;

  ClaimNotifier({required this.context, required this.orderId}) {
    init();
  }

  String? abiJson;
  String? walletAddress;
  String? txHash;
  bool loading = false;

  // isi projectId kamu
  static const wcProjectId = "ISI_PROJECT_ID_KAMU";

  late ClaimWebMetaMask _web;
  late ClaimWcMetaMask _mobile;

  Future<void> init() async {
    abiJson = await rootBundle.loadString(
      'assets/abi/CrowdfundingFiatReceipt.json',
    );
    _web = ClaimWebMetaMask(abiJson!);
    _mobile = ClaimWcMetaMask(projectId: wcProjectId, abiJson: abiJson!);
    notifyListeners();
  }

  Future<void> connectWallet() async {
    try {
      loading = true;
      notifyListeners();

      if (abiJson == null) throw Exception("ABI belum siap");

      if (kIsWeb) {
        walletAddress = await _web.connect(chainId: 11155111);
      } else {
        walletAddress = await _mobile.connectMetaMask(chainId: 11155111);
      }

      notifyListeners();
    } catch (e) {
      CustomDialog.messageResponse(context, e.toString());
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<void> claim() async {
    if (walletAddress == null || walletAddress!.isEmpty) {
      CustomDialog.messageResponse(context, "Connect wallet dulu");
      return;
    }

    try {
      DialogCustom().showLoading(context);

      final users = await Pref().getUser();
      if (users == null) {
        Navigator.pop(context);
        CustomDialog.messageResponse(
          context,
          "Session user tidak ada, login ulang",
        );
        return;
      }

      // 1) call claim_prepare
      final resp = await DonasiRepository.claimPrepare(
        token,
        NetworkUrl.claimPepare(), // kalau kamu masih typo, ganti sesuai function kamu
        users.loginToken,
        orderId,
        walletAddress!,
      );

      Navigator.pop(context);

      if ((resp['value'] ?? 0) != 1) {
        CustomDialog.messageResponse(context, resp['message'].toString());
        return;
      }

      final data = (resp['data'] as List).first as Map<String, dynamic>;
      final chainId = int.parse(data['chain_id'].toString());
      final contractAddress = data['contract_address'].toString();
      final receiptId = data['receipt_id'].toString();
      final recipientWallet = data['recipient_wallet'].toString();
      final signature = data['signature'].toString();

      // 2) send tx
      DialogCustom().showLoading(context);

      if (kIsWeb) {
        txHash = await _web.claim(
          chainId: chainId,
          contractAddress: contractAddress,
          receiptId: receiptId,
          recipientWallet: recipientWallet,
          signature: signature,
        );
      } else {
        txHash = await _mobile.claim(
          chainId: chainId,
          fromAddress: walletAddress!,
          contractAddress: contractAddress,
          receiptId: receiptId,
          recipientWallet: recipientWallet,
          signature: signature,
        );
      }

      Navigator.pop(context);
      notifyListeners();

      CustomDialog.messageResponse(context, "Claim tx terkirim:\n$txHash");
    } catch (e) {
      if (Navigator.canPop(context)) Navigator.pop(context);
      CustomDialog.messageResponse(context, e.toString());
    }
  }
}
