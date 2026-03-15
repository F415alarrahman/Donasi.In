class ClaimWebMetaMask {
  final String abiJson;
  ClaimWebMetaMask(this.abiJson);

  Future<String> connect({int chainId = 11155111}) async {
    throw UnsupportedError("ClaimWebMetaMask hanya untuk Web");
  }

  Future<String> claim({
    required int chainId,
    required String contractAddress,
    required String receiptId,
    required String recipientWallet,
    required String signature,
  }) async {
    throw UnsupportedError("ClaimWebMetaMask hanya untuk Web");
  }
}
