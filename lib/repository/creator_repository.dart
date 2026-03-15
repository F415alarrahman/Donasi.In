import 'package:apps/network/network.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class CreatorRepository {
  static Future<dynamic> requestCreator(
    String token,
    String url,
    String loginToken,
    String note,
  ) async {
    FormData formData = FormData.fromMap({
      "token": token,
      "login_token": loginToken,
      "note": note,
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
      print("RESPONSE DATA : ${response.data}");
      return response.data;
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

  static Future<dynamic> updateCreator(
    String token,
    String url,
    String loginToken,
    String action,
    int targetUserId,
    String note,
  ) async {
    FormData formData = FormData.fromMap({
      "token": token,
      "login_token": loginToken,
      "action": action,
      "target_user_id": targetUserId,
      "note": note,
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
      print("RESPONSE DATA : ${response.data}");
      return response.data;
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

  static Future<dynamic> statusCreator(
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
    }
    final response = await dio.post(url, data: formData);
    if (kDebugMode) {
      print("RESPONSE STATUS CODE : ${response.statusCode}");
      print("RESPONSE DATA : ${response.data}");
      return response.data;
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
