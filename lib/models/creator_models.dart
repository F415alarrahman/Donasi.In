import 'package:flutter/foundation.dart';
import 'package:quiver/core.dart';

import 'index.dart';

@immutable
class CreatorModels {

  const CreatorModels({
    required this.userId,
    required this.name,
    required this.email,
    required this.role,
    required this.creatorStatus,
    required this.creatorRequestedAt,
    required this.creatorApprovedAt,
    required this.lastLoginAt,
    required this.createdAt,
    required this.updatedAt,
    required this.creatorNote,
    required this.isEmailVerified,
  });

  final int userId;
  final String name;
  final String email;
  final String role;
  final String creatorStatus;
  final String creatorRequestedAt;
  final String creatorApprovedAt;
  final String lastLoginAt;
  final String createdAt;
  final String updatedAt;
  final String creatorNote;
  final int isEmailVerified;

  factory CreatorModels.fromJson(Map<String,dynamic> json) => CreatorModels(
    userId: json['user_id'] as int,
    name: json['name'].toString(),
    email: json['email'].toString(),
    role: json['role'].toString(),
    creatorStatus: json['creator_status'].toString(),
    creatorRequestedAt: json['creator_requested_at'].toString(),
    creatorApprovedAt: json['creator_approved_at'].toString(),
    lastLoginAt: json['last_login_at'].toString(),
    createdAt: json['created_at'].toString(),
    updatedAt: json['updated_at'].toString(),
    creatorNote: json['creator_note'].toString(),
    isEmailVerified: json['is_email_verified'] as int
  );
  
  Map<String, dynamic> toJson() => {
    'user_id': userId,
    'name': name,
    'email': email,
    'role': role,
    'creator_status': creatorStatus,
    'creator_requested_at': creatorRequestedAt,
    'creator_approved_at': creatorApprovedAt,
    'last_login_at': lastLoginAt,
    'created_at': createdAt,
    'updated_at': updatedAt,
    'creator_note': creatorNote,
    'is_email_verified': isEmailVerified
  };

  CreatorModels clone() => CreatorModels(
    userId: userId,
    name: name,
    email: email,
    role: role,
    creatorStatus: creatorStatus,
    creatorRequestedAt: creatorRequestedAt,
    creatorApprovedAt: creatorApprovedAt,
    lastLoginAt: lastLoginAt,
    createdAt: createdAt,
    updatedAt: updatedAt,
    creatorNote: creatorNote,
    isEmailVerified: isEmailVerified
  );


  CreatorModels copyWith({
    int? userId,
    String? name,
    String? email,
    String? role,
    String? creatorStatus,
    String? creatorRequestedAt,
    String? creatorApprovedAt,
    String? lastLoginAt,
    String? createdAt,
    String? updatedAt,
    String? creatorNote,
    int? isEmailVerified
  }) => CreatorModels(
    userId: userId ?? this.userId,
    name: name ?? this.name,
    email: email ?? this.email,
    role: role ?? this.role,
    creatorStatus: creatorStatus ?? this.creatorStatus,
    creatorRequestedAt: creatorRequestedAt ?? this.creatorRequestedAt,
    creatorApprovedAt: creatorApprovedAt ?? this.creatorApprovedAt,
    lastLoginAt: lastLoginAt ?? this.lastLoginAt,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    creatorNote: creatorNote ?? this.creatorNote,
    isEmailVerified: isEmailVerified ?? this.isEmailVerified,
  );

  @override
  bool operator ==(Object other) => identical(this, other)
    || other is CreatorModels && userId == other.userId && name == other.name && email == other.email && role == other.role && creatorStatus == other.creatorStatus && creatorRequestedAt == other.creatorRequestedAt && creatorApprovedAt == other.creatorApprovedAt && lastLoginAt == other.lastLoginAt && createdAt == other.createdAt && updatedAt == other.updatedAt && creatorNote == other.creatorNote && isEmailVerified == other.isEmailVerified;

  @override
  int get hashCode => userId.hashCode ^ name.hashCode ^ email.hashCode ^ role.hashCode ^ creatorStatus.hashCode ^ creatorRequestedAt.hashCode ^ creatorApprovedAt.hashCode ^ lastLoginAt.hashCode ^ createdAt.hashCode ^ updatedAt.hashCode ^ creatorNote.hashCode ^ isEmailVerified.hashCode;
}
