class MemberTypeResponseModel {
  List<MemberResponse>? response;
  String? errorCode;
  String? errorMessage;

  MemberTypeResponseModel({this.response, this.errorCode, this.errorMessage});

  MemberTypeResponseModel.fromJson(Map<String, dynamic> json) {
    if (json['response'] != null) {
      response = <MemberResponse>[];
      json['response'].forEach((v) {
        response?.add(MemberResponse.fromJson(v));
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

class MemberResponse {
  String? id;
  String? typeCode;
  String? typeName;

  MemberResponse({this.id, this.typeCode, this.typeName});

  MemberResponse.fromJson(Map<String, dynamic> json) {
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