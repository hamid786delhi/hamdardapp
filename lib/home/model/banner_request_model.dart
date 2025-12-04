class BannerRequestModel {
  String? token;
  String? mobileNo;

  BannerRequestModel({this.token, this.mobileNo});

  BannerRequestModel.fromJson(Map<String, dynamic> json) {
    token = json['Token'];
    mobileNo = json['MobileNo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Token'] = token;
    data['MobileNo'] = mobileNo;
    return data;
  }
}
