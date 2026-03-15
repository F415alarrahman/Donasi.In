import 'package:flutter/foundation.dart';
import 'package:quiver/core.dart';


import 'index.dart';

@immutable
class DonasiModels {

  const DonasiModels({
    required this.meta,
    required this.items,
  });

  final Meta meta;
  final List<Item> items;

  factory DonasiModels.fromJson(Map<String,dynamic> json) => DonasiModels(
    meta: Meta.fromJson(json['meta'] as Map<String, dynamic>),
    items: (json['items'] as List? ?? []).map((e) => Item.fromJson(e as Map<String, dynamic>)).toList()
  );
  
  Map<String, dynamic> toJson() => {
    'meta': meta.toJson(),
    'items': items.map((e) => e.toJson()).toList()
  };

  DonasiModels clone() => DonasiModels(
    meta: meta.clone(),
    items: items.map((e) => e.clone()).toList()
  );


  DonasiModels copyWith({
    Meta? meta,
    List<Item>? items
  }) => DonasiModels(
    meta: meta ?? this.meta,
    items: items ?? this.items,
  );

  @override
  bool operator ==(Object other) => identical(this, other)
    || other is DonasiModels && meta == other.meta && items == other.items;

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
    required this.filterStatus,
  });

  final int page;
  final int perPage;
  final int total;
  final int totalPages;
  final dynamic filterStatus;

  factory Meta.fromJson(Map<String,dynamic> json) => Meta(
    page: json['page'] as int,
    perPage: json['per_page'] as int,
    total: json['total'] as int,
    totalPages: json['total_pages'] as int,
    filterStatus: json['filter_status'] as dynamic
  );
  
  Map<String, dynamic> toJson() => {
    'page': page,
    'per_page': perPage,
    'total': total,
    'total_pages': totalPages,
    'filter_status': filterStatus
  };

  Meta clone() => Meta(
    page: page,
    perPage: perPage,
    total: total,
    totalPages: totalPages,
    filterStatus: filterStatus
  );


  Meta copyWith({
    int? page,
    int? perPage,
    int? total,
    int? totalPages,
    dynamic? filterStatus
  }) => Meta(
    page: page ?? this.page,
    perPage: perPage ?? this.perPage,
    total: total ?? this.total,
    totalPages: totalPages ?? this.totalPages,
    filterStatus: filterStatus ?? this.filterStatus,
  );

  @override
  bool operator ==(Object other) => identical(this, other)
    || other is Meta && page == other.page && perPage == other.perPage && total == other.total && totalPages == other.totalPages && filterStatus == other.filterStatus;

  @override
  int get hashCode => page.hashCode ^ perPage.hashCode ^ total.hashCode ^ totalPages.hashCode ^ filterStatus.hashCode;
}

@immutable
class Item {

  const Item({
    required this.id,
    required this.categoryId,
    required this.creatorUserId,
    required this.title,
    required this.slug,
    required this.description,
    required this.coverImageUrl,
    required this.targetIdr,
    required this.collectedIdr,
    required this.progressPercent,
    required this.daysLeft,
    required this.startAt,
    required this.endAt,
    required this.status,
    required this.chainName,
    required this.contractAddress,
    required this.campaignIdOnchain,
    required this.createdAt,
    required this.updatedAt,
  });

  final int id;
  final int categoryId;
  final int creatorUserId;
  final String title;
  final String slug;
  final String description;
  final String coverImageUrl;
  final int targetIdr;
  final int collectedIdr;
  final int progressPercent;
  final int daysLeft;
  final String startAt;
  final String endAt;
  final String status;
  final String chainName;
  final String contractAddress;
  final int campaignIdOnchain;
  final String createdAt;
  final String updatedAt;

  factory Item.fromJson(Map<String,dynamic> json) => Item(
    id: json['id'] as int,
    categoryId: json['category_id'] as int,
    creatorUserId: json['creator_user_id'] as int,
    title: json['title'].toString(),
    slug: json['slug'].toString(),
    description: json['description'].toString(),
    coverImageUrl: json['cover_image_url'].toString(),
    targetIdr: json['target_idr'] as int,
    collectedIdr: json['collected_idr'] as int,
    progressPercent: json['progress_percent'] as int,
    daysLeft: json['days_left'] as int,
    startAt: json['start_at'].toString(),
    endAt: json['end_at'].toString(),
    status: json['status'].toString(),
    chainName: json['chain_name'].toString(),
    contractAddress: json['contract_address'].toString(),
    campaignIdOnchain: json['campaign_id_onchain'] as int,
    createdAt: json['created_at'].toString(),
    updatedAt: json['updated_at'].toString()
  );
  
  Map<String, dynamic> toJson() => {
    'id': id,
    'category_id': categoryId,
    'creator_user_id': creatorUserId,
    'title': title,
    'slug': slug,
    'description': description,
    'cover_image_url': coverImageUrl,
    'target_idr': targetIdr,
    'collected_idr': collectedIdr,
    'progress_percent': progressPercent,
    'days_left': daysLeft,
    'start_at': startAt,
    'end_at': endAt,
    'status': status,
    'chain_name': chainName,
    'contract_address': contractAddress,
    'campaign_id_onchain': campaignIdOnchain,
    'created_at': createdAt,
    'updated_at': updatedAt
  };

  Item clone() => Item(
    id: id,
    categoryId: categoryId,
    creatorUserId: creatorUserId,
    title: title,
    slug: slug,
    description: description,
    coverImageUrl: coverImageUrl,
    targetIdr: targetIdr,
    collectedIdr: collectedIdr,
    progressPercent: progressPercent,
    daysLeft: daysLeft,
    startAt: startAt,
    endAt: endAt,
    status: status,
    chainName: chainName,
    contractAddress: contractAddress,
    campaignIdOnchain: campaignIdOnchain,
    createdAt: createdAt,
    updatedAt: updatedAt
  );


  Item copyWith({
    int? id,
    int? categoryId,
    int? creatorUserId,
    String? title,
    String? slug,
    String? description,
    String? coverImageUrl,
    int? targetIdr,
    int? collectedIdr,
    int? progressPercent,
    int? daysLeft,
    String? startAt,
    String? endAt,
    String? status,
    String? chainName,
    String? contractAddress,
    int? campaignIdOnchain,
    String? createdAt,
    String? updatedAt
  }) => Item(
    id: id ?? this.id,
    categoryId: categoryId ?? this.categoryId,
    creatorUserId: creatorUserId ?? this.creatorUserId,
    title: title ?? this.title,
    slug: slug ?? this.slug,
    description: description ?? this.description,
    coverImageUrl: coverImageUrl ?? this.coverImageUrl,
    targetIdr: targetIdr ?? this.targetIdr,
    collectedIdr: collectedIdr ?? this.collectedIdr,
    progressPercent: progressPercent ?? this.progressPercent,
    daysLeft: daysLeft ?? this.daysLeft,
    startAt: startAt ?? this.startAt,
    endAt: endAt ?? this.endAt,
    status: status ?? this.status,
    chainName: chainName ?? this.chainName,
    contractAddress: contractAddress ?? this.contractAddress,
    campaignIdOnchain: campaignIdOnchain ?? this.campaignIdOnchain,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );

  @override
  bool operator ==(Object other) => identical(this, other)
    || other is Item && id == other.id && categoryId == other.categoryId && creatorUserId == other.creatorUserId && title == other.title && slug == other.slug && description == other.description && coverImageUrl == other.coverImageUrl && targetIdr == other.targetIdr && collectedIdr == other.collectedIdr && progressPercent == other.progressPercent && daysLeft == other.daysLeft && startAt == other.startAt && endAt == other.endAt && status == other.status && chainName == other.chainName && contractAddress == other.contractAddress && campaignIdOnchain == other.campaignIdOnchain && createdAt == other.createdAt && updatedAt == other.updatedAt;

  @override
  int get hashCode => id.hashCode ^ categoryId.hashCode ^ creatorUserId.hashCode ^ title.hashCode ^ slug.hashCode ^ description.hashCode ^ coverImageUrl.hashCode ^ targetIdr.hashCode ^ collectedIdr.hashCode ^ progressPercent.hashCode ^ daysLeft.hashCode ^ startAt.hashCode ^ endAt.hashCode ^ status.hashCode ^ chainName.hashCode ^ contractAddress.hashCode ^ campaignIdOnchain.hashCode ^ createdAt.hashCode ^ updatedAt.hashCode;
}
