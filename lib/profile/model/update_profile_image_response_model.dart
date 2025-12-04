class UpdateProfileImageResponseModel {
  List<Response>? response;
  String? errorCode;
  String? errorMessage;

  UpdateProfileImageResponseModel(
      {this.response, this.errorCode, this.errorMessage});

  UpdateProfileImageResponseModel.fromJson(Map<String, dynamic> json) {
    if (json['response'] != null) {
      response = <Response>[];
      json['response'].forEach((v) {
        response?.add(Response.fromJson(v));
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

class Response {
  String? profileImage;

  Response({this.profileImage});

  Response.fromJson(Map<String, dynamic> json) {
    profileImage = json['profileImage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['profileImage'] = profileImage;
    return data;
  }
}
