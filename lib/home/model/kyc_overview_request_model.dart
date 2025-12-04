class KycOverviewRequestModel {
  String? token;
  String? loginMobileNo;
  String? secondLevelId;
  String? thirdLevelId;
  String? fourthLevelId;
  String? memberType;

  KycOverviewRequestModel({
    this.token,
    this.loginMobileNo,
    this.secondLevelId,
    this.thirdLevelId,
    this.fourthLevelId,
    this.memberType,
  });

  KycOverviewRequestModel.fromJson(Map<String, dynamic> json) {
    token = json['Token'];
    loginMobileNo = json['LoginMobileNo'];
    secondLevelId = json['SecondLevelId'];
    thirdLevelId = json['ThirdLevelId'];
    fourthLevelId = json['FourthLevelId'];
    memberType = json['MemberType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Token'] = token;
    data['LoginMobileNo'] = loginMobileNo;
    data['SecondLevelId'] = secondLevelId;
    data['ThirdLevelId'] = thirdLevelId;
    data['FourthLevelId'] = fourthLevelId;
    data['MemberType'] = memberType;
    return data;
  }
}
