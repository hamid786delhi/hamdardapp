class KycOverviewResponseModel {
  List<GraphResponseData>? response; // Graph section
  List<MemberResponseData>? response1; // Grid section
  String? errorCode;
  String? errorMessage;

  KycOverviewResponseModel({
    this.response,
    this.response1,
    this.errorCode,
    this.errorMessage,
  });

  KycOverviewResponseModel.fromJson(Map<String, dynamic> json) {
    if (json['response'] != null) {
      response = <GraphResponseData>[];
      json['response'].forEach((v) {
        response!.add(GraphResponseData.fromJson(v));
      });
    }

    if (json['response1'] != null) {
      response1 = <MemberResponseData>[];
      json['response1'].forEach((v) {
        response1!.add(MemberResponseData.fromJson(v));
      });
    }

    errorCode = json['errorCode'];
    errorMessage = json['errorMessage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (response != null) {
      data['response'] = response!.map((v) => v.toJson()).toList();
    }
    if (response1 != null) {
      data['response1'] = response1!.map((v) => v.toJson()).toList();
    }
    data['errorCode'] = errorCode;
    data['errorMessage'] = errorMessage;
    return data;
  }
}

class GraphResponseData {
  String? totalBETarget;
  String? totalBETargetCount;
  String? totalKYCCompleted;
  String? totalKYCCompletedCount;
  String? totalApprovedKYC;
  String? totalApprovedKYCcount;
  String? totalRejectedKYC;
  String? totalRejectedKYCcount;
  String? totalInitiatedKYC;
  String? totalInitiatedKYCcount;

  GraphResponseData({
    this.totalBETarget,
    this.totalBETargetCount,
    this.totalKYCCompleted,
    this.totalKYCCompletedCount,
    this.totalApprovedKYC,
    this.totalApprovedKYCcount,
    this.totalRejectedKYC,
    this.totalRejectedKYCcount,
    this.totalInitiatedKYC,
    this.totalInitiatedKYCcount,
  });

  GraphResponseData.fromJson(Map<String, dynamic> json) {
    totalBETarget = json['totalBETarget'];
    totalBETargetCount = json['totalBETargetCount'];
    totalKYCCompleted = json['totalKYCCompleted'];
    totalKYCCompletedCount = json['totalKYCCompletedCount'];
    totalApprovedKYC = json['totalApprovedKYC'];
    totalApprovedKYCcount = json['totalApprovedKYCcount'];
    totalRejectedKYC = json['totalRejectedKYC'];
    totalRejectedKYCcount = json['totalRejectedKYCcount'];
    totalInitiatedKYC = json['totalInitiatedKYC'];
    totalInitiatedKYCcount = json['totalInitiatedKYCcount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['totalBETarget'] = totalBETarget;
    data['totalBETargetCount'] = totalBETargetCount;
    data['totalKYCCompleted'] = totalKYCCompleted;
    data['totalKYCCompletedCount'] = totalKYCCompletedCount;
    data['totalApprovedKYC'] = totalApprovedKYC;
    data['totalApprovedKYCcount'] = totalApprovedKYCcount;
    data['totalRejectedKYC'] = totalRejectedKYC;
    data['totalRejectedKYCcount'] = totalRejectedKYCcount;
    data['totalInitiatedKYC'] = totalInitiatedKYC;
    data['totalInitiatedKYCcount'] = totalInitiatedKYCcount;
    return data;
  }
}

class MemberResponseData {
  String? totalCount;
  String? memberCode;
  String? memberName;
  String? memberType;
  String? beTarget;
  String? memberTarget;
  String? slabName;
  String? sfaValue;
  String? dhValue;
  String? achievement;

  MemberResponseData({
    this.totalCount,
    this.memberCode,
    this.memberName,
    this.memberType,
    this.beTarget,
    this.memberTarget,
    this.slabName,
    this.sfaValue,
    this.dhValue,
    this.achievement,
  });

  MemberResponseData.fromJson(Map<String, dynamic> json) {
    totalCount = json['totalCount'];
    memberCode = json['memberCode'];
    memberName = json['memberName'];
    memberType = json['memberType'];
    beTarget = json['beTarget'];
    memberTarget = json['memberTarget'];
    slabName = json['slabName'];
    sfaValue = json['sfaValue'];
    dhValue = json['dhValue'];
    achievement = json['achievement'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['totalCount'] = totalCount;
    data['memberCode'] = memberCode;
    data['memberName'] = memberName;
    data['memberType'] = memberType;
    data['beTarget'] = beTarget;
    data['memberTarget'] = memberTarget;
    data['slabName'] = slabName;
    data['sfaValue'] = sfaValue;
    data['dhValue'] = dhValue;
    data['achievement'] = achievement;
    return data;
  }
}
