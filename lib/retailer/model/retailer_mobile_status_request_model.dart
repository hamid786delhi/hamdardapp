class RetailerMobileStatusRequestModel {
  String? token;
  String? userMobileNo;
  String? retailerMobileNo;
  String? retailerCode;
  String? oTP;
  String? flag;

  RetailerMobileStatusRequestModel(
      {this.token,
        this.userMobileNo,
        this.retailerMobileNo,
        this.retailerCode,
        this.oTP,
        this.flag});

  RetailerMobileStatusRequestModel.fromJson(Map<String, dynamic> json) {
    token = json['Token'];
    userMobileNo = json['UserMobileNo'];
    retailerMobileNo = json['RetailerMobileNo'];
    retailerCode = json['RetailerCode'];
    oTP = json['OTP'];
    flag = json['Flag'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Token'] = token;
    data['UserMobileNo'] = userMobileNo;
    data['RetailerMobileNo'] = retailerMobileNo;
    data['RetailerCode'] = retailerCode;
    data['OTP'] = oTP;
    data['Flag'] = flag;
    return data;
  }
}