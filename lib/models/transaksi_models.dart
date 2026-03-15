import 'package:flutter/foundation.dart';
import 'package:quiver/core.dart';

import 'index.dart';

@immutable
class TransaksiModels {

  const TransaksiModels({
    required this.donationId,
    required this.orderId,
    required this.snapToken,
    required this.redirectUrl,
    required this.amountIdr,
    required this.campaignId,
  });

  final int donationId;
  final String orderId;
  final String snapToken;
  final String redirectUrl;
  final int amountIdr;
  final int campaignId;

  factory TransaksiModels.fromJson(Map<String,dynamic> json) => TransaksiModels(
    donationId: json['donation_id'] as int,
    orderId: json['order_id'].toString(),
    snapToken: json['snap_token'].toString(),
    redirectUrl: json['redirect_url'].toString(),
    amountIdr: json['amount_idr'] as int,
    campaignId: json['campaign_id'] as int
  );
  
  Map<String, dynamic> toJson() => {
    'donation_id': donationId,
    'order_id': orderId,
    'snap_token': snapToken,
    'redirect_url': redirectUrl,
    'amount_idr': amountIdr,
    'campaign_id': campaignId
  };

  TransaksiModels clone() => TransaksiModels(
    donationId: donationId,
    orderId: orderId,
    snapToken: snapToken,
    redirectUrl: redirectUrl,
    amountIdr: amountIdr,
    campaignId: campaignId
  );


  TransaksiModels copyWith({
    int? donationId,
    String? orderId,
    String? snapToken,
    String? redirectUrl,
    int? amountIdr,
    int? campaignId
  }) => TransaksiModels(
    donationId: donationId ?? this.donationId,
    orderId: orderId ?? this.orderId,
    snapToken: snapToken ?? this.snapToken,
    redirectUrl: redirectUrl ?? this.redirectUrl,
    amountIdr: amountIdr ?? this.amountIdr,
    campaignId: campaignId ?? this.campaignId,
  );

  @override
  bool operator ==(Object other) => identical(this, other)
    || other is TransaksiModels && donationId == other.donationId && orderId == other.orderId && snapToken == other.snapToken && redirectUrl == other.redirectUrl && amountIdr == other.amountIdr && campaignId == other.campaignId;

  @override
  int get hashCode => donationId.hashCode ^ orderId.hashCode ^ snapToken.hashCode ^ redirectUrl.hashCode ^ amountIdr.hashCode ^ campaignId.hashCode;
}
