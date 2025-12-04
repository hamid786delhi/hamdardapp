class RetailerMobileStatusResponseModel {
  String? errorCode;
  String? errorMessage;

  RetailerMobileStatusResponseModel({this.errorCode, this.errorMessage});

  RetailerMobileStatusResponseModel.fromJson(Map<String, dynamic> json) {
    errorCode = json['errorCode'];
    errorMessage = json['errorMessage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['errorCode'] = errorCode;
    data['errorMessage'] = errorMessage;
    return data;
  }
}