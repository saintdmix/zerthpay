class VirtualAccountModel {
  Message? message;
  Data? data;

  VirtualAccountModel({this.message, this.data});

  VirtualAccountModel.fromJson(Map<String, dynamic> json) {
    message =
        json['message'] != null ? Message.fromJson(json['message']) : null;
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (message != null) {
      data['message'] = message;
    }
    if (this.data != null) {
      data['data'] = this.data;
    }
    return data;
  }
}

class Message {
  List<String>? success;

  Message({this.success});

  Message.fromJson(Map<String, dynamic> json) {
    success = json['success'].cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    return data;
  }
}

class Data {
  List<Transactions>? transactions;
  List<MyVirtualAccounts>? myVirtualAccounts;
  int? totalAccounts;

  Data({this.transactions, this.myVirtualAccounts, this.totalAccounts});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['transactions'] != null) {
      transactions = <Transactions>[];
      json['transactions'].forEach((v) {
        transactions?.add(Transactions.fromJson(v));
      });
    }
    if (json['myVirtualAccounts'] != null) {
      myVirtualAccounts = <MyVirtualAccounts>[];
      json['myVirtualAccounts'].forEach((v) {
        myVirtualAccounts?.add(MyVirtualAccounts.fromJson(v));
      });
    }
    totalAccounts = json['total_accounts'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (transactions != null) {
      data['transactions'] = transactions?.map((v) => v.toJson()).toList();
    }
    if (myVirtualAccounts != null) {
      data['myVirtualAccounts'] =
          myVirtualAccounts?.map((v) => v.toJson()).toList();
    }
    data['total_accounts'] = totalAccounts;
    return data;
  }
}

class Transactions {
  int? id;
  dynamic adminId;
  int? userId;
  int? userWalletId;
  dynamic merchantId;
  dynamic merchantWalletId;
  dynamic agentId;
  dynamic agentWalletId;
  dynamic sandboxWalletId;
  int? paymentGatewayCurrencyId;
  dynamic paymentLinkId;
  String? type;
  String? trxId;
  int? requestAmount;
  dynamic payable;
  dynamic availableBalance;
  String? remark;
  dynamic rejectReason;
  int? status;
  String? attribute;
  String? createdAt;
  String? updatedAt;
  dynamic callbackRef;

  Transactions(
      {this.id,
      this.adminId,
      this.userId,
      this.userWalletId,
      this.merchantId,
      this.merchantWalletId,
      this.agentId,
      this.agentWalletId,
      this.sandboxWalletId,
      this.paymentGatewayCurrencyId,
      this.paymentLinkId,
      this.type,
      this.trxId,
      this.requestAmount,
      this.payable,
      this.availableBalance,
      this.remark,
      this.rejectReason,
      this.status,
      this.attribute,
      this.createdAt,
      this.updatedAt,
      this.callbackRef});

  Transactions.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    adminId = json['admin_id'];
    userId = json['user_id'];
    userWalletId = json['user_wallet_id'];
    merchantId = json['merchant_id'];
    merchantWalletId = json['merchant_wallet_id'];
    agentId = json['agent_id'];
    agentWalletId = json['agent_wallet_id'];
    sandboxWalletId = json['sandbox_wallet_id'];
    paymentGatewayCurrencyId = json['payment_gateway_currency_id'];
    paymentLinkId = json['payment_link_id'];
    type = json['type'];
    trxId = json['trx_id'];
    requestAmount = json['request_amount'];
    payable = json['payable'];
    availableBalance = json['available_balance'];
    remark = json['remark'];
    rejectReason = json['reject_reason'];
    status = json['status'];
    attribute = json['attribute'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    callbackRef = json['callback_ref'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['admin_id'] = adminId;
    data['user_id'] = userId;
    data['user_wallet_id'] = userWalletId;
    data['merchant_id'] = merchantId;
    data['merchant_wallet_id'] = merchantWalletId;
    data['agent_id'] = agentId;
    data['agent_wallet_id'] = agentWalletId;
    data['sandbox_wallet_id'] = sandboxWalletId;
    data['payment_gateway_currency_id'] = paymentGatewayCurrencyId;
    data['payment_link_id'] = paymentLinkId;
    data['type'] = type;
    data['trx_id'] = trxId;
    data['request_amount'] = requestAmount;
    data['payable'] = payable;
    data['available_balance'] = availableBalance;
    data['remark'] = remark;
    data['reject_reason'] = rejectReason;
    data['status'] = status;
    data['attribute'] = attribute;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['callback_ref'] = callbackRef;
    return data;
  }
}

class MyVirtualAccounts {
  int? id;
  int? userId;
  String? vaId;
  String? business;
  String? customerId;
  String? type;
  String? currency;
  String? accountName;
  String? accountType;
  String? accountNumber;
  String? bankCode;
  String? bankName;
  String? currentBalance;
  String? availableBalance;
  String? provider;
  String? providerReference;
  String? referenceCode;
  String? charges;
  int? isActive;
  int? funding;
  int? terminate;
  String? createdAt;
  String? updatedAt;
  int? isDefault;

  MyVirtualAccounts(
      {this.id,
      this.userId,
      this.vaId,
      this.business,
      this.customerId,
      this.type,
      this.currency,
      this.accountName,
      this.accountType,
      this.accountNumber,
      this.bankCode,
      this.currentBalance,
      this.availableBalance,
      this.provider,
      this.providerReference,
      this.referenceCode,
      this.charges,
      this.isActive,
      this.funding,
      this.terminate,
      this.createdAt,
      this.updatedAt,
      this.bankName,
      this.isDefault});

  MyVirtualAccounts.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    vaId = json['va_id'];
    business = json['business'];
    customerId = json['customer_id'];
    type = json['type'];
    currency = json['currency'];
    accountName = json['accountName'];
    accountType = json['accountType'];
    accountNumber = json['accountNumber'];
    bankCode = json['bankCode'];
    bankName = json['bank_name'];
    currentBalance = json['currentBalance'];
    availableBalance = json['availableBalance'];
    provider = json['provider'];
    providerReference = json['providerReference'];
    referenceCode = json['referenceCode'];
    charges = json['charges'];
    isActive = json['is_active'];
    funding = json['funding'];
    terminate = json['terminate'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    isDefault = json['is_default'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['user_id'] = userId;
    data['va_id'] = vaId;
    data['business'] = business;
    data['customer_id'] = customerId;
    data['type'] = type;
    data['currency'] = currency;
    data['accountName'] = accountName;
    data['accountType'] = accountType;
    data['accountNumber'] = accountNumber;
    data['bankCode'] = bankCode;
    data['bank_name'] = bankName;
    data['currentBalance'] = currentBalance;
    data['availableBalance'] = availableBalance;
    data['provider'] = provider;
    data['providerReference'] = providerReference;
    data['referenceCode'] = referenceCode;
    data['charges'] = charges;
    data['is_active'] = isActive;
    data['funding'] = funding;
    data['terminate'] = terminate;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['is_default'] = isDefault;
    return data;
  }
}
