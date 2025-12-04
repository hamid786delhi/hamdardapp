class UpdateProfileImageRequestModel {
  String? token;
  String? mobileNo;
  String? profileImage;

  UpdateProfileImageRequestModel(
      {this.token, this.mobileNo, this.profileImage});

  UpdateProfileImageRequestModel.fromJson(Map<String, dynamic> json) {
    token = json['Token'];
    mobileNo = json['MobileNo'];
    profileImage = json['ProfileImage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Token'] = token;
    data['MobileNo'] = mobileNo;
    data['ProfileImage'] = profileImage;
    return data;
  }
}