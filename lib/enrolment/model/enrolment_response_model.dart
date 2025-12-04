class EnrolmentResponseModel {
  String? errorCode;
  String? errorMessage;

  EnrolmentResponseModel({this.errorCode, this.errorMessage});

  EnrolmentResponseModel.fromJson(Map<String, dynamic> json) {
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