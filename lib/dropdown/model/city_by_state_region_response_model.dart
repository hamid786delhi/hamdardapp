class CityByStateRegionResponseModel {
  List<CityResponse>? response;
  String? errorCode;
  String? errorMessage;

  CityByStateRegionResponseModel(
      {this.response, this.errorCode, this.errorMessage});

  CityByStateRegionResponseModel.fromJson(Map<String, dynamic> json) {
    if (json['response'] != null) {
      response = <CityResponse>[];
      json['response'].forEach((v) {
        response?.add(CityResponse.fromJson(v));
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

class CityResponse {
  String? firstLevelId;
  String? firstLevelName;
  String? secondLevelId;
  String? secondLevelName;
  String? thirdLevelId;
  String? thirdLevelName;
  String? fourthLevelId;
  String? fourthLevelName;

  CityResponse(
      {this.firstLevelId,
        this.firstLevelName,
        this.secondLevelId,
        this.secondLevelName,
        this.thirdLevelId,
        this.thirdLevelName,
        this.fourthLevelId,
        this.fourthLevelName});

  CityResponse.fromJson(Map<String, dynamic> json) {
    firstLevelId = json['firstLevelId'];
    firstLevelName = json['firstLevelName'];
    secondLevelId = json['secondLevelId'];
    secondLevelName = json['secondLevelName'];
    thirdLevelId = json['thirdLevelId'];
    thirdLevelName = json['thirdLevelName'];
    fourthLevelId = json['fourthLevelId'];
    fourthLevelName = json['fourthLevelName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['firstLevelId'] = firstLevelId;
    data['firstLevelName'] = firstLevelName;
    data['secondLevelId'] = secondLevelId;
    data['secondLevelName'] = secondLevelName;
    data['thirdLevelId'] = thirdLevelId;
    data['thirdLevelName'] = thirdLevelName;
    data['fourthLevelId'] = fourthLevelId;
    data['fourthLevelName'] = fourthLevelName;
    return data;
  }
}