class PayoutSlabResponseModel {
  List<SlabResponse>? response;
  String? errorCode;
  String? errorMessage;

  PayoutSlabResponseModel({this.response, this.errorCode, this.errorMessage});

  PayoutSlabResponseModel.fromJson(Map<String, dynamic> json) {
    if (json['response'] != null) {
      response = <SlabResponse>[];
      json['response'].forEach((v) {
        response?.add(SlabResponse.fromJson(v));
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

class SlabResponse {
  String? slabNo;
  String? slabName;
  String? slabNoName;

  SlabResponse({this.slabNo, this.slabName, this.slabNoName});

  SlabResponse.fromJson(Map<String, dynamic> json) {
    slabNo = json['slabNo'];
    slabName = json['slabName'];
    slabNoName = json['slabNoName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['slabNo'] = slabNo;
    data['slabName'] = slabName;
    data['slabNoName'] = slabNoName;
    return data;
  }
}
