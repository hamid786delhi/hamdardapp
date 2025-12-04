class ProfileResponseModel {
  List<Response>? response;
  String? errorCode;
  String? errorMessage;

  ProfileResponseModel({this.response, this.errorCode, this.errorMessage});

  ProfileResponseModel.fromJson(Map<String, dynamic> json) {
    if (json['response'] != null) {
      response = <Response>[];
      json['response'].forEach((v) {
        response!.add(Response.fromJson(v));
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
  String? userCode;
  String? name;
  String? mobileNo;
  String? memberType;
  String? status;
  String? profileImage;
  String? enrolmentDate;
  String? firstLevelId;
  String? firstLevelName;
  String? secondLevelId;
  String? secondLevelName;
  String? thirdLevelId;
  String? thirdLevelName;
  String? fourthLevelId;
  String? fourthLevelName;

  Response(
      {this.userId,
        this.userCode,
        this.name,
        this.mobileNo,
        this.memberType,
        this.status,
        this.profileImage,
        this.enrolmentDate,
        this.firstLevelId,
        this.firstLevelName,
        this.secondLevelId,
        this.secondLevelName,
        this.thirdLevelId,
        this.thirdLevelName,
        this.fourthLevelId,
        this.fourthLevelName});

  Response.fromJson(Map<String, dynamic> json) {
    userId = json['userId'];
    userCode = json['userCode'];
    name = json['name'];
    mobileNo = json['mobileNo'];
    memberType = json['memberType'];
    status = json['status'];
    profileImage = json['profileImage'];
    enrolmentDate = json['enrolmentDate'];
    firstLevelId = json['firstLevelId'];
    firstLevelName = json['firstLevelName'];
    secondLevelId = json['secondLevelId'];
    secondLevelName = json['secondLevelName'];
    thirdLevelId = json['thirdLevelId'];
    thirdLevelName = json['thirdLevelName'];
    fourthLevelId = json['fourthLevelId'];
    fourthLevelName = json['fourthLevelName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['userId'] = userId;
    data['userCode'] = userCode;
    data['name'] = name;
    data['mobileNo'] = mobileNo;
    data['memberType'] = memberType;
    data['status'] = status;
    data['profileImage'] = profileImage;
    data['enrolmentDate'] = enrolmentDate;
    data['firstLevelId'] = firstLevelId;
    data['firstLevelName'] = firstLevelName;
    data['secondLevelId'] = secondLevelId;
    data['secondLevelName'] = secondLevelName;
    data['thirdLevelId'] = thirdLevelId;
    data['thirdLevelName'] = thirdLevelName;
    data['fourthLevelId'] = fourthLevelId;
    data['fourthLevelName'] = fourthLevelName;
    return data;
  }
}
