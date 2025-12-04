class UploadImageResponseModel {
  String? sId;
  String? originalName;
  String? mimeType;

  UploadImageResponseModel({this.sId, this.originalName, this.mimeType});

  UploadImageResponseModel.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    originalName = json['originalName'];
    mimeType = json['mimeType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['originalName'] = originalName;
    data['mimeType'] = mimeType;
    return data;
  }
}