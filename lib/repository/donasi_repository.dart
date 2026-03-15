import 'package:apps/models/transaksi_models.dart';
import 'package:apps/network/network.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class DonasiRepository {
  static Future<TransaksiModels> createDonation(
    String token,
    String url,
    String loginToken, {
    required int campaignId,
    required int amountIdr,
    String? message,
    bool isAnonymous = false,
  }) async {
    final formData = FormData.fromMap({
      "token": token,
      "login_token": loginToken,
      "campaign_id": campaignId.toString(),
      "amount_idr": amountIdr.toString(),
      if (message != null && message.trim().isNotEmpty)
        "message": message.trim(),
      "is_anonymous": isAnonymous ? "1" : "0",
    });

    final dio = Dio();
    dio.options.headers['x-username'] = xusername;
    dio.options.headers['x-password'] = xpassword;

    if (kDebugMode) {
      print("ENDPOINT URL : $url");
      print("FIELDS: ${formData.fields}");
    }

    final res = await dio.post(url, data: formData);

    if (kDebugMode) {
      print("STATUS: ${res.statusCode}");
      print("DATA: ${res.data}");
    }

    final body = res.data;
    if (res.statusCode != 200) {
      throw Exception("HTTP ${res.statusCode}");
    }
    if (body is! Map) {
      throw Exception("Response bukan JSON Map");
    }
    if ((body['value'] ?? 0) != 1) {
      throw Exception(body['message'] ?? "Gagal create donation");
    }

    final data = body['data'];
    if (data is! List || data.isEmpty || data.first is! Map) {
      throw Exception("Format data create_donation tidak sesuai");
    }

    return TransaksiModels.fromJson(Map<String, dynamic>.from(data.first));
  }

  /// ✅ Ambil 1 transaksi pertama (Map) dari response check_payment
  static Future<Map<String, dynamic>> checkPaymentFirst(
    String token,
    String url,
    String loginToken, {
    required String orderId,
  }) async {
    final formData = FormData.fromMap({
      "token": token,
      "login_token": loginToken,
      "order_id": orderId,
    });

    final dio = Dio();
    dio.options.headers['x-username'] = xusername;
    dio.options.headers['x-password'] = xpassword;

    if (kDebugMode) {
      print("ENDPOINT URL : $url");
    }

    final response = await dio.post(url, data: formData);

    if (kDebugMode) {
      print("RESPONSE STATUS CODE : ${response.statusCode}");
      print("RESPONSE DATA : ${response.data}");
    }

    if (response.statusCode != 200) {
      throw Exception("HTTP ${response.statusCode}");
    }

    final body = response.data;
    if (body is! Map) throw Exception("Response bukan JSON Map");

    if ((body['value'] ?? 0) != 1) {
      throw Exception(body['message'] ?? "Gagal cek status pembayaran");
    }

    final data = body['data'];

    // format umum: { value:1, data:[{...}] }
    if (data is List && data.isNotEmpty && data.first is Map) {
      return Map<String, dynamic>.from(data.first);
    }

    // fallback kalau server kadang ngirim {data:{...}}
    if (data is Map) {
      return Map<String, dynamic>.from(data);
    }

    throw Exception("Format data check_payment tidak sesuai");
  }

  /// ✅ Convenience: return status transaksi aja (String)
  static Future<String> checkPaymentStatus(
    String token,
    String url,
    String loginToken, {
    required String orderId,
  }) async {
    final first = await checkPaymentFirst(
      token,
      url,
      loginToken,
      orderId: orderId,
    );
    return (first['transaction_status'] ?? '').toString().toLowerCase();
  }

  static Future<Map<String, dynamic>> syncOnchainReceipts(
    String token,
    String url,
    String loginToken,
  ) async {
    final formData = FormData.fromMap({
      "token": token,
      "login_token": loginToken,
    });

    final dio = Dio();
    dio.options.headers['x-username'] = xusername;
    dio.options.headers['x-password'] = xpassword;

    if (kDebugMode) {
      print("ENDPOINT URL : $url");
    }

    final response = await dio.post(url, data: formData);

    if (kDebugMode) {
      print("RESPONSE STATUS CODE : ${response.statusCode}");
      print("RESPONSE DATA : ${response.data}");
    }

    if (response.statusCode == 200) {
      return response.data;
    } else {
      return response.data;
    }
  }

  static Future<dynamic> claimPrepare(
    String token,
    String url,
    String loginToken,
    String orderId,
    String recipientWallet,
  ) async {
    final formData = FormData.fromMap({
      "token": token,
      "login_token": loginToken,
      "order_id": orderId,
      "recipient_wallet": recipientWallet,
    });
    Dio dio = Dio();
    dio.options.headers['x-username'] = xusername;
    dio.options.headers['x-password'] = xpassword;

    if (kDebugMode) {
      print("ENDPOINT URL : $url");
      print("REQUEST BODY : ${formData.fields}");
    }

    final response = await dio.post(url, data: formData);

    if (kDebugMode) {
      print("RESPONSE STATUS CODE : ${response.statusCode}");
      print("RESPONSE DATA VERIFY OTP : ${response.data}");
    }

    if (response.statusCode == 200) {
      return response.data;
    } else {
      return response.data;
    }
  }

  static Future<dynamic> myDonations(
    String token,
    String url,
    String loginToken, {
    int offset = 0,
    int limit = 20,
  }) async {
    final formData = FormData.fromMap({
      "token": token,
      "login_token": loginToken,
      "offset": offset,
      "limit": limit,
    });
    Dio dio = Dio();
    dio.options.headers['x-username'] = xusername;
    dio.options.headers['x-password'] = xpassword;

    if (kDebugMode) {
      print("ENDPOINT URL : $url");
      print("REQUEST BODY : ${formData.fields}");
    }

    final response = await dio.post(url, data: formData);

    if (kDebugMode) {
      print("RESPONSE STATUS CODE : ${response.statusCode}");
      print("RESPONSE DATA VERIFY OTP : ${response.data}");
    }

    if (response.statusCode == 200) {
      return response.data;
    } else {
      return response.data;
    }
  }

  static Future<dynamic> mintNft(
    String token,
    String url,
    String loginToken, {
    required String orderId,
    required String walletAddress,
  }) async {
    final formData = FormData.fromMap({
      "token": token,
      "login_token": loginToken,
      "order_id": orderId,
      "wallet_address": walletAddress,
    });

    final dio = Dio();
    dio.options.headers['x-username'] = xusername;
    dio.options.headers['x-password'] = xpassword;

    if (kDebugMode) {
      print("ENDPOINT URL : $url");
      print("REQUEST BODY : ${formData.fields}");
    }

    final response = await dio.post(url, data: formData);

    if (kDebugMode) {
      print("RESPONSE STATUS CODE : ${response.statusCode}");
      print("RESPONSE DATA MINT : ${response.data}");
    }

    return response.data;
  }
}
