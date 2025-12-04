class ProfileRequestModel {
  String? token;
  String? userMobileNo;

  ProfileRequestModel({this.token, this.userMobileNo});

  ProfileRequestModel.fromJson(Map<String, dynamic> json) {
    token = json['Token'];
    userMobileNo = json['UserMobileNo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Token'] = token;
    data['UserMobileNo'] = userMobileNo;
    return data;
  }
}