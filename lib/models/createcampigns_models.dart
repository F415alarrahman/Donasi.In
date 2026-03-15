import 'package:flutter/foundation.dart';
import 'package:quiver/core.dart';




import 'index.dart';

@immutable
class CreatecampignsModels {

  const CreatecampignsModels({
    required this.campaign,
    required this.upload,
    required this.onchain,
    required this.autoSync,
    required this.nextStep,
  });

  final Campaign campaign;
  final Upload upload;
  final Onchain onchain;
  final AutoSync autoSync;
  final String nextStep;

  factory CreatecampignsModels.fromJson(Map<String,dynamic> json) => CreatecampignsModels(
    campaign: Campaign.fromJson(json['campaign'] as Map<String, dynamic>),
    upload: Upload.fromJson(json['upload'] as Map<String, dynamic>),
    onchain: Onchain.fromJson(json['onchain'] as Map<String, dynamic>),
    autoSync: AutoSync.fromJson(json['auto_sync'] as Map<String, dynamic>),
    nextStep: json['next_step'].toString()
  );
  
  Map<String, dynamic> toJson() => {
    'campaign': campaign.toJson(),
    'upload': upload.toJson(),
    'onchain': onchain.toJson(),
    'auto_sync': autoSync.toJson(),
    'next_step': nextStep
  };

  CreatecampignsModels clone() => CreatecampignsModels(
    campaign: campaign.clone(),
    upload: upload.clone(),
    onchain: onchain.clone(),
    autoSync: autoSync.clone(),
    nextStep: nextStep
  );


  CreatecampignsModels copyWith({
    Campaign? campaign,
    Upload? upload,
    Onchain? onchain,
    AutoSync? autoSync,
    String? nextStep
  }) => CreatecampignsModels(
    campaign: campaign ?? this.campaign,
    upload: upload ?? this.upload,
    onchain: onchain ?? this.onchain,
    autoSync: autoSync ?? this.autoSync,
    nextStep: nextStep ?? this.nextStep,
  );

  @override
  bool operator ==(Object other) => identical(this, other)
    || other is CreatecampignsModels && campaign == other.campaign && upload == other.upload && onchain == other.onchain && autoSync == other.autoSync && nextStep == other.nextStep;

  @override
  int get hashCode => campaign.hashCode ^ upload.hashCode ^ onchain.hashCode ^ autoSync.hashCode ^ nextStep.hashCode;
}

@immutable
class Campaign {

  const Campaign({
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
    required this.coverImageUrl,
    required this.chainName,
    required this.contractAddress,
    required this.campaignIdOnchain,
    required this.txHash,
    required this.status,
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
  final String coverImageUrl;
  final String chainName;
  final String contractAddress;
  final dynamic campaignIdOnchain;
  final String txHash;
  final String status;

  factory Campaign.fromJson(Map<String,dynamic> json) => Campaign(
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
    coverImageUrl: json['cover_image_url'].toString(),
    chainName: json['chain_name'].toString(),
    contractAddress: json['contract_address'].toString(),
    campaignIdOnchain: json['campaign_id_onchain'] as dynamic,
    txHash: json['tx_hash'].toString(),
    status: json['status'].toString()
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
    'cover_image_url': coverImageUrl,
    'chain_name': chainName,
    'contract_address': contractAddress,
    'campaign_id_onchain': campaignIdOnchain,
    'tx_hash': txHash,
    'status': status
  };

  Campaign clone() => Campaign(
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
    coverImageUrl: coverImageUrl,
    chainName: chainName,
    contractAddress: contractAddress,
    campaignIdOnchain: campaignIdOnchain,
    txHash: txHash,
    status: status
  );


  Campaign copyWith({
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
    String? coverImageUrl,
    String? chainName,
    String? contractAddress,
    dynamic? campaignIdOnchain,
    String? txHash,
    String? status
  }) => Campaign(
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
    coverImageUrl: coverImageUrl ?? this.coverImageUrl,
    chainName: chainName ?? this.chainName,
    contractAddress: contractAddress ?? this.contractAddress,
    campaignIdOnchain: campaignIdOnchain ?? this.campaignIdOnchain,
    txHash: txHash ?? this.txHash,
    status: status ?? this.status,
  );

  @override
  bool operator ==(Object other) => identical(this, other)
    || other is Campaign && campaignIdDb == other.campaignIdDb && categoryId == other.categoryId && creatorUserId == other.creatorUserId && title == other.title && slug == other.slug && description == other.description && targetIdr == other.targetIdr && collectedIdr == other.collectedIdr && startAt == other.startAt && endAt == other.endAt && coverImageUrl == other.coverImageUrl && chainName == other.chainName && contractAddress == other.contractAddress && campaignIdOnchain == other.campaignIdOnchain && txHash == other.txHash && status == other.status;

  @override
  int get hashCode => campaignIdDb.hashCode ^ categoryId.hashCode ^ creatorUserId.hashCode ^ title.hashCode ^ slug.hashCode ^ description.hashCode ^ targetIdr.hashCode ^ collectedIdr.hashCode ^ startAt.hashCode ^ endAt.hashCode ^ coverImageUrl.hashCode ^ chainName.hashCode ^ contractAddress.hashCode ^ campaignIdOnchain.hashCode ^ txHash.hashCode ^ status.hashCode;
}

@immutable
class Upload {

  const Upload({
    required this.uploaded,
    required this.fileName,
    required this.publicUrl,
  });

  final bool uploaded;
  final dynamic fileName;
  final dynamic publicUrl;

  factory Upload.fromJson(Map<String,dynamic> json) => Upload(
    uploaded: json['uploaded'] as bool,
    fileName: json['file_name'] as dynamic,
    publicUrl: json['public_url'] as dynamic
  );
  
  Map<String, dynamic> toJson() => {
    'uploaded': uploaded,
    'file_name': fileName,
    'public_url': publicUrl
  };

  Upload clone() => Upload(
    uploaded: uploaded,
    fileName: fileName,
    publicUrl: publicUrl
  );


  Upload copyWith({
    bool? uploaded,
    dynamic? fileName,
    dynamic? publicUrl
  }) => Upload(
    uploaded: uploaded ?? this.uploaded,
    fileName: fileName ?? this.fileName,
    publicUrl: publicUrl ?? this.publicUrl,
  );

  @override
  bool operator ==(Object other) => identical(this, other)
    || other is Upload && uploaded == other.uploaded && fileName == other.fileName && publicUrl == other.publicUrl;

  @override
  int get hashCode => uploaded.hashCode ^ fileName.hashCode ^ publicUrl.hashCode;
}

@immutable
class Onchain {

  const Onchain({
    required this.chainId,
    required this.fromAddress,
    required this.gasLimit,
    required this.gasPriceGwei,
  });

  final int chainId;
  final String fromAddress;
  final int gasLimit;
  final int gasPriceGwei;

  factory Onchain.fromJson(Map<String,dynamic> json) => Onchain(
    chainId: json['chain_id'] as int,
    fromAddress: json['from_address'].toString(),
    gasLimit: json['gas_limit'] as int,
    gasPriceGwei: json['gas_price_gwei'] as int
  );
  
  Map<String, dynamic> toJson() => {
    'chain_id': chainId,
    'from_address': fromAddress,
    'gas_limit': gasLimit,
    'gas_price_gwei': gasPriceGwei
  };

  Onchain clone() => Onchain(
    chainId: chainId,
    fromAddress: fromAddress,
    gasLimit: gasLimit,
    gasPriceGwei: gasPriceGwei
  );


  Onchain copyWith({
    int? chainId,
    String? fromAddress,
    int? gasLimit,
    int? gasPriceGwei
  }) => Onchain(
    chainId: chainId ?? this.chainId,
    fromAddress: fromAddress ?? this.fromAddress,
    gasLimit: gasLimit ?? this.gasLimit,
    gasPriceGwei: gasPriceGwei ?? this.gasPriceGwei,
  );

  @override
  bool operator ==(Object other) => identical(this, other)
    || other is Onchain && chainId == other.chainId && fromAddress == other.fromAddress && gasLimit == other.gasLimit && gasPriceGwei == other.gasPriceGwei;

  @override
  int get hashCode => chainId.hashCode ^ fromAddress.hashCode ^ gasLimit.hashCode ^ gasPriceGwei.hashCode;
}

@immutable
class AutoSync {

  const AutoSync({
    required this.attempted,
    required this.mined,
    required this.foundEvent,
    required this.campaignIdOnchain,
    required this.blockNumber,
    required this.note,
  });

  final bool attempted;
  final bool mined;
  final bool foundEvent;
  final dynamic campaignIdOnchain;
  final dynamic blockNumber;
  final dynamic note;

  factory AutoSync.fromJson(Map<String,dynamic> json) => AutoSync(
    attempted: json['attempted'] as bool,
    mined: json['mined'] as bool,
    foundEvent: json['found_event'] as bool,
    campaignIdOnchain: json['campaign_id_onchain'] as dynamic,
    blockNumber: json['block_number'] as dynamic,
    note: json['note'] as dynamic
  );
  
  Map<String, dynamic> toJson() => {
    'attempted': attempted,
    'mined': mined,
    'found_event': foundEvent,
    'campaign_id_onchain': campaignIdOnchain,
    'block_number': blockNumber,
    'note': note
  };

  AutoSync clone() => AutoSync(
    attempted: attempted,
    mined: mined,
    foundEvent: foundEvent,
    campaignIdOnchain: campaignIdOnchain,
    blockNumber: blockNumber,
    note: note
  );


  AutoSync copyWith({
    bool? attempted,
    bool? mined,
    bool? foundEvent,
    dynamic? campaignIdOnchain,
    dynamic? blockNumber,
    dynamic? note
  }) => AutoSync(
    attempted: attempted ?? this.attempted,
    mined: mined ?? this.mined,
    foundEvent: foundEvent ?? this.foundEvent,
    campaignIdOnchain: campaignIdOnchain ?? this.campaignIdOnchain,
    blockNumber: blockNumber ?? this.blockNumber,
    note: note ?? this.note,
  );

  @override
  bool operator ==(Object other) => identical(this, other)
    || other is AutoSync && attempted == other.attempted && mined == other.mined && foundEvent == other.foundEvent && campaignIdOnchain == other.campaignIdOnchain && blockNumber == other.blockNumber && note == other.note;

  @override
  int get hashCode => attempted.hashCode ^ mined.hashCode ^ foundEvent.hashCode ^ campaignIdOnchain.hashCode ^ blockNumber.hashCode ^ note.hashCode;
}
