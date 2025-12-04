class DocumentTypeResponseModel {
  List<DocumentResponse>? response;
  String? errorCode;
  String? errorMessage;

  DocumentTypeResponseModel({this.response, this.errorCode, this.errorMessage});

  DocumentTypeResponseModel.fromJson(Map<String, dynamic> json) {
    if (json['response'] != null) {
      response = <DocumentResponse>[];
      json['response'].forEach((v) {
        response?.add(DocumentResponse.fromJson(v));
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

class DocumentResponse {
  String? id;
  String? typeCode;
  String? typeName;

  DocumentResponse({this.id, this.typeCode, this.typeName});

  DocumentResponse.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    typeCode = json['typeCode'];
    typeName = json['typeName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['typeCode'] = typeCode;
    data['typeName'] = typeName;
    return data;
  }
}