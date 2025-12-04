class UserTypeResponseModel {
  List<UserResponse>? response;
  String? errorCode;
  String? errorMessage;

  UserTypeResponseModel({this.response, this.errorCode, this.errorMessage});

  UserTypeResponseModel.fromJson(Map<String, dynamic> json) {
    if (json['response'] != null) {
      response = <UserResponse>[];
      json['response'].forEach((v) {
        response?.add(UserResponse.fromJson(v));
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

class UserResponse {
  String? id;
  String? typeCode;
  String? typeName;

  UserResponse({this.id, this.typeCode, this.typeName});

  UserResponse.fromJson(Map<String, dynamic> json) {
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