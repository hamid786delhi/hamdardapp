class UpdateProfileRequestModel {
  String? token;
  String? memberId;
  String? profileImage;
  String? memberName;
  String? memberTypeName;
  String? targetValue;
  String? outletCode;
  String? govtIdType;
  String? govtTypeNo;
  String? govtNameOnDoc;
  String? govtDocImage;
  String? pancardId;
  String? nameOnPancard;
  String? pancardNo;
  String? pancardImage;
  String? bankDetailId;
  String? nameOnBankAccount;
  String? bankAccountNo;
  String? bankIFSCCode;
  String? bankChequeImage;
  String? bankAddress;
  String? bussinessTypeId;
  String? bussinessFirmName;
  String? gSTCertificateId;
  String? gSTCertificateNo;
  String? nameOnGSTCertificate;
  String? gSTCertificateImage;
  String? retailerSignBoardPhoneWithOwnerImage;
  String? retailerShopImage;
  String? pincode;
  String? address;
  String? updatedBy;
  String? iPAddress;
  String? payoutSlab;
  String? retailerShopImage2;
  String? bankName;

  UpdateProfileRequestModel(
      {this.token,
        this.memberId,
        this.memberTypeName,
        this.profileImage,
        this.memberName,
        this.targetValue,
        this.outletCode,
        this.govtIdType,
        this.govtTypeNo,
        this.govtNameOnDoc,
        this.govtDocImage,
        this.pancardId,
        this.nameOnPancard,
        this.pancardNo,
        this.pancardImage,
        this.bankDetailId,
        this.nameOnBankAccount,
        this.bankAccountNo,
        this.bankIFSCCode,
        this.bankChequeImage,
        this.bankAddress,
        this.bussinessTypeId,
        this.bussinessFirmName,
        this.gSTCertificateId,
        this.gSTCertificateNo,
        this.nameOnGSTCertificate,
        this.gSTCertificateImage,
        this.retailerSignBoardPhoneWithOwnerImage,
        this.retailerShopImage,
        this.pincode,
        this.address,
        this.updatedBy,
        this.iPAddress,
        this.payoutSlab,
        this.retailerShopImage2,
        this.bankName});

  UpdateProfileRequestModel.fromJson(Map<String, dynamic> json) {
    token = json['Token'];
    memberId = json['MemberId'];
    profileImage = json['ProfileImage'];
    memberName = json['MemberName'];
    memberTypeName = json ['MemberTypeName'];
    targetValue = json ['TargetValue'];
    outletCode = json ['OutletCode'];
    govtIdType = json['GovtIdType'];
    govtTypeNo = json['GovtTypeNo'];
    govtNameOnDoc = json['GovtNameOnDoc'];
    govtDocImage = json['GovtDocImage'];
    pancardId = json['PancardId'];
    nameOnPancard = json['NameOnPancard'];
    pancardNo = json['PancardNo'];
    pancardImage = json['PancardImage'];
    bankDetailId = json['BankDetailId'];
    nameOnBankAccount = json['NameOnBankAccount'];
    bankAccountNo = json['BankAccountNo'];
    bankIFSCCode = json['BankIFSCCode'];
    bankChequeImage = json['BankChequeImage'];
    bankAddress = json['BankAddress'];
    bussinessTypeId = json['BussinessTypeId'];
    bussinessFirmName = json['BussinessFirmName'];
    gSTCertificateId = json['GSTCertificateId'];
    gSTCertificateNo = json['GSTCertificateNo'];
    nameOnGSTCertificate = json['NameOnGSTCertificate'];
    gSTCertificateImage = json['GSTCertificateImage'];
    retailerSignBoardPhoneWithOwnerImage =
    json['RetailerSignBoardPhoneWithOwnerImage'];
    retailerShopImage = json['RetailerShopImage'];
    pincode = json['Pincode'];
    address = json['Address'];
    updatedBy = json['UpdatedBy'];
    iPAddress = json['IPAddress'];
    payoutSlab = json['PayoutSlab'];
    retailerShopImage2 = json['RetailerShopImage2'];
    bankName = json['BankName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Token'] = token;
    data['MemberId'] = memberId;
    data['ProfileImage'] = profileImage;
    data['MemberName'] = memberName;
    data['MemberTypeName'] = memberTypeName;
    data['TargetValue'] = targetValue;
    data['OutletCode'] = outletCode;
    data['GovtIdType'] = govtIdType;
    data['GovtTypeNo'] = govtTypeNo;
    data['GovtNameOnDoc'] = govtNameOnDoc;
    data['GovtDocImage'] = govtDocImage;
    data['PancardId'] = pancardId;
    data['NameOnPancard'] = nameOnPancard;
    data['PancardNo'] = pancardNo;
    data['PancardImage'] = pancardImage;
    data['BankDetailId'] = bankDetailId;
    data['NameOnBankAccount'] = nameOnBankAccount;
    data['BankAccountNo'] = bankAccountNo;
    data['BankIFSCCode'] = bankIFSCCode;
    data['BankChequeImage'] = bankChequeImage;
    data['BankAddress'] = bankAddress;
    data['BussinessTypeId'] = bussinessTypeId;
    data['BussinessFirmName'] = bussinessFirmName;
    data['GSTCertificateId'] = gSTCertificateId;
    data['GSTCertificateNo'] = gSTCertificateNo;
    data['NameOnGSTCertificate'] = nameOnGSTCertificate;
    data['GSTCertificateImage'] = gSTCertificateImage;
    data['RetailerSignBoardPhoneWithOwnerImage'] =
        retailerSignBoardPhoneWithOwnerImage;
    data['RetailerShopImage'] = retailerShopImage;
    data['Pincode'] = pincode;
    data['Address'] = address;
    data['UpdatedBy'] = updatedBy;
    data['IPAddress'] = iPAddress;
    data['PayoutSlab'] = payoutSlab;
    data['RetailerShopImage2'] = retailerShopImage2;
    data['BankName'] = bankName;
    return data;
  }
}