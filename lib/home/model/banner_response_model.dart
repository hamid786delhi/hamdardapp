class BannerResponseModel {
  List<Response>? response;
  String? errorCode;
  String? errorMessage;

  BannerResponseModel({this.response, this.errorCode, this.errorMessage});

  BannerResponseModel.fromJson(Map<String, dynamic> json) {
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
  String? bannerId;
  String? bannerName;
  String? bannerImage;

  Response({this.bannerId, this.bannerName, this.bannerImage});

  Response.fromJson(Map<String, dynamic> json) {
    bannerId = json['bannerId'];
    bannerName = json['bannerName'];
    bannerImage = json['bannerImage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['bannerId'] = bannerId;
    data['bannerName'] = bannerName;
    data['bannerImage'] = bannerImage;
    return data;
  }
}

