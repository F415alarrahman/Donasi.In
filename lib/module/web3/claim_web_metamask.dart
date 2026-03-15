import 'dart:js_util' as js_util;
import 'package:flutter/foundation.dart';
import 'package:flutter_web3/flutter_web3.dart';

class ClaimWebMetaMask {
  final String abiJson;
  ClaimWebMetaMask(this.abiJson);

  Ethereum get _eth {
    final e = ethereum;
    if (e == null) throw Exception("MetaMask tidak terdeteksi");
    return e;
  }

  Future<String> connect({int chainId = 11155111}) async {
    if (!kIsWeb) throw Exception("Web only");
    if (!Ethereum.isSupported) throw Exception("MetaMask tidak terdeteksi");

    final accounts = await _eth.requestAccount();
    final cur = await _eth.getChainId();
    if (cur != chainId) {
      await _eth.walletSwitchChain(chainId);
    }
    return accounts.first;
  }

  Future<String> claim({
    required int chainId,
    required String contractAddress,
    required String receiptId,
    required String recipientWallet,
    required String signature,
  }) async {
    if (!kIsWeb) throw Exception("Web only");
    if (!Ethereum.isSupported) throw Exception("MetaMask tidak terdeteksi");

    final accounts = await _eth.requestAccount();
    final active = accounts.first;

    if (active.toLowerCase() != recipientWallet.toLowerCase()) {
      throw Exception("Wallet aktif beda dengan recipient_wallet");
    }

    final cur = await _eth.getChainId();
    if (cur != chainId) {
      await _eth.walletSwitchChain(chainId);
    }

    // ✅ FIX untuk versi kamu: provider static
    final mm = _metamaskProvider();
    final provider = Web3Provider(mm);
    final signer = provider.getSigner();

    final contract = Contract(contractAddress, Interface(abiJson), signer);

    final tx = await contract.send('claimBadgeWithSig', [
      receiptId,
      recipientWallet,
      signature,
    ]);

    return tx.hash;
  }
}

dynamic _metamaskProvider() {
  final eth = ethereum;
  if (eth == null) throw Exception("MetaMask tidak terdeteksi");

  // ambil window.ethereum.providers kalau ada
  try {
    final providers = js_util.getProperty(eth, 'providers');
    if (providers != null) {
      final len = js_util.getProperty(providers, 'length') as int;
      for (var i = 0; i < len; i++) {
        final p = js_util.getProperty(providers, i);
        final isMM = js_util.getProperty(p, 'isMetaMask');
        if (isMM == true) return p; // ✅ pilih MetaMask
      }
      // fallback: ambil provider index 0
      if (len > 0) return js_util.getProperty(providers, 0);
    }
  } catch (_) {
    // ignore
  }

  // fallback: single provider
  return eth;
}
