class DistributorEnrolmentCountRequestModel {
  String? token;
  String? mobileNo;
  String? memberType; // ✅ added


  DistributorEnrolmentCountRequestModel({this.token, this.mobileNo});

  DistributorEnrolmentCountRequestModel.fromJson(Map<String, dynamic> json) {
    token = json['Token'];
    mobileNo = json['MobileNo'];
    memberType = json['MemberType'];

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Token'] = token;
    data['MobileNo'] = mobileNo;
    data['MemberType'] = memberType;

    return data;
  }
}