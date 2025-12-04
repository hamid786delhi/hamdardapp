class DropDownTypeRequestModel {
  String? token;
  String? bindType;
  String? userId;

  DropDownTypeRequestModel({this.token, this.bindType, this.userId});

  DropDownTypeRequestModel.fromJson(Map<String, dynamic> json) {
    token = json['Token'];
    bindType = json['BindType'];
    userId = json['UserId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Token'] = token;
    data['BindType'] = bindType;
    data['UserId'] = userId;
    return data;
  }
}