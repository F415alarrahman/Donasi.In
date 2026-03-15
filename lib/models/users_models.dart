import 'package:flutter/foundation.dart';
import 'package:quiver/core.dart';

import 'index.dart';

@immutable
class UsersModels {

  const UsersModels({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    required this.creatorStatus,
    required this.creatorRequestedAt,
    required this.creatorApprovedAt,
    required this.creatorNote,
    required this.isEmailVerified,
    required this.lastLoginAt,
    required this.createdAt,
    required this.updatedAt,
    required this.loginToken,
    required this.expiredAt,
  });

  final int id;
  final String name;
  final String email;
  final String role;
  final String creatorStatus;
  final String creatorRequestedAt;
  final String creatorApprovedAt;
  final String creatorNote;
  final int isEmailVerified;
  final String lastLoginAt;
  final String createdAt;
  final String updatedAt;
  final String loginToken;
  final String expiredAt;

  factory UsersModels.fromJson(Map<String,dynamic> json) => UsersModels(
    id: json['id'] as int,
    name: json['name'].toString(),
    email: json['email'].toString(),
    role: json['role'].toString(),
    creatorStatus: json['creator_status'].toString(),
    creatorRequestedAt: json['creator_requested_at'].toString(),
    creatorApprovedAt: json['creator_approved_at'].toString(),
    creatorNote: json['creator_note'].toString(),
    isEmailVerified: json['is_email_verified'] as int,
    lastLoginAt: json['last_login_at'].toString(),
    createdAt: json['created_at'].toString(),
    updatedAt: json['updated_at'].toString(),
    loginToken: json['login_token'].toString(),
    expiredAt: json['expired_at'].toString()
  );
  
  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'email': email,
    'role': role,
    'creator_status': creatorStatus,
    'creator_requested_at': creatorRequestedAt,
    'creator_approved_at': creatorApprovedAt,
    'creator_note': creatorNote,
    'is_email_verified': isEmailVerified,
    'last_login_at': lastLoginAt,
    'created_at': createdAt,
    'updated_at': updatedAt,
    'login_token': loginToken,
    'expired_at': expiredAt
  };

  UsersModels clone() => UsersModels(
    id: id,
    name: name,
    email: email,
    role: role,
    creatorStatus: creatorStatus,
    creatorRequestedAt: creatorRequestedAt,
    creatorApprovedAt: creatorApprovedAt,
    creatorNote: creatorNote,
    isEmailVerified: isEmailVerified,
    lastLoginAt: lastLoginAt,
    createdAt: createdAt,
    updatedAt: updatedAt,
    loginToken: loginToken,
    expiredAt: expiredAt
  );


  UsersModels copyWith({
    int? id,
    String? name,
    String? email,
    String? role,
    String? creatorStatus,
    String? creatorRequestedAt,
    String? creatorApprovedAt,
    String? creatorNote,
    int? isEmailVerified,
    String? lastLoginAt,
    String? createdAt,
    String? updatedAt,
    String? loginToken,
    String? expiredAt
  }) => UsersModels(
    id: id ?? this.id,
    name: name ?? this.name,
    email: email ?? this.email,
    role: role ?? this.role,
    creatorStatus: creatorStatus ?? this.creatorStatus,
    creatorRequestedAt: creatorRequestedAt ?? this.creatorRequestedAt,
    creatorApprovedAt: creatorApprovedAt ?? this.creatorApprovedAt,
    creatorNote: creatorNote ?? this.creatorNote,
    isEmailVerified: isEmailVerified ?? this.isEmailVerified,
    lastLoginAt: lastLoginAt ?? this.lastLoginAt,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    loginToken: loginToken ?? this.loginToken,
    expiredAt: expiredAt ?? this.expiredAt,
  );

  @override
  bool operator ==(Object other) => identical(this, other)
    || other is UsersModels && id == other.id && name == other.name && email == other.email && role == other.role && creatorStatus == other.creatorStatus && creatorRequestedAt == other.creatorRequestedAt && creatorApprovedAt == other.creatorApprovedAt && creatorNote == other.creatorNote && isEmailVerified == other.isEmailVerified && lastLoginAt == other.lastLoginAt && createdAt == other.createdAt && updatedAt == other.updatedAt && loginToken == other.loginToken && expiredAt == other.expiredAt;

  @override
  int get hashCode => id.hashCode ^ name.hashCode ^ email.hashCode ^ role.hashCode ^ creatorStatus.hashCode ^ creatorRequestedAt.hashCode ^ creatorApprovedAt.hashCode ^ creatorNote.hashCode ^ isEmailVerified.hashCode ^ lastLoginAt.hashCode ^ createdAt.hashCode ^ updatedAt.hashCode ^ loginToken.hashCode ^ expiredAt.hashCode;
}
