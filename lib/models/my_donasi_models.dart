import 'package:flutter/foundation.dart';
import 'package:quiver/core.dart';




import 'index.dart';

@immutable
class MyDonasiModels {

  const MyDonasiModels({
    required this.orderId,
    required this.donationId,
    required this.paymentId,
    required this.amountIdr,
    required this.donationStatus,
    required this.campaign,
    required this.onchainReceipt,
    required this.claim,
    required this.nft,
  });

  final String orderId;
  final int donationId;
  final int paymentId;
  final int amountIdr;
  final String donationStatus;
  final Campaign campaign;
  final OnchainReceipt onchainReceipt;
  final Claim claim;
  final Nft nft;

  factory MyDonasiModels.fromJson(Map<String,dynamic> json) => MyDonasiModels(
    orderId: json['order_id'].toString(),
    donationId: json['donation_id'] as int,
    paymentId: json['payment_id'] as int,
    amountIdr: json['amount_idr'] as int,
    donationStatus: json['donation_status'].toString(),
    campaign: Campaign.fromJson(json['campaign'] as Map<String, dynamic>),
    onchainReceipt: OnchainReceipt.fromJson(json['onchain_receipt'] as Map<String, dynamic>),
    claim: Claim.fromJson(json['claim'] as Map<String, dynamic>),
    nft: Nft.fromJson(json['nft'] as Map<String, dynamic>)
  );
  
  Map<String, dynamic> toJson() => {
    'order_id': orderId,
    'donation_id': donationId,
    'payment_id': paymentId,
    'amount_idr': amountIdr,
    'donation_status': donationStatus,
    'campaign': campaign.toJson(),
    'onchain_receipt': onchainReceipt.toJson(),
    'claim': claim.toJson(),
    'nft': nft.toJson()
  };

  MyDonasiModels clone() => MyDonasiModels(
    orderId: orderId,
    donationId: donationId,
    paymentId: paymentId,
    amountIdr: amountIdr,
    donationStatus: donationStatus,
    campaign: campaign.clone(),
    onchainReceipt: onchainReceipt.clone(),
    claim: claim.clone(),
    nft: nft.clone()
  );


  MyDonasiModels copyWith({
    String? orderId,
    int? donationId,
    int? paymentId,
    int? amountIdr,
    String? donationStatus,
    Campaign? campaign,
    OnchainReceipt? onchainReceipt,
    Claim? claim,
    Nft? nft
  }) => MyDonasiModels(
    orderId: orderId ?? this.orderId,
    donationId: donationId ?? this.donationId,
    paymentId: paymentId ?? this.paymentId,
    amountIdr: amountIdr ?? this.amountIdr,
    donationStatus: donationStatus ?? this.donationStatus,
    campaign: campaign ?? this.campaign,
    onchainReceipt: onchainReceipt ?? this.onchainReceipt,
    claim: claim ?? this.claim,
    nft: nft ?? this.nft,
  );

  @override
  bool operator ==(Object other) => identical(this, other)
    || other is MyDonasiModels && orderId == other.orderId && donationId == other.donationId && paymentId == other.paymentId && amountIdr == other.amountIdr && donationStatus == other.donationStatus && campaign == other.campaign && onchainReceipt == other.onchainReceipt && claim == other.claim && nft == other.nft;

  @override
  int get hashCode => orderId.hashCode ^ donationId.hashCode ^ paymentId.hashCode ^ amountIdr.hashCode ^ donationStatus.hashCode ^ campaign.hashCode ^ onchainReceipt.hashCode ^ claim.hashCode ^ nft.hashCode;
}

@immutable
class Campaign {

  const Campaign({
    required this.campaignIdDb,
    required this.campaignIdOnchain,
    required this.title,
    required this.description,
    required this.coverImageUrl,
    required this.targetIdr,
    required this.collectedIdr,
    required this.startAt,
    required this.endAt,
    required this.status,
    required this.chainName,
    required this.contractAddress,
  });

  final int campaignIdDb;
  final int campaignIdOnchain;
  final String title;
  final String description;
  final String coverImageUrl;
  final int targetIdr;
  final int collectedIdr;
  final String startAt;
  final String endAt;
  final String status;
  final String chainName;
  final String contractAddress;

  factory Campaign.fromJson(Map<String,dynamic> json) => Campaign(
    campaignIdDb: json['campaign_id_db'] as int,
    campaignIdOnchain: json['campaign_id_onchain'] as int,
    title: json['title'].toString(),
    description: json['description'].toString(),
    coverImageUrl: json['cover_image_url'].toString(),
    targetIdr: json['target_idr'] as int,
    collectedIdr: json['collected_idr'] as int,
    startAt: json['start_at'].toString(),
    endAt: json['end_at'].toString(),
    status: json['status'].toString(),
    chainName: json['chain_name'].toString(),
    contractAddress: json['contract_address'].toString()
  );
  
  Map<String, dynamic> toJson() => {
    'campaign_id_db': campaignIdDb,
    'campaign_id_onchain': campaignIdOnchain,
    'title': title,
    'description': description,
    'cover_image_url': coverImageUrl,
    'target_idr': targetIdr,
    'collected_idr': collectedIdr,
    'start_at': startAt,
    'end_at': endAt,
    'status': status,
    'chain_name': chainName,
    'contract_address': contractAddress
  };

  Campaign clone() => Campaign(
    campaignIdDb: campaignIdDb,
    campaignIdOnchain: campaignIdOnchain,
    title: title,
    description: description,
    coverImageUrl: coverImageUrl,
    targetIdr: targetIdr,
    collectedIdr: collectedIdr,
    startAt: startAt,
    endAt: endAt,
    status: status,
    chainName: chainName,
    contractAddress: contractAddress
  );


  Campaign copyWith({
    int? campaignIdDb,
    int? campaignIdOnchain,
    String? title,
    String? description,
    String? coverImageUrl,
    int? targetIdr,
    int? collectedIdr,
    String? startAt,
    String? endAt,
    String? status,
    String? chainName,
    String? contractAddress
  }) => Campaign(
    campaignIdDb: campaignIdDb ?? this.campaignIdDb,
    campaignIdOnchain: campaignIdOnchain ?? this.campaignIdOnchain,
    title: title ?? this.title,
    description: description ?? this.description,
    coverImageUrl: coverImageUrl ?? this.coverImageUrl,
    targetIdr: targetIdr ?? this.targetIdr,
    collectedIdr: collectedIdr ?? this.collectedIdr,
    startAt: startAt ?? this.startAt,
    endAt: endAt ?? this.endAt,
    status: status ?? this.status,
    chainName: chainName ?? this.chainName,
    contractAddress: contractAddress ?? this.contractAddress,
  );

  @override
  bool operator ==(Object other) => identical(this, other)
    || other is Campaign && campaignIdDb == other.campaignIdDb && campaignIdOnchain == other.campaignIdOnchain && title == other.title && description == other.description && coverImageUrl == other.coverImageUrl && targetIdr == other.targetIdr && collectedIdr == other.collectedIdr && startAt == other.startAt && endAt == other.endAt && status == other.status && chainName == other.chainName && contractAddress == other.contractAddress;

  @override
  int get hashCode => campaignIdDb.hashCode ^ campaignIdOnchain.hashCode ^ title.hashCode ^ description.hashCode ^ coverImageUrl.hashCode ^ targetIdr.hashCode ^ collectedIdr.hashCode ^ startAt.hashCode ^ endAt.hashCode ^ status.hashCode ^ chainName.hashCode ^ contractAddress.hashCode;
}

@immutable
class OnchainReceipt {

  const OnchainReceipt({
    required this.status,
    required this.errorMessage,
    required this.provider,
    required this.reference,
    required this.referenceHash,
    required this.receiptId,
    required this.recordTxHash,
    required this.blockNumber,
    required this.recordedAt,
  });

  final String status;
  final dynamic errorMessage;
  final dynamic provider;
  final dynamic reference;
  final dynamic referenceHash;
  final String receiptId;
  final dynamic recordTxHash;
  final dynamic blockNumber;
  final dynamic recordedAt;

  factory OnchainReceipt.fromJson(Map<String,dynamic> json) => OnchainReceipt(
    status: json['status'].toString(),
    errorMessage: json['error_message'] as dynamic,
    provider: json['provider'] as dynamic,
    reference: json['reference'] as dynamic,
    referenceHash: json['reference_hash'] as dynamic,
    receiptId: json['receipt_id'].toString(),
    recordTxHash: json['record_tx_hash'] as dynamic,
    blockNumber: json['block_number'] as dynamic,
    recordedAt: json['recorded_at'] as dynamic
  );
  
  Map<String, dynamic> toJson() => {
    'status': status,
    'error_message': errorMessage,
    'provider': provider,
    'reference': reference,
    'reference_hash': referenceHash,
    'receipt_id': receiptId,
    'record_tx_hash': recordTxHash,
    'block_number': blockNumber,
    'recorded_at': recordedAt
  };

  OnchainReceipt clone() => OnchainReceipt(
    status: status,
    errorMessage: errorMessage,
    provider: provider,
    reference: reference,
    referenceHash: referenceHash,
    receiptId: receiptId,
    recordTxHash: recordTxHash,
    blockNumber: blockNumber,
    recordedAt: recordedAt
  );


  OnchainReceipt copyWith({
    String? status,
    dynamic? errorMessage,
    dynamic? provider,
    dynamic? reference,
    dynamic? referenceHash,
    String? receiptId,
    dynamic? recordTxHash,
    dynamic? blockNumber,
    dynamic? recordedAt
  }) => OnchainReceipt(
    status: status ?? this.status,
    errorMessage: errorMessage ?? this.errorMessage,
    provider: provider ?? this.provider,
    reference: reference ?? this.reference,
    referenceHash: referenceHash ?? this.referenceHash,
    receiptId: receiptId ?? this.receiptId,
    recordTxHash: recordTxHash ?? this.recordTxHash,
    blockNumber: blockNumber ?? this.blockNumber,
    recordedAt: recordedAt ?? this.recordedAt,
  );

  @override
  bool operator ==(Object other) => identical(this, other)
    || other is OnchainReceipt && status == other.status && errorMessage == other.errorMessage && provider == other.provider && reference == other.reference && referenceHash == other.referenceHash && receiptId == other.receiptId && recordTxHash == other.recordTxHash && blockNumber == other.blockNumber && recordedAt == other.recordedAt;

  @override
  int get hashCode => status.hashCode ^ errorMessage.hashCode ^ provider.hashCode ^ reference.hashCode ^ referenceHash.hashCode ^ receiptId.hashCode ^ recordTxHash.hashCode ^ blockNumber.hashCode ^ recordedAt.hashCode;
}

@immutable
class Claim {

  const Claim({
    required this.claimStatus,
    required this.claimTxHash,
    required this.claimedWalletAddress,
    required this.claimedAt,
    required this.canClaim,
  });

  final String claimStatus;
  final dynamic claimTxHash;
  final dynamic claimedWalletAddress;
  final dynamic claimedAt;
  final bool canClaim;

  factory Claim.fromJson(Map<String,dynamic> json) => Claim(
    claimStatus: json['claim_status'].toString(),
    claimTxHash: json['claim_tx_hash'] as dynamic,
    claimedWalletAddress: json['claimed_wallet_address'] as dynamic,
    claimedAt: json['claimed_at'] as dynamic,
    canClaim: json['can_claim'] as bool
  );
  
  Map<String, dynamic> toJson() => {
    'claim_status': claimStatus,
    'claim_tx_hash': claimTxHash,
    'claimed_wallet_address': claimedWalletAddress,
    'claimed_at': claimedAt,
    'can_claim': canClaim
  };

  Claim clone() => Claim(
    claimStatus: claimStatus,
    claimTxHash: claimTxHash,
    claimedWalletAddress: claimedWalletAddress,
    claimedAt: claimedAt,
    canClaim: canClaim
  );


  Claim copyWith({
    String? claimStatus,
    dynamic? claimTxHash,
    dynamic? claimedWalletAddress,
    dynamic? claimedAt,
    bool? canClaim
  }) => Claim(
    claimStatus: claimStatus ?? this.claimStatus,
    claimTxHash: claimTxHash ?? this.claimTxHash,
    claimedWalletAddress: claimedWalletAddress ?? this.claimedWalletAddress,
    claimedAt: claimedAt ?? this.claimedAt,
    canClaim: canClaim ?? this.canClaim,
  );

  @override
  bool operator ==(Object other) => identical(this, other)
    || other is Claim && claimStatus == other.claimStatus && claimTxHash == other.claimTxHash && claimedWalletAddress == other.claimedWalletAddress && claimedAt == other.claimedAt && canClaim == other.canClaim;

  @override
  int get hashCode => claimStatus.hashCode ^ claimTxHash.hashCode ^ claimedWalletAddress.hashCode ^ claimedAt.hashCode ^ canClaim.hashCode;
}

@immutable
class Nft {

  const Nft({
    required this.nftStatus,
    required this.canMint,
    required this.tokenId,
    required this.walletAddress,
    required this.mintTxHash,
    required this.mintedAt,
  });

  final String nftStatus;
  final bool canMint;
  final dynamic tokenId;
  final dynamic walletAddress;
  final dynamic mintTxHash;
  final dynamic mintedAt;

  factory Nft.fromJson(Map<String,dynamic> json) => Nft(
    nftStatus: json['nft_status'].toString(),
    canMint: json['can_mint'] as bool,
    tokenId: json['token_id'] as dynamic,
    walletAddress: json['wallet_address'] as dynamic,
    mintTxHash: json['mint_tx_hash'] as dynamic,
    mintedAt: json['minted_at'] as dynamic
  );
  
  Map<String, dynamic> toJson() => {
    'nft_status': nftStatus,
    'can_mint': canMint,
    'token_id': tokenId,
    'wallet_address': walletAddress,
    'mint_tx_hash': mintTxHash,
    'minted_at': mintedAt
  };

  Nft clone() => Nft(
    nftStatus: nftStatus,
    canMint: canMint,
    tokenId: tokenId,
    walletAddress: walletAddress,
    mintTxHash: mintTxHash,
    mintedAt: mintedAt
  );


  Nft copyWith({
    String? nftStatus,
    bool? canMint,
    dynamic? tokenId,
    dynamic? walletAddress,
    dynamic? mintTxHash,
    dynamic? mintedAt
  }) => Nft(
    nftStatus: nftStatus ?? this.nftStatus,
    canMint: canMint ?? this.canMint,
    tokenId: tokenId ?? this.tokenId,
    walletAddress: walletAddress ?? this.walletAddress,
    mintTxHash: mintTxHash ?? this.mintTxHash,
    mintedAt: mintedAt ?? this.mintedAt,
  );

  @override
  bool operator ==(Object other) => identical(this, other)
    || other is Nft && nftStatus == other.nftStatus && canMint == other.canMint && tokenId == other.tokenId && walletAddress == other.walletAddress && mintTxHash == other.mintTxHash && mintedAt == other.mintedAt;

  @override
  int get hashCode => nftStatus.hashCode ^ canMint.hashCode ^ tokenId.hashCode ^ walletAddress.hashCode ^ mintTxHash.hashCode ^ mintedAt.hashCode;
}
