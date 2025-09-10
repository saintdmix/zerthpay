class VerifiedTvModel {
  Message? message;
  Data? data;

  VerifiedTvModel({this.message, this.data});

  VerifiedTvModel.fromJson(Map<String, dynamic> json) {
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
  String? sessionId;
  ResponseData? data;

  Data({this.statusCode, this.message, this.sessionId, this.data});

  Data.fromJson(Map<String, dynamic> json) {
    statusCode = json['statusCode'];
    message = json['message'];
    sessionId = json['sessionId'];
    data = json['data'] != null ? ResponseData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['statusCode'] = statusCode;
    data['message'] = message;
    data['sessionId'] = sessionId;
    if (this.data != null) {
      data['data'] = this.data?.toJson();
    }
    return data;
  }
}

class ResponseData {
  String? status;
  String? name;
  String? customernumber;

  ResponseData({this.status, this.name, this.customernumber});

  ResponseData.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    name = json['name'];
    customernumber = json['customernumber'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['name'] = name;
    data['customernumber'] = customernumber;
    return data;
  }
}
