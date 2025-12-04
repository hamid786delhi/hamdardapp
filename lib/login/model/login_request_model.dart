class LoginRequestModel {
  String? token;
  String? mobileNo;
  String? password;
  String? oTP;
  String? oSType;
  String? iPAddress;
  String? deviceId;
  String? fCMToken;
  String? flag;

  LoginRequestModel(
      {this.token,
      this.mobileNo,
      this.password,
      this.oTP,
      this.oSType,
      this.iPAddress,
      this.deviceId,
      this.fCMToken,
      this.flag});

  LoginRequestModel.fromJson(Map<String, dynamic> json) {
    token = json['Token'];
    mobileNo = json['MobileNo'];
    password = json['Password'];
    oTP = json['OTP'];
    oSType = json['OSType'];
    iPAddress = json['IPAddress'];
    deviceId = json['DeviceId'];
    fCMToken = json['FCMToken'];
    flag = json['Flag'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Token'] = token;
    data['MobileNo'] = mobileNo;
    data['Password'] = password;
    data['OTP'] = oTP;
    data['OSType'] = oSType;
    data['IPAddress'] = iPAddress;
    data['DeviceId'] = deviceId;
    data['FCMToken'] = fCMToken;
    data['Flag'] = flag;
    return data;
  }
}
