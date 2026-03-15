import 'package:flutter/foundation.dart';
import 'package:quiver/core.dart';

import 'index.dart';

@immutable
class StatusModels {

  const StatusModels({
    required this.userId,
    required this.email,
    required this.role,
    required this.creatorStatus,
    required this.creatorRequestedAt,
    required this.creatorApprovedAt,
    required this.creatorNote,
  });

  final int userId;
  final String email;
  final String role;
  final String creatorStatus;
  final String creatorRequestedAt;
  final String creatorApprovedAt;
  final String creatorNote;

  factory StatusModels.fromJson(Map<String,dynamic> json) => StatusModels(
    userId: json['user_id'] as int,
    email: json['email'].toString(),
    role: json['role'].toString(),
    creatorStatus: json['creator_status'].toString(),
    creatorRequestedAt: json['creator_requested_at'].toString(),
    creatorApprovedAt: json['creator_approved_at'].toString(),
    creatorNote: json['creator_note'].toString()
  );
  
  Map<String, dynamic> toJson() => {
    'user_id': userId,
    'email': email,
    'role': role,
    'creator_status': creatorStatus,
    'creator_requested_at': creatorRequestedAt,
    'creator_approved_at': creatorApprovedAt,
    'creator_note': creatorNote
  };

  StatusModels clone() => StatusModels(
    userId: userId,
    email: email,
    role: role,
    creatorStatus: creatorStatus,
    creatorRequestedAt: creatorRequestedAt,
    creatorApprovedAt: creatorApprovedAt,
    creatorNote: creatorNote
  );


  StatusModels copyWith({
    int? userId,
    String? email,
    String? role,
    String? creatorStatus,
    String? creatorRequestedAt,
    String? creatorApprovedAt,
    String? creatorNote
  }) => StatusModels(
    userId: userId ?? this.userId,
    email: email ?? this.email,
    role: role ?? this.role,
    creatorStatus: creatorStatus ?? this.creatorStatus,
    creatorRequestedAt: creatorRequestedAt ?? this.creatorRequestedAt,
    creatorApprovedAt: creatorApprovedAt ?? this.creatorApprovedAt,
    creatorNote: creatorNote ?? this.creatorNote,
  );

  @override
  bool operator ==(Object other) => identical(this, other)
    || other is StatusModels && userId == other.userId && email == other.email && role == other.role && creatorStatus == other.creatorStatus && creatorRequestedAt == other.creatorRequestedAt && creatorApprovedAt == other.creatorApprovedAt && creatorNote == other.creatorNote;

  @override
  int get hashCode => userId.hashCode ^ email.hashCode ^ role.hashCode ^ creatorStatus.hashCode ^ creatorRequestedAt.hashCode ^ creatorApprovedAt.hashCode ^ creatorNote.hashCode;
}
