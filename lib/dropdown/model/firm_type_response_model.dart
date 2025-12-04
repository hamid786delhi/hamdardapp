class FirmTypeResponseModel {
  List<FirmResponse>? response;
  String? errorCode;
  String? errorMessage;

  FirmTypeResponseModel({this.response, this.errorCode, this.errorMessage});

  FirmTypeResponseModel.fromJson(Map<String, dynamic> json) {
    if (json['response'] != null) {
      response = <FirmResponse>[];
      json['response'].forEach((v) {
        response?.add(FirmResponse.fromJson(v));
      });
    }
    errorCode = json['errorCode'];
    errorMessage = json['errorMessage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (response != null) {
      data['response'] = response?.map((v) => v.toJson()).toList();
    }
    data['errorCode'] = errorCode;
    data['errorMessage'] = errorMessage;
    return data;
  }
}

class FirmResponse {
  String? id;
  String? typeCode;
  String? typeName;

  FirmResponse({this.id, this.typeCode, this.typeName});

  FirmResponse.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    typeCode = json['typeCode'];
    typeName = json['typeName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['typeCode'] = typeCode;
    data['typeName'] = typeName;
    return data;
  }
}