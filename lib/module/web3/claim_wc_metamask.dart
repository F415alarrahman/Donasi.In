import 'dart:typed_data';
import 'package:convert/convert.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:walletconnect_flutter_v2/walletconnect_flutter_v2.dart';
import 'package:web3dart/web3dart.dart';

class ClaimWcMetaMask {
  final String projectId;
  final String abiJson;

  Web3App? wc;
  SessionData? session;

  ClaimWcMetaMask({required this.projectId, required this.abiJson});

  Future<void> init() async {
    wc ??= await Web3App.createInstance(
      projectId: projectId,
      metadata: const PairingMetadata(
        name: 'DonasiApps',
        description: 'Claim NFT Badge',
        url: 'https://example.com',
        icons: ['https://walletconnect.com/walletconnect-logo.png'],
      ),
    );
  }

  Future<String> connectMetaMask({int chainId = 11155111}) async {
    await init();

    final requiredNamespaces = {
      'eip155': RequiredNamespace(
        chains: ['eip155:$chainId'],
        methods: ['eth_sendTransaction', 'eth_chainId', 'personal_sign'],
        events: ['accountsChanged', 'chainChanged'],
      ),
    };

    final resp = await wc!.connect(requiredNamespaces: requiredNamespaces);

    // ✅ Deeplink ke MetaMask (tanpa QR)
    final uri = resp.uri;
    if (uri == null) throw Exception("WC uri null");
    final deepLink = Uri.parse(
      "metamask://wc?uri=${Uri.encodeComponent(uri.toString())}",
    );

    final ok = await launchUrl(deepLink, mode: LaunchMode.externalApplication);
    if (!ok) {
      // fallback: buka universal link
      final fallback = Uri.parse(
        "https://metamask.app.link/wc?uri=${Uri.encodeComponent(uri.toString())}",
      );
      await launchUrl(fallback, mode: LaunchMode.externalApplication);
    }

    session = await resp.session.future;

    final accounts = session!.namespaces['eip155']!.accounts;
    // format: eip155:11155111:0xabc...
    return accounts.first.split(':').last;
  }

  Future<String> claim({
    required int chainId,
    required String fromAddress, // wallet user (yang connect)
    required String contractAddress,
    required String receiptId, // bytes32 0x...
    required String recipientWallet, // must == fromAddress
    required String signature, // 0x...
  }) async {
    if (session == null) throw Exception("Wallet belum connect");

    if (fromAddress.toLowerCase() != recipientWallet.toLowerCase()) {
      throw Exception("Wallet aktif beda dengan recipient_wallet");
    }

    // encode calldata (web3dart)
    final c = DeployedContract(
      ContractAbi.fromJson(abiJson, 'CrowdfundingFiatReceipt'),
      EthereumAddress.fromHex(contractAddress),
    );
    final fn = c.function('claimBadgeWithSig');

    final data = fn.encodeCall([
      _bytes32(receiptId),
      EthereumAddress.fromHex(recipientWallet),
      _bytes(signature),
    ]);

    final tx = {
      "from": fromAddress,
      "to": contractAddress,
      "data": "0x${hex.encode(data)}",
      "value": "0x0",
    };

    final res = await wc!.request(
      topic: session!.topic,
      chainId: 'eip155:$chainId',
      request: SessionRequestParams(
        method: 'eth_sendTransaction',
        params: [tx],
      ),
    );

    return res.toString(); // txHash
  }

  Uint8List _bytes(String hex0x) {
    final h = hex0x.startsWith('0x') ? hex0x.substring(2) : hex0x;
    return Uint8List.fromList(hex.decode(h));
  }

  Uint8List _bytes32(String hex0x) {
    final b = _bytes(hex0x);
    if (b.length != 32) throw Exception("receiptId harus bytes32");
    return b;
  }

  Future<void> disconnect() async {
    if (wc != null && session != null) {
      await wc!.disconnectSession(
        topic: session!.topic,
        reason: const WalletConnectError(
          code: 6000,
          message: "User disconnected",
        ),
      );
      session = null;
    }
  }
}
