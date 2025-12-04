class LinkResponseModel {
  List<Response>? response;
  String? errorCode;
  String? errorMessage;

  LinkResponseModel({this.response, this.errorCode, this.errorMessage});

  LinkResponseModel.fromJson(Map<String, dynamic> json) {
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
  String? pageTitle;
  String? pageName;

  Response({this.pageTitle, this.pageName});

  Response.fromJson(Map<String, dynamic> json) {
    pageTitle = json['pageTitle'];
    pageName = json['pageName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['pageTitle'] = pageTitle;
    data['pageName'] = pageName;
    return data;
  }
}