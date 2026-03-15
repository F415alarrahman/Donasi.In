import 'dart:typed_data';

import 'package:apps/network/network.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' hide MultipartFile;

class CampignRepository {
  static Future<dynamic> createCampaign(
    String token,
    String url,
    String loginToken,
    String categoryId,
    String title,
    String description,
    String targetIdr,
    String startAt,
    String endAt,
    Uint8List coverBytes,
    String coverFileName,
  ) async {
    final formData = FormData.fromMap({
      "token": token,
      "login_token": loginToken,
      "category_id": categoryId,
      "title": title,
      "description": description,
      "target_idr": targetIdr,
      "start_at": startAt,
      "end_at": endAt,
      "cover_image": MultipartFile.fromBytes(
        coverBytes,
        filename: coverFileName,
      ), // ✅ ini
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

  static Future<dynamic> myCampaignLits(
    String token,
    String url,
    String loginToken,
    int page,
    int perPage,
  ) async {
    FormData formData = FormData.fromMap({
      "token": token,
      "login_token": loginToken,
      "page": page,
      "per_page": perPage,
    });
    Dio dio = Dio();
    dio.options.headers['x-username'] = xusername;
    dio.options.headers['x-password'] = xpassword;
    if (kDebugMode) {
      print("ENDPOINT URL : $url");
    }
    final response = await dio.post(url, data: formData);
    if (kDebugMode) {
      print("RESPONSE STATUS CODE : ${response.statusCode}");
    }
    if (response.statusCode == 200) {
      if (kDebugMode) {
        print("RESPONSE DATA LOGIN : ${response.data}");
      }
      return response.data;
    } else {
      return response.data;
    }
  }

  static Future<dynamic> syncCampaign(
    String token,
    String url,
    String loginToken, {
    int? campaignIdDb,
    String? txHash,
  }) async {
    final formData = FormData.fromMap({
      "token": token,
      "login_token": loginToken,
      if (campaignIdDb != null) "campaign_id_db": campaignIdDb.toString(),
      if (txHash != null && txHash.isNotEmpty) "tx_hash": txHash,
    });

    final dio = Dio();
    dio.options.headers['x-username'] = xusername;
    dio.options.headers['x-password'] = xpassword;

    dio.options.connectTimeout = const Duration(seconds: 25);
    dio.options.receiveTimeout = const Duration(seconds: 35);

    final response = await dio.post(url, data: formData);
    return response.data;
  }

  static Future<dynamic> updateCampaignWithCover(
    String token,
    String url,
    String loginToken,
    int campaignIdDb, {
    String? categoryId,
    String? title,
    String? description,
    String? targetIdr,
    String? startAt,
    String? endAt,

    // cover
    Uint8List? coverBytes,
    String? coverFileName,

    // optional: set manual url (kalau mau)
    String? coverImageUrl,
  }) async {
    // ✅ tentuin field key yg dipakai backend: cover_image (recommended)
    const fileFieldKey =
        "cover_image"; // atau "cover_img" kalau kamu mau fallback

    final form = FormData.fromMap({
      "token": token,
      "login_token": loginToken,
      "campaign_id_db": campaignIdDb.toString(),

      if (categoryId != null && categoryId.trim().isNotEmpty)
        "category_id": categoryId.trim(),

      if (title != null && title.trim().isNotEmpty) "title": title.trim(),
      if (description != null && description.trim().isNotEmpty)
        "description": description.trim(),

      if (targetIdr != null && targetIdr.trim().isNotEmpty)
        "target_idr": targetIdr.trim(),

      if (startAt != null && startAt.trim().isNotEmpty)
        "start_at": startAt.trim(),

      if (endAt != null && endAt.trim().isNotEmpty) "end_at": endAt.trim(),

      if (coverImageUrl != null && coverImageUrl.trim().isNotEmpty)
        "cover_image_url": coverImageUrl.trim(),

      // ✅ upload file kalau ada
      if (coverBytes != null &&
          coverBytes.isNotEmpty &&
          coverFileName != null &&
          coverFileName.trim().isNotEmpty)
        fileFieldKey: MultipartFile.fromBytes(
          coverBytes,
          filename: coverFileName,
          // ✅ bantu server & dio ngerti ini file gambar
          contentType: _guessImageContentType(coverFileName),
        ),
    });

    final dio = Dio();
    // ✅ WAJIB sesuai sistem auth kamu
    dio.options.headers['x-username'] = xusername;
    dio.options.headers['x-password'] = xpassword;

    dio.options.connectTimeout = const Duration(seconds: 25);
    dio.options.receiveTimeout = const Duration(seconds: 35);

    if (kDebugMode) {
      print("ENDPOINT URL : $url");
      print("FIELDS: ${form.fields}");
      print(
        "FILES: ${form.files.map((e) => "${e.key}=${e.value.filename}").toList()}",
      );
    }

    try {
      final res = await dio.post(url, data: form);

      if (kDebugMode) {
        print("STATUS: ${res.statusCode}");
        print("DATA: ${res.data}");
      }

      return res.data;
    } on DioException catch (e) {
      if (kDebugMode) {
        print("DIO ERROR: ${e.message}");
        print("DIO ERROR RESPONSE: ${e.response?.data}");
      }
      return e.response?.data ??
          {"value": 0, "message": e.message ?? "Request failed"};
    }
  }

  static MediaType _guessImageContentType(String fileName) {
    final lower = fileName.toLowerCase();
    if (lower.endsWith(".png")) return MediaType("image", "png");
    if (lower.endsWith(".webp")) return MediaType("image", "webp");
    if (lower.endsWith(".jpg") || lower.endsWith(".jpeg")) {
      return MediaType("image", "jpeg");
    }
    // fallback aman
    return MediaType("application", "octet-stream");
  }

  static Future<dynamic> deleteCampaign(
    String token,
    String url,
    String loginToken,
    int campaignIdDb,
    String note,
  ) async {
    final formData = FormData.fromMap({
      "token": token,
      "login_token": loginToken,
      "campaign_id_db": campaignIdDb.toString(),
      "note": note,
    });

    final dio = Dio();
    dio.options.headers['x-username'] = xusername;
    dio.options.headers['x-password'] = xpassword;

    dio.options.connectTimeout = const Duration(seconds: 25);
    dio.options.receiveTimeout = const Duration(seconds: 35);

    final response = await dio.post(url, data: formData);
    return response.data;
  }

  static Future<dynamic> donasiList(
    String token,
    String url,
    String loginToken,
    int page,
    int perPage, {
    String? search,
  }) async {
    final formData = FormData.fromMap({
      "token": token,
      "login_token": loginToken,
      "page": page,
      "per_page": perPage,
      if (search != null && search.trim().isNotEmpty) "search": search.trim(),
    });
    Dio dio = Dio();
    dio.options.headers['x-username'] = xusername;
    dio.options.headers['x-password'] = xpassword;
    if (kDebugMode) {
      print("ENDPOINT URL : $url");
    }
    final response = await dio.post(url, data: formData);
    if (kDebugMode) {
      print("RESPONSE STATUS CODE : ${response.statusCode}");
    }
    if (response.statusCode == 200) {
      if (kDebugMode) {
        print("RESPONSE DATA LOGIN : ${response.data}");
      }
      return response.data;
    } else {
      return response.data;
    }
  }
}
