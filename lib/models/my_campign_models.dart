import 'package:flutter/foundation.dart';
import 'package:quiver/core.dart';


import 'index.dart';

@immutable
class MyCampignModels {

  const MyCampignModels({
    required this.meta,
    required this.items,
  });

  final Meta meta;
  final List<Item> items;

  factory MyCampignModels.fromJson(Map<String,dynamic> json) => MyCampignModels(
    meta: Meta.fromJson(json['meta'] as Map<String, dynamic>),
    items: (json['items'] as List? ?? []).map((e) => Item.fromJson(e as Map<String, dynamic>)).toList()
  );
  
  Map<String, dynamic> toJson() => {
    'meta': meta.toJson(),
    'items': items.map((e) => e.toJson()).toList()
  };

  MyCampignModels clone() => MyCampignModels(
    meta: meta.clone(),
    items: items.map((e) => e.clone()).toList()
  );


  MyCampignModels copyWith({
    Meta? meta,
    List<Item>? items
  }) => MyCampignModels(
    meta: meta ?? this.meta,
    items: items ?? this.items,
  );

  @override
  bool operator ==(Object other) => identical(this, other)
    || other is MyCampignModels && meta == other.meta && items == other.items;

  @override
  int get hashCode => meta.hashCode ^ items.hashCode;
}

@immutable
class Meta {

  const Meta({
    required this.page,
    required this.perPage,
    required this.total,
    required this.totalPages,
    required this.scope,
  });

  final int page;
  final int perPage;
  final int total;
  final int totalPages;
  final String scope;

  factory Meta.fromJson(Map<String,dynamic> json) => Meta(
    page: json['page'] as int,
    perPage: json['per_page'] as int,
    total: json['total'] as int,
    totalPages: json['total_pages'] as int,
    scope: json['scope'].toString()
  );
  
  Map<String, dynamic> toJson() => {
    'page': page,
    'per_page': perPage,
    'total': total,
    'total_pages': totalPages,
    'scope': scope
  };

  Meta clone() => Meta(
    page: page,
    perPage: perPage,
    total: total,
    totalPages: totalPages,
    scope: scope
  );


  Meta copyWith({
    int? page,
    int? perPage,
    int? total,
    int? totalPages,
    String? scope
  }) => Meta(
    page: page ?? this.page,
    perPage: perPage ?? this.perPage,
    total: total ?? this.total,
    totalPages: totalPages ?? this.totalPages,
    scope: scope ?? this.scope,
  );

  @override
  bool operator ==(Object other) => identical(this, other)
    || other is Meta && page == other.page && perPage == other.perPage && total == other.total && totalPages == other.totalPages && scope == other.scope;

  @override
  int get hashCode => page.hashCode ^ perPage.hashCode ^ total.hashCode ^ totalPages.hashCode ^ scope.hashCode;
}

@immutable
class Item {

  const Item({
    required this.campaignIdDb,
    required this.categoryId,
    required this.creatorUserId,
    required this.title,
    required this.slug,
    required this.description,
    required this.targetIdr,
    required this.collectedIdr,
    required this.startAt,
    required this.endAt,
    required this.status,
    required this.coverImageUrl,
    required this.onchain,
    required this.createdAt,
    required this.updatedAt,
  });

  final int campaignIdDb;
  final int categoryId;
  final int creatorUserId;
  final String title;
  final String slug;
  final String description;
  final int targetIdr;
  final int collectedIdr;
  final String startAt;
  final String endAt;
  final String status;
  final String coverImageUrl;
  final Onchain onchain;
  final String createdAt;
  final String updatedAt;

  factory Item.fromJson(Map<String,dynamic> json) => Item(
    campaignIdDb: json['campaign_id_db'] as int,
    categoryId: json['category_id'] as int,
    creatorUserId: json['creator_user_id'] as int,
    title: json['title'].toString(),
    slug: json['slug'].toString(),
    description: json['description'].toString(),
    targetIdr: json['target_idr'] as int,
    collectedIdr: json['collected_idr'] as int,
    startAt: json['start_at'].toString(),
    endAt: json['end_at'].toString(),
    status: json['status'].toString(),
    coverImageUrl: json['cover_image_url'].toString(),
    onchain: Onchain.fromJson(json['onchain'] as Map<String, dynamic>),
    createdAt: json['created_at'].toString(),
    updatedAt: json['updated_at'].toString()
  );
  
  Map<String, dynamic> toJson() => {
    'campaign_id_db': campaignIdDb,
    'category_id': categoryId,
    'creator_user_id': creatorUserId,
    'title': title,
    'slug': slug,
    'description': description,
    'target_idr': targetIdr,
    'collected_idr': collectedIdr,
    'start_at': startAt,
    'end_at': endAt,
    'status': status,
    'cover_image_url': coverImageUrl,
    'onchain': onchain.toJson(),
    'created_at': createdAt,
    'updated_at': updatedAt
  };

  Item clone() => Item(
    campaignIdDb: campaignIdDb,
    categoryId: categoryId,
    creatorUserId: creatorUserId,
    title: title,
    slug: slug,
    description: description,
    targetIdr: targetIdr,
    collectedIdr: collectedIdr,
    startAt: startAt,
    endAt: endAt,
    status: status,
    coverImageUrl: coverImageUrl,
    onchain: onchain.clone(),
    createdAt: createdAt,
    updatedAt: updatedAt
  );


  Item copyWith({
    int? campaignIdDb,
    int? categoryId,
    int? creatorUserId,
    String? title,
    String? slug,
    String? description,
    int? targetIdr,
    int? collectedIdr,
    String? startAt,
    String? endAt,
    String? status,
    String? coverImageUrl,
    Onchain? onchain,
    String? createdAt,
    String? updatedAt
  }) => Item(
    campaignIdDb: campaignIdDb ?? this.campaignIdDb,
    categoryId: categoryId ?? this.categoryId,
    creatorUserId: creatorUserId ?? this.creatorUserId,
    title: title ?? this.title,
    slug: slug ?? this.slug,
    description: description ?? this.description,
    targetIdr: targetIdr ?? this.targetIdr,
    collectedIdr: collectedIdr ?? this.collectedIdr,
    startAt: startAt ?? this.startAt,
    endAt: endAt ?? this.endAt,
    status: status ?? this.status,
    coverImageUrl: coverImageUrl ?? this.coverImageUrl,
    onchain: onchain ?? this.onchain,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );

  @override
  bool operator ==(Object other) => identical(this, other)
    || other is Item && campaignIdDb == other.campaignIdDb && categoryId == other.categoryId && creatorUserId == other.creatorUserId && title == other.title && slug == other.slug && description == other.description && targetIdr == other.targetIdr && collectedIdr == other.collectedIdr && startAt == other.startAt && endAt == other.endAt && status == other.status && coverImageUrl == other.coverImageUrl && onchain == other.onchain && createdAt == other.createdAt && updatedAt == other.updatedAt;

  @override
  int get hashCode => campaignIdDb.hashCode ^ categoryId.hashCode ^ creatorUserId.hashCode ^ title.hashCode ^ slug.hashCode ^ description.hashCode ^ targetIdr.hashCode ^ collectedIdr.hashCode ^ startAt.hashCode ^ endAt.hashCode ^ status.hashCode ^ coverImageUrl.hashCode ^ onchain.hashCode ^ createdAt.hashCode ^ updatedAt.hashCode;
}

@immutable
class Onchain {

  const Onchain({
    required this.chainName,
    required this.contractAddress,
    required this.campaignIdOnchain,
    required this.txHash,
    required this.onchainError,
    required this.errorMessage,
  });

  final String chainName;
  final String contractAddress;
  final int campaignIdOnchain;
  final String txHash;
  final String onchainError;
  final String errorMessage;

  factory Onchain.fromJson(Map<String,dynamic> json) => Onchain(
    chainName: json['chain_name'].toString(),
    contractAddress: json['contract_address'].toString(),
    campaignIdOnchain: json['campaign_id_onchain'] as int,
    txHash: json['tx_hash'].toString(),
    onchainError: json['onchain_error'].toString(),
    errorMessage: json['error_message'].toString()
  );
  
  Map<String, dynamic> toJson() => {
    'chain_name': chainName,
    'contract_address': contractAddress,
    'campaign_id_onchain': campaignIdOnchain,
    'tx_hash': txHash,
    'onchain_error': onchainError,
    'error_message': errorMessage
  };

  Onchain clone() => Onchain(
    chainName: chainName,
    contractAddress: contractAddress,
    campaignIdOnchain: campaignIdOnchain,
    txHash: txHash,
    onchainError: onchainError,
    errorMessage: errorMessage
  );


  Onchain copyWith({
    String? chainName,
    String? contractAddress,
    int? campaignIdOnchain,
    String? txHash,
    String? onchainError,
    String? errorMessage
  }) => Onchain(
    chainName: chainName ?? this.chainName,
    contractAddress: contractAddress ?? this.contractAddress,
    campaignIdOnchain: campaignIdOnchain ?? this.campaignIdOnchain,
    txHash: txHash ?? this.txHash,
    onchainError: onchainError ?? this.onchainError,
    errorMessage: errorMessage ?? this.errorMessage,
  );

  @override
  bool operator ==(Object other) => identical(this, other)
    || other is Onchain && chainName == other.chainName && contractAddress == other.contractAddress && campaignIdOnchain == other.campaignIdOnchain && txHash == other.txHash && onchainError == other.onchainError && errorMessage == other.errorMessage;

  @override
  int get hashCode => chainName.hashCode ^ contractAddress.hashCode ^ campaignIdOnchain.hashCode ^ txHash.hashCode ^ onchainError.hashCode ^ errorMessage.hashCode;
}
