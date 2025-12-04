class LoginResponseModel {
  List<Response>? response;
  String? errorCode;
  String? errorMessage;

  LoginResponseModel({this.response, this.errorCode, this.errorMessage});

  LoginResponseModel.fromJson(Map<String, dynamic> json) {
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
  String? userId;
  String? name;
  String? mobileNo;
  String? memberType;
  String? status;
  String? profileImage;
  String? enrolmentDate;

  Response(
      {this.userId,
        this.name,
        this.mobileNo,
        this.memberType,
        this.status,
        this.profileImage,
        this.enrolmentDate});

  Response.fromJson(Map<String, dynamic> json) {
    userId = json['userId'];
    name = json['name'];
    mobileNo = json['mobileNo'];
    memberType = json['memberType'];
    status = json['status'];
    profileImage = json['profileImage'];
    enrolmentDate = json['enrolmentDate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['userId'] = userId;
    data['name'] = name;
    data['mobileNo'] = mobileNo;
    data['memberType'] = memberType;
    data['status'] = status;
    data['profileImage'] = profileImage;
    data['enrolmentDate'] = enrolmentDate;
    return data;
  }
}