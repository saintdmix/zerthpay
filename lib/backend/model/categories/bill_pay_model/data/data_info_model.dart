class DataInfoModel {
  Message? message;
  Data? data;

  DataInfoModel({this.message, this.data});

  DataInfoModel.fromJson(Map<String, dynamic> json) {
    message =
        json['message'] != null ? Message.fromJson(json['message']) : null;
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (message != null) {
      data['message'] = message?.toJson();
    }
    if (this.data != null) {
      data['data'] = this.data?.toJson();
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
  int? statusCode;
  String? message;
  List<Provider>? data;

  Data({this.statusCode, this.message, this.data});

  Data.fromJson(Map<String, dynamic> json) {
    statusCode = json['statusCode'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Provider>[];
      json['data'].forEach((v) {
        data?.add(Provider.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['statusCode'] = statusCode;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data?.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Provider {
  String? sId;
  String? name;
  String? identifier;
  String? service;
  String? vendor;
  bool? isFixedAmount;
  String? description;
  String? logoUrl;
  String? createdAt;
  String? updatedAt;
  int? iV;

  Provider(
      {this.sId,
      this.name,
      this.identifier,
      this.service,
      this.vendor,
      this.isFixedAmount,
      this.description,
      this.logoUrl,
      this.createdAt,
      this.updatedAt,
      this.iV});

  Provider.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
    identifier = json['identifier'];
    service = json['service'];
    vendor = json['vendor'];
    isFixedAmount = json['isFixedAmount'];
    description = json['description'];
    logoUrl = json['logoUrl'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['name'] = name;
    data['identifier'] = identifier;
    data['service'] = service;
    data['vendor'] = vendor;
    data['isFixedAmount'] = isFixedAmount;
    data['description'] = description;
    data['logoUrl'] = logoUrl;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['__v'] = iV;
    return data;
  }
}
