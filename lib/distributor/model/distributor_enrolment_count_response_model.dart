class DistributorEnrolmentCountResponseModel {
  List<Response>? response;
  String? errorCode;
  String? errorMessage;

  DistributorEnrolmentCountResponseModel(
      {this.response, this.errorCode, this.errorMessage});

  DistributorEnrolmentCountResponseModel.fromJson(Map<String, dynamic> json) {
    if (json['response'] != null) {
      response = <Response>[];
      json['response'].forEach((v) {
        response?.add(Response.fromJson(v));
      });
    }
    errorCode = json['errorCode'];
    errorMessage = json['errorMessage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (response != null) {
      data['response'] = response?.map((v) => v.toJson()).toList();
    }
    data['errorCode'] = errorCode;
    data['errorMessage'] = errorMessage;
    return data;
  }
}

class Response {
  String? enrolmentTarget;
  String? distributorsEnolled;

  Response({this.enrolmentTarget, this.distributorsEnolled});

  Response.fromJson(Map<String, dynamic> json) {
    enrolmentTarget = json['enrolmentTarget'];
    distributorsEnolled = json['distributorsEnolled'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['enrolmentTarget'] = enrolmentTarget;
    data['distributorsEnolled'] = distributorsEnolled;
    return data;
  }
}