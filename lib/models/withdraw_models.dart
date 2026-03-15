import 'package:flutter/foundation.dart';
import 'package:quiver/core.dart';




import 'index.dart';

@immutable
class WithdrawModels {

  const WithdrawModels({
    required this.meta,
    required this.items,
  });

  final Meta meta;
  final List<Item> items;

  factory WithdrawModels.fromJson(Map<String,dynamic> json) => WithdrawModels(
    meta: Meta.fromJson(json['meta'] as Map<String, dynamic>),
    items: (json['items'] as List? ?? []).map((e) => Item.fromJson(e as Map<String, dynamic>)).toList()
  );
  
  Map<String, dynamic> toJson() => {
    'meta': meta.toJson(),
    'items': items.map((e) => e.toJson()).toList()
  };

  WithdrawModels clone() => WithdrawModels(
    meta: meta.clone(),
    items: items.map((e) => e.clone()).toList()
  );


  WithdrawModels copyWith({
    Meta? meta,
    List<Item>? items
  }) => WithdrawModels(
    meta: meta ?? this.meta,
    items: items ?? this.items,
  );

  @override
  bool operator ==(Object other) => identical(this, other)
    || other is WithdrawModels && meta == other.meta && items == other.items;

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
    required this.statusFilter,
  });

  final int page;
  final int perPage;
  final int total;
  final int totalPages;
  final String statusFilter;

  factory Meta.fromJson(Map<String,dynamic> json) => Meta(
    page: json['page'] as int,
    perPage: json['per_page'] as int,
    total: json['total'] as int,
    totalPages: json['total_pages'] as int,
    statusFilter: json['status_filter'].toString()
  );
  
  Map<String, dynamic> toJson() => {
    'page': page,
    'per_page': perPage,
    'total': total,
    'total_pages': totalPages,
    'status_filter': statusFilter
  };

  Meta clone() => Meta(
    page: page,
    perPage: perPage,
    total: total,
    totalPages: totalPages,
    statusFilter: statusFilter
  );


  Meta copyWith({
    int? page,
    int? perPage,
    int? total,
    int? totalPages,
    String? statusFilter
  }) => Meta(
    page: page ?? this.page,
    perPage: perPage ?? this.perPage,
    total: total ?? this.total,
    totalPages: totalPages ?? this.totalPages,
    statusFilter: statusFilter ?? this.statusFilter,
  );

  @override
  bool operator ==(Object other) => identical(this, other)
    || other is Meta && page == other.page && perPage == other.perPage && total == other.total && totalPages == other.totalPages && statusFilter == other.statusFilter;

  @override
  int get hashCode => page.hashCode ^ perPage.hashCode ^ total.hashCode ^ totalPages.hashCode ^ statusFilter.hashCode;
}

@immutable
class Item {

  const Item({
    required this.withdrawId,
    required this.creator,
    required this.campaign,
    required this.amountIdr,
    required this.feeIdr,
    required this.netAmountIdr,
    required this.bank,
    required this.note,
    required this.status,
    required this.approvedBy,
    required this.approvedAt,
    required this.approveNote,
    required this.paidBy,
    required this.paidAt,
    required this.payoutRef,
    required this.payoutProofUrl,
    required this.createdAt,
    required this.updatedAt,
  });

  final int withdrawId;
  final Creator creator;
  final Campaign campaign;
  final int amountIdr;
  final int feeIdr;
  final int netAmountIdr;
  final Bank bank;
  final dynamic note;
  final String status;
  final int approvedBy;
  final String approvedAt;
  final dynamic approveNote;
  final int paidBy;
  final String paidAt;
  final String payoutRef;
  final String payoutProofUrl;
  final String createdAt;
  final String updatedAt;

  factory Item.fromJson(Map<String,dynamic> json) => Item(
    withdrawId: json['withdraw_id'] as int,
    creator: Creator.fromJson(json['creator'] as Map<String, dynamic>),
    campaign: Campaign.fromJson(json['campaign'] as Map<String, dynamic>),
    amountIdr: json['amount_idr'] as int,
    feeIdr: json['fee_idr'] as int,
    netAmountIdr: json['net_amount_idr'] as int,
    bank: Bank.fromJson(json['bank'] as Map<String, dynamic>),
    note: json['note'] as dynamic,
    status: json['status'].toString(),
    approvedBy: json['approved_by'] as int,
    approvedAt: json['approved_at'].toString(),
    approveNote: json['approve_note'] as dynamic,
    paidBy: json['paid_by'] as int,
    paidAt: json['paid_at'].toString(),
    payoutRef: json['payout_ref'].toString(),
    payoutProofUrl: json['payout_proof_url'].toString(),
    createdAt: json['created_at'].toString(),
    updatedAt: json['updated_at'].toString()
  );
  
  Map<String, dynamic> toJson() => {
    'withdraw_id': withdrawId,
    'creator': creator.toJson(),
    'campaign': campaign.toJson(),
    'amount_idr': amountIdr,
    'fee_idr': feeIdr,
    'net_amount_idr': netAmountIdr,
    'bank': bank.toJson(),
    'note': note,
    'status': status,
    'approved_by': approvedBy,
    'approved_at': approvedAt,
    'approve_note': approveNote,
    'paid_by': paidBy,
    'paid_at': paidAt,
    'payout_ref': payoutRef,
    'payout_proof_url': payoutProofUrl,
    'created_at': createdAt,
    'updated_at': updatedAt
  };

  Item clone() => Item(
    withdrawId: withdrawId,
    creator: creator.clone(),
    campaign: campaign.clone(),
    amountIdr: amountIdr,
    feeIdr: feeIdr,
    netAmountIdr: netAmountIdr,
    bank: bank.clone(),
    note: note,
    status: status,
    approvedBy: approvedBy,
    approvedAt: approvedAt,
    approveNote: approveNote,
    paidBy: paidBy,
    paidAt: paidAt,
    payoutRef: payoutRef,
    payoutProofUrl: payoutProofUrl,
    createdAt: createdAt,
    updatedAt: updatedAt
  );


  Item copyWith({
    int? withdrawId,
    Creator? creator,
    Campaign? campaign,
    int? amountIdr,
    int? feeIdr,
    int? netAmountIdr,
    Bank? bank,
    dynamic? note,
    String? status,
    int? approvedBy,
    String? approvedAt,
    dynamic? approveNote,
    int? paidBy,
    String? paidAt,
    String? payoutRef,
    String? payoutProofUrl,
    String? createdAt,
    String? updatedAt
  }) => Item(
    withdrawId: withdrawId ?? this.withdrawId,
    creator: creator ?? this.creator,
    campaign: campaign ?? this.campaign,
    amountIdr: amountIdr ?? this.amountIdr,
    feeIdr: feeIdr ?? this.feeIdr,
    netAmountIdr: netAmountIdr ?? this.netAmountIdr,
    bank: bank ?? this.bank,
    note: note ?? this.note,
    status: status ?? this.status,
    approvedBy: approvedBy ?? this.approvedBy,
    approvedAt: approvedAt ?? this.approvedAt,
    approveNote: approveNote ?? this.approveNote,
    paidBy: paidBy ?? this.paidBy,
    paidAt: paidAt ?? this.paidAt,
    payoutRef: payoutRef ?? this.payoutRef,
    payoutProofUrl: payoutProofUrl ?? this.payoutProofUrl,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );

  @override
  bool operator ==(Object other) => identical(this, other)
    || other is Item && withdrawId == other.withdrawId && creator == other.creator && campaign == other.campaign && amountIdr == other.amountIdr && feeIdr == other.feeIdr && netAmountIdr == other.netAmountIdr && bank == other.bank && note == other.note && status == other.status && approvedBy == other.approvedBy && approvedAt == other.approvedAt && approveNote == other.approveNote && paidBy == other.paidBy && paidAt == other.paidAt && payoutRef == other.payoutRef && payoutProofUrl == other.payoutProofUrl && createdAt == other.createdAt && updatedAt == other.updatedAt;

  @override
  int get hashCode => withdrawId.hashCode ^ creator.hashCode ^ campaign.hashCode ^ amountIdr.hashCode ^ feeIdr.hashCode ^ netAmountIdr.hashCode ^ bank.hashCode ^ note.hashCode ^ status.hashCode ^ approvedBy.hashCode ^ approvedAt.hashCode ^ approveNote.hashCode ^ paidBy.hashCode ^ paidAt.hashCode ^ payoutRef.hashCode ^ payoutProofUrl.hashCode ^ createdAt.hashCode ^ updatedAt.hashCode;
}

@immutable
class Creator {

  const Creator({
    required this.userId,
    required this.name,
    required this.email,
  });

  final int userId;
  final String name;
  final String email;

  factory Creator.fromJson(Map<String,dynamic> json) => Creator(
    userId: json['user_id'] as int,
    name: json['name'].toString(),
    email: json['email'].toString()
  );
  
  Map<String, dynamic> toJson() => {
    'user_id': userId,
    'name': name,
    'email': email
  };

  Creator clone() => Creator(
    userId: userId,
    name: name,
    email: email
  );


  Creator copyWith({
    int? userId,
    String? name,
    String? email
  }) => Creator(
    userId: userId ?? this.userId,
    name: name ?? this.name,
    email: email ?? this.email,
  );

  @override
  bool operator ==(Object other) => identical(this, other)
    || other is Creator && userId == other.userId && name == other.name && email == other.email;

  @override
  int get hashCode => userId.hashCode ^ name.hashCode ^ email.hashCode;
}

@immutable
class Campaign {

  const Campaign({
    required this.campaignIdDb,
    required this.title,
  });

  final int campaignIdDb;
  final String title;

  factory Campaign.fromJson(Map<String,dynamic> json) => Campaign(
    campaignIdDb: json['campaign_id_db'] as int,
    title: json['title'].toString()
  );
  
  Map<String, dynamic> toJson() => {
    'campaign_id_db': campaignIdDb,
    'title': title
  };

  Campaign clone() => Campaign(
    campaignIdDb: campaignIdDb,
    title: title
  );


  Campaign copyWith({
    int? campaignIdDb,
    String? title
  }) => Campaign(
    campaignIdDb: campaignIdDb ?? this.campaignIdDb,
    title: title ?? this.title,
  );

  @override
  bool operator ==(Object other) => identical(this, other)
    || other is Campaign && campaignIdDb == other.campaignIdDb && title == other.title;

  @override
  int get hashCode => campaignIdDb.hashCode ^ title.hashCode;
}

@immutable
class Bank {

  const Bank({
    required this.bankName,
    required this.bankAccountName,
    required this.bankAccountNumber,
  });

  final String bankName;
  final String bankAccountName;
  final String bankAccountNumber;

  factory Bank.fromJson(Map<String,dynamic> json) => Bank(
    bankName: json['bank_name'].toString(),
    bankAccountName: json['bank_account_name'].toString(),
    bankAccountNumber: json['bank_account_number'].toString()
  );
  
  Map<String, dynamic> toJson() => {
    'bank_name': bankName,
    'bank_account_name': bankAccountName,
    'bank_account_number': bankAccountNumber
  };

  Bank clone() => Bank(
    bankName: bankName,
    bankAccountName: bankAccountName,
    bankAccountNumber: bankAccountNumber
  );


  Bank copyWith({
    String? bankName,
    String? bankAccountName,
    String? bankAccountNumber
  }) => Bank(
    bankName: bankName ?? this.bankName,
    bankAccountName: bankAccountName ?? this.bankAccountName,
    bankAccountNumber: bankAccountNumber ?? this.bankAccountNumber,
  );

  @override
  bool operator ==(Object other) => identical(this, other)
    || other is Bank && bankName == other.bankName && bankAccountName == other.bankAccountName && bankAccountNumber == other.bankAccountNumber;

  @override
  int get hashCode => bankName.hashCode ^ bankAccountName.hashCode ^ bankAccountNumber.hashCode;
}
