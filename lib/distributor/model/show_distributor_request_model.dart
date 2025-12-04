class ShowDistributorRequestModel {
  String? token;
  String? mobileNo;

  ShowDistributorRequestModel({this.token, this.mobileNo});

  ShowDistributorRequestModel.fromJson(Map<String, dynamic> json) {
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