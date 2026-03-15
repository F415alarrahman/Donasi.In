import 'package:flutter/services.dart';

class AbiLoader {
  static Future<String> load() async {
    return await rootBundle.loadString(
      'assets/abi/CrowdfundingFiatReceipt.json',
    );
  }
}
