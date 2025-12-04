class EnrolmentRequestModel {
  String? token;
  String? memberTypeId;
  String? taggedUserId;
  String? profilePhoto;
  String? name;
  String? firmName;
  String? mobileNo;
  String? emailId;
  String? zoneId;
  String? stateId;
  String? cityId;
  String? territoryId;
  String? pincodeNo;
  String? address1;
  String? address2;
  String? enrolledBy;
  String? iPAddress;

  EnrolmentRequestModel(
      {this.token,
        this.memberTypeId,
        this.taggedUserId,
        this.profilePhoto,
        this.name,
        this.firmName,
        this.mobileNo,
        this.emailId,
        this.zoneId,
        this.stateId,
        this.cityId,
        this.territoryId,
        this.pincodeNo,
        this.address1,
        this.address2,
        this.enrolledBy,
        this.iPAddress});

  EnrolmentRequestModel.fromJson(Map<String, dynamic> json) {
    token = json['Token'];
    memberTypeId = json['MemberTypeId'];
    taggedUserId = json['TaggedUserId'];
    profilePhoto = json['ProfilePhoto'];
    name = json['Name'];
    firmName = json['FirmName'];
    mobileNo = json['MobileNo'];
    emailId = json['EmailId'];
    zoneId = json['ZoneId'];
    stateId = json['StateId'];
    cityId = json['CityId'];
    territoryId = json['TerritoryId'];
    pincodeNo = json['PincodeNo'];
    address1 = json['Address1'];
    address2 = json['Address2'];
    enrolledBy = json['EnrolledBy'];
    iPAddress = json['IPAddress'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Token'] = token;
    data['MemberTypeId'] = memberTypeId;
    data['TaggedUserId'] = taggedUserId;
    data['ProfilePhoto'] = profilePhoto;
    data['Name'] = name;
    data['FirmName'] = firmName;
    data['MobileNo'] = mobileNo;
    data['EmailId'] = emailId;
    data['ZoneId'] = zoneId;
    data['StateId'] = stateId;
    data['CityId'] = cityId;
    data['TerritoryId'] = territoryId;
    data['PincodeNo'] = pincodeNo;
    data['Address1'] = address1;
    data['Address2'] = address2;
    data['EnrolledBy'] = enrolledBy;
    data['IPAddress'] = iPAddress;
    return data;
  }
}