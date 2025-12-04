class DocumentResponseModel {
  String? errorCode;
  String? errorMessage;
  List<Result>? result;

  DocumentResponseModel({this.errorCode, this.errorMessage, this.result});

  DocumentResponseModel.fromJson(Map<String, dynamic> json) {
    errorCode = json['errorCode'];
    errorMessage = json['errorMessage'];
    if (json['result'] != null) {
      result = <Result>[];
      json['result'].forEach((v) {
        result?.add(Result.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['errorCode'] = errorCode;
    data['errorMessage'] = errorMessage;
    if (result != null) {
      data['result'] = result?.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Result {
  String? fileName;
  String? fileExt;
  String? fileFor;
  String? filePath;

  Result({this.fileName, this.fileExt, this.fileFor, this.filePath});

  Result.fromJson(Map<String, dynamic> json) {
    fileName = json['fileName'];
    fileExt = json['fileExt'];
    fileFor = json['fileFor'];
    filePath = json['filePath'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['fileName'] = fileName;
    data['fileExt'] = fileExt;
    data['fileFor'] = fileFor;
    data['filePath'] = filePath;
    return data;
  }
}