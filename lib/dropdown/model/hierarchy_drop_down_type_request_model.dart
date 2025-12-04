class HierarchyDropDownTypeRequestModel {
  String? token;
  String? userId;
  String? hierarchyType;
  String? firstLevelId;
  String? secondLevelId;
  String? thirdLevelId;
  String? fourthLevelId;
  String? fifthLevelId;

  HierarchyDropDownTypeRequestModel(
      {this.token,
        this.userId,
        this.hierarchyType,
        this.firstLevelId,
        this.secondLevelId,
        this.thirdLevelId,
        this.fourthLevelId,
        this.fifthLevelId});

  HierarchyDropDownTypeRequestModel.fromJson(Map<String, dynamic> json) {
    token = json['Token'];
    userId = json['UserId'];
    hierarchyType = json['HirarchyType'];
    firstLevelId = json['FirstLevelId'];
    secondLevelId = json['SecondLevelId'];
    thirdLevelId = json['ThirdLevelId'];
    fourthLevelId = json['FourthLevelId'];
    fifthLevelId = json['FifthLevelId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Token'] = token;
    data['UserId'] = userId;
    data['HirarchyType'] = hierarchyType;
    data['FirstLevelId'] = firstLevelId;
    data['SecondLevelId'] = secondLevelId;
    data['ThirdLevelId'] = thirdLevelId;
    data['FourthLevelId'] = fourthLevelId;
    data['FifthLevelId'] = fifthLevelId;
    return data;
  }
}