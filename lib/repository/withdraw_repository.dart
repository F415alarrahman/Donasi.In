import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../network/network.dart';

class WithdrawRepository {
  static Future<dynamic> requestWithdraw(
    String token,
    String url,
    String loginToken,
    int campaignId,
    int amountIdr,
    String bankName,
    String bankAccountName,
    String bankAccountNumber,
    String note,
  ) async {
    final formData = FormData.fromMap({
      "token": token,
      "login_token": loginToken,
      "campaign_id": campaignId.toString(),
      "amount_idr": amountIdr.toString(),
      "bank_name": bankName,
      "bank_account_name": bankAccountName,
      "bank_account_number": bankAccountNumber,
      "note": note,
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
      print("RESPONSE DATA REQUEST WITHDRAW : ${response.data}");
    }

    if (response.statusCode == 200) {
      return response.data;
    } else {
      return response.data;
    }
  }

  static Future<dynamic> myWithdraw(
    String token,
    String url,
    String loginToken,
  ) async {
    FormData formData = FormData.fromMap({
      "token": token,
      "login_token": loginToken,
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
      print("RESPONSE DATA REQUEST WITHDRAW : ${response.data}");
    }

    if (response.statusCode == 200) {
      return response.data;
    } else {
      return response.data;
    }
  }

  static Future<dynamic> getWithdrawList(
    String token,
    String url,
    String loginToken,
    String status,
    int page,
    int perPage,
  ) async {
    FormData formData = FormData.fromMap({
      "token": token,
      "login_token": loginToken,
      "status": status,
      "page": page,
      "per_page": perPage,
    });

    Dio dio = Dio();
    dio.options.headers['x-username'] = xusername;
    dio.options.headers['x-password'] = xpassword;

    final response = await dio.post(url, data: formData);

    return response.data;
  }

  static Future<dynamic> decideWithdraw(
    String token,
    String url,
    String loginToken,
    int withdrawId,
    String action, {
    String note = "",
    String payoutRef = "",
    String payoutProofUrl = "",
  }) async {
    final map = <String, dynamic>{
      "token": token,
      "login_token": loginToken,
      "withdraw_id": withdrawId,
      "action": action,
    };

    if (note.isNotEmpty) map["note"] = note;

    // kalau nanti action PAID
    if (action == "PAID") {
      if (payoutRef.isNotEmpty) map["payout_ref"] = payoutRef;
      if (payoutProofUrl.isNotEmpty) map["payout_proof_url"] = payoutProofUrl;
    }

    FormData formData = FormData.fromMap(map);

    Dio dio = Dio();
    dio.options.headers['x-username'] = xusername;
    dio.options.headers['x-password'] = xpassword;

    final response = await dio.post(url, data: formData);
    return response.data;
  }

  static Future<dynamic> uploadWithdrawProof(
    String token,
    String url,
    String loginToken,
    int withdrawId,
    Uint8List bytes,
    String fileName,
  ) async {
    FormData formData = FormData.fromMap({
      "token": token,
      "login_token": loginToken,
      "withdraw_id": withdrawId,
      "proof_file": MultipartFile.fromBytes(bytes, filename: fileName),
    });

    Dio dio = Dio();
    dio.options.headers['x-username'] = xusername;
    dio.options.headers['x-password'] = xpassword;

    if (kDebugMode) {
      print("ENDPOINT URL : $url");
      print("REQUEST BODY : ${formData.fields}");
      print("UPLOAD FILE : $fileName (${bytes.length} bytes)");
    }

    final response = await dio.post(url, data: formData);

    if (kDebugMode) {
      print("RESPONSE STATUS CODE : ${response.statusCode}");
      print("RESPONSE DATA UPLOAD PROOF : ${response.data}");
    }

    return response.data;
  }
}
