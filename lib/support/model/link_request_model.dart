class LinkRequestModel {
  String? token;
  String? loginMobileNo;
  String? loginType;

  LinkRequestModel({this.token, this.loginMobileNo, this.loginType});

  LinkRequestModel.fromJson(Map<String, dynamic> json) {
    token = json['Token'];
    loginMobileNo = json['LoginMobileNo'];
    loginType = json['LoginType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Token'] = token;
    data['LoginMobileNo'] = loginMobileNo;
    data['LoginType'] = loginType;
    return data;
  }
}