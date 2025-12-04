class ViewDistributorRequestModel {
  String? token;
  String? distributorId;
  String? userId;
  String? memberType;

  ViewDistributorRequestModel({this.token, this.distributorId, this.userId, this.memberType});

  ViewDistributorRequestModel.fromJson(Map<String, dynamic> json) {
    token = json['Token'];
    distributorId = json['DistributorId'];
    userId = json['UserId'];
    memberType = json['MemberType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Token'] = token;
    data['DistributorId'] = distributorId;
    data['UserId'] = userId;
    data ['MemberType'] = memberType;
    return data;
  }
}