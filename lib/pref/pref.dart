import 'dart:convert';

import 'package:apps/models/users_models.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Pref {
  // ====== USER KEYS ======
  static String idUser = "id_user";
  static String name = "name";
  static String email = "email";
  static String role = "role";

  static String creatorStatus = "creator_status";
  static String creatorRequestedAt = "creator_requested_at";
  static String creatorApprovedAt = "creator_approved_at";
  static String creatorNote = "creator_note";

  static String isEmailVerified = "is_email_verified";
  static String lastLoginAt = "last_login_at";
  static String createdAt = "created_at";
  static String updatedAt = "updated_at";

  // ====== SESSION KEYS ======
  static String loginToken = "login_token";
  static String expiredAt = "expired_at";

  static String isLoggedIn = "is_logged_in";

  // ====== ROLE MODE ======
  static const _keyRoleMode = "role_mode";

  // ====== REGISTER TEMP ======
  static String registerEmail = "register_email";
  static String registerUserId = "register_user_id";

  // ====== SIMPAN USER ======
  Future<void> simpanUser(UsersModels user) async {
    final pref = await SharedPreferences.getInstance();

    await pref.setInt(Pref.idUser, user.id);
    await pref.setString(Pref.name, user.name);
    await pref.setString(Pref.email, user.email);
    await pref.setString(Pref.role, user.role);

    await pref.setString(Pref.creatorStatus, user.creatorStatus);
    await pref.setString(Pref.creatorRequestedAt, user.creatorRequestedAt);
    await pref.setString(Pref.creatorApprovedAt, user.creatorApprovedAt);
    await pref.setString(Pref.creatorNote, user.creatorNote);

    await pref.setInt(Pref.isEmailVerified, user.isEmailVerified);
    await pref.setString(Pref.lastLoginAt, user.lastLoginAt);
    await pref.setString(Pref.createdAt, user.createdAt);
    await pref.setString(Pref.updatedAt, user.updatedAt);

    // token session
    await pref.setString(Pref.loginToken, user.loginToken);
    await pref.setString(Pref.expiredAt, user.expiredAt);

    await pref.setBool(Pref.isLoggedIn, true);
  }

  // ====== GET USER ======
  Future<UsersModels?> getUser() async {
    final pref = await SharedPreferences.getInstance();

    final id = pref.getInt(Pref.idUser) ?? 0;
    if (id == 0) return null;

    return UsersModels(
      id: id,
      name: pref.getString(Pref.name) ?? "",
      email: pref.getString(Pref.email) ?? "",
      role: pref.getString(Pref.role) ?? "",

      creatorStatus: pref.getString(Pref.creatorStatus) ?? "",
      creatorRequestedAt: pref.getString(Pref.creatorRequestedAt) ?? "",
      creatorApprovedAt: pref.getString(Pref.creatorApprovedAt) ?? "",
      creatorNote: pref.getString(Pref.creatorNote) ?? "",

      isEmailVerified: pref.getInt(Pref.isEmailVerified) ?? 0,
      lastLoginAt: pref.getString(Pref.lastLoginAt) ?? "",
      createdAt: pref.getString(Pref.createdAt) ?? "",
      updatedAt: pref.getString(Pref.updatedAt) ?? "",

      loginToken: pref.getString(Pref.loginToken) ?? "",
      expiredAt: pref.getString(Pref.expiredAt) ?? "",
    );
  }

  // ====== TOKEN GETTERS ======
  Future<String> getLoginToken() async {
    final pref = await SharedPreferences.getInstance();
    return pref.getString(Pref.loginToken) ?? "";
  }

  Future<String> getExpiredAt() async {
    final pref = await SharedPreferences.getInstance();
    return pref.getString(Pref.expiredAt) ?? "";
  }

  Future<void> setLoginToken(String token) async {
    final pref = await SharedPreferences.getInstance();
    await pref.setString(Pref.loginToken, token);
  }

  // ====== ROLE & LOGIN STATUS ======
  Future<String> getRole() async {
    final pref = await SharedPreferences.getInstance();
    return pref.getString(Pref.role) ?? "";
  }

  Future<bool> getIsLoggedIn() async {
    final pref = await SharedPreferences.getInstance();
    return pref.getBool(Pref.isLoggedIn) ?? false;
  }

  // ====== LOGOUT (WAJIB DI-AWAIT) ======
  Future<void> logout() async {
    final pref = await SharedPreferences.getInstance();

    await pref.remove(Pref.idUser);
    await pref.remove(Pref.name);
    await pref.remove(Pref.email);
    await pref.remove(Pref.role);

    await pref.remove(Pref.creatorStatus);
    await pref.remove(Pref.creatorRequestedAt);
    await pref.remove(Pref.creatorApprovedAt);
    await pref.remove(Pref.creatorNote);

    await pref.remove(Pref.isEmailVerified);
    await pref.remove(Pref.lastLoginAt);
    await pref.remove(Pref.createdAt);
    await pref.remove(Pref.updatedAt);

    await pref.remove(Pref.loginToken);
    await pref.remove(Pref.expiredAt);

    await pref.setBool(Pref.isLoggedIn, false);

    // optional biar bersih total
    await pref.remove(_keyRoleMode);
    await pref.remove(Pref.registerEmail);
    await pref.remove(Pref.registerUserId);
  }

  // ====== ROLE MODE ======
  Future<void> setRoleMode(String role) async {
    final sp = await SharedPreferences.getInstance();
    await sp.setString(_keyRoleMode, role);
  }

  Future<String?> getRoleMode() async {
    final sp = await SharedPreferences.getInstance();
    return sp.getString(_keyRoleMode);
  }

  // ====== REGISTER TEMP ======
  Future<void> setRegisterEmail(String v) async {
    final sp = await SharedPreferences.getInstance();
    await sp.setString(Pref.registerEmail, v);
  }

  Future<String> getRegisterEmail() async {
    final sp = await SharedPreferences.getInstance();
    return sp.getString(Pref.registerEmail) ?? "";
  }

  Future<void> setRegisterUserId(int v) async {
    final sp = await SharedPreferences.getInstance();
    await sp.setInt(Pref.registerUserId, v);
  }

  Future<int> getRegisterUserId() async {
    final sp = await SharedPreferences.getInstance();
    return sp.getInt(Pref.registerUserId) ?? 0;
  }

  static const _kLastOrderId = 'last_order_id';

  Future<void> setLastOrderId(String orderId) async {
    final sp = await SharedPreferences.getInstance();
    await sp.setString(_kLastOrderId, orderId);
  }

  Future<String?> getLastOrderId() async {
    final sp = await SharedPreferences.getInstance();
    final v = sp.getString(_kLastOrderId);
    if (v == null || v.trim().isEmpty) return null;
    return v.trim();
  }

  Future<void> clearLastOrderId() async {
    final sp = await SharedPreferences.getInstance();
    await sp.remove(_kLastOrderId);
  }

  static const _kPendingOrders = 'pending_orders';

  Future<List<String>> getPendingOrders() async {
    final sp = await SharedPreferences.getInstance();
    final raw = sp.getString(_kPendingOrders);
    if (raw == null || raw.isEmpty) return [];
    final list = (jsonDecode(raw) as List).map((e) => e.toString()).toList();
    return list;
  }

  Future<void> addPendingOrder(String orderId) async {
    final sp = await SharedPreferences.getInstance();
    final list = await getPendingOrders();
    if (!list.contains(orderId)) list.add(orderId);
    await sp.setString(_kPendingOrders, jsonEncode(list));
  }

  Future<void> removePendingOrder(String orderId) async {
    final sp = await SharedPreferences.getInstance();
    final list = await getPendingOrders();
    list.remove(orderId);
    await sp.setString(_kPendingOrders, jsonEncode(list));
  }
}
