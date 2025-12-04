class ShowDistributorResponseModel {
  List<Response>? response;
  String? errorCode;
  String? errorMessage;

  ShowDistributorResponseModel(
      {this.response, this.errorCode, this.errorMessage});

  ShowDistributorResponseModel.fromJson(Map<String, dynamic> json) {
    if (json['response'] != null) {
      response = <Response>[];
      json['response'].forEach((v) {
        response?.add(Response.fromJson(v));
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

class Response {
  String? retailerId;
  String? className;
  String? memberTypeName;
  String? fullName;
  String? mobileNo;
  String? firmName;
  String? retailershipSAPID;
  String? govtIdType;
  String? govtTypeNo;
  String? govtNameOnDoc;
  String? govtDocImage;
  String? govtDocImageName;
  String? pancardId;
  String? nameOnPancard;
  String? pancardNo;
  String? pancardImage;
  String? pancardImageName;
  String? bankDetailId;
  String? nameOnBankAccount;
  String? bankAccountNo;
  String? bankIFSCCode;
  String? bankChequeImage;
  String? bankChequeImageName;
  String? bankAddress;
  String? bussinessTypeId;
  String? bussinessFirmName;
  String? gstCertificateId;
  String? gstCertificateNo;
  String? nameOnGSTCertificate;
  String? gstCertificateImage;
  String? gstCertificateImageName;
  String? retailerSignBoardPhoneWithOwnerImage;
  String? retailerSignBoardPhoneWithOwnerImageName;
  String? retailerShopImage;
  String? retailerShopImageName;
  String? distributorCode;
  String? distributorName;
  String? address;
  String? pincode;
  String? isKYC;
  String? status;
  String? retailerShopImage2;
  String? retailerShopImage2Name;
  String? bankName;
  String? payoutSlabNo;
  String? aadharBackImageName;
  String? aadharBackImage;
  String? slabId;
  String? amount;
  String? firstLevelId;
  String? firstLevelName;
  String? secondLevelId;
  String? secondLevelName;
  String? thirdLevelId;
  String? thirdLevelName;
  String? fourthLevelId;
  String? fourthLevelName;
  String? outletCode;
  String? targetValue;

  Response(
      {this.retailerId,
        this.className,
        this.memberTypeName,
        this.fullName,
        this.mobileNo,
        this.firmName,
        this.retailershipSAPID,
        this.govtIdType,
        this.govtTypeNo,
        this.govtNameOnDoc,
        this.govtDocImage,
        this.govtDocImageName,
        this.pancardId,
        this.nameOnPancard,
        this.pancardNo,
        this.pancardImage,
        this.pancardImageName,
        this.bankDetailId,
        this.nameOnBankAccount,
        this.bankAccountNo,
        this.bankIFSCCode,
        this.bankChequeImage,
        this.bankChequeImageName,
        this.bankAddress,
        this.bussinessTypeId,
        this.bussinessFirmName,
        this.gstCertificateId,
        this.gstCertificateNo,
        this.nameOnGSTCertificate,
        this.gstCertificateImage,
        this.gstCertificateImageName,
        this.retailerSignBoardPhoneWithOwnerImage,
        this.retailerSignBoardPhoneWithOwnerImageName,
        this.retailerShopImage,
        this.retailerShopImageName,
        this.distributorCode,
        this.distributorName,
        this.address,
        this.pincode,
        this.isKYC,
        this.status,
        this.retailerShopImage2,
        this.retailerShopImage2Name,
        this.bankName,
        this.payoutSlabNo,
        this.aadharBackImageName,
        this.aadharBackImage,
        this.slabId,
        this.amount,
        this.firstLevelId,
        this.firstLevelName,
        this.secondLevelId,
        this.secondLevelName,
        this.thirdLevelId,
        this.thirdLevelName,
        this.fourthLevelId,
        this.fourthLevelName,
        this.outletCode,
        this.targetValue,
      });

  Response.fromJson(Map<String, dynamic> json) {
    retailerId = json['retailerId'];
    className = json['className'];
    memberTypeName = json['memberTypeName'];
    fullName = json['fullName'];
    mobileNo = json['mobileNo'];
    firmName = json['firmName'];
    retailershipSAPID = json['retailershipSAPID'];
    govtIdType = json['govtIdType'];
    govtTypeNo = json['govtTypeNo'];
    govtNameOnDoc = json['govtNameOnDoc'];
    govtDocImage = json['govtDocImage'];
    govtDocImageName = json['govtDocImageName'];
    pancardId = json['pancardId'];
    nameOnPancard = json['nameOnPancard'];
    pancardNo = json['pancardNo'];
    pancardImage = json['pancardImage'];
    pancardImageName = json['pancardImageName'];
    bankDetailId = json['bankDetailId'];
    nameOnBankAccount = json['nameOnBankAccount'];
    bankAccountNo = json['bankAccountNo'];
    bankIFSCCode = json['bankIFSCCode'];
    bankChequeImage = json['bankChequeImage'];
    bankChequeImageName = json['bankChequeImageName'];
    bankAddress = json['bankAddress'];
    bussinessTypeId = json['bussinessTypeId'];
    bussinessFirmName = json['bussinessFirmName'];
    gstCertificateId = json['gstCertificateId'];
    gstCertificateNo = json['gstCertificateNo'];
    nameOnGSTCertificate = json['nameOnGSTCertificate'];
    gstCertificateImage = json['gstCertificateImage'];
    gstCertificateImageName = json['gstCertificateImageName'];
    retailerSignBoardPhoneWithOwnerImage =
    json['retailerSignBoardPhoneWithOwnerImage'];
    retailerSignBoardPhoneWithOwnerImageName =
    json['retailerSignBoardPhoneWithOwnerImageName'];
    retailerShopImage = json['retailerShopImage'];
    retailerShopImageName = json['retailerShopImageName'];
    distributorCode = json['distributorCode'];
    distributorName = json['distributorName'];
    address = json['address'];
    pincode = json['pincode'];
    isKYC = json['isKYC'];
    status = json['status'];
    retailerShopImage2 = json['retailerShopImage2'];
    retailerShopImage2Name = json['retailerShopImage2Name'];
    bankName = json['bankName'];
    payoutSlabNo = json['payoutSlabNo'];
    aadharBackImageName = json['aadharBackImageName'];
    aadharBackImage = json['aadharBackImage'];
    slabId = json['slabId'];
    amount = json['amount'];
    firstLevelId = json['firstLevelId'];
    firstLevelName = json['firstLevelName'];
    secondLevelId = json['secondLevelId'];
    secondLevelName = json['secondLevelName'];
    thirdLevelId = json['thirdLevelId'];
    thirdLevelName = json['thirdLevelName'];
    fourthLevelId = json['fourthLevelId'];
    fourthLevelName = json['fourthLevelName'];
    outletCode = json['outletCode'];
    targetValue = json['targetValue'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['retailerId'] = retailerId;
    data['className'] = className;
    data['memberTypeName'] = memberTypeName;
    data['fullName'] = fullName;
    data['mobileNo'] = mobileNo;
    data['firmName'] = firmName;
    data['retailershipSAPID'] = retailershipSAPID;
    data['govtIdType'] = govtIdType;
    data['govtTypeNo'] = govtTypeNo;
    data['govtNameOnDoc'] = govtNameOnDoc;
    data['govtDocImage'] = govtDocImage;
    data['govtDocImageName'] = govtDocImageName;
    data['pancardId'] = pancardId;
    data['nameOnPancard'] = nameOnPancard;
    data['pancardNo'] = pancardNo;
    data['pancardImage'] = pancardImage;
    data['pancardImageName'] = pancardImageName;
    data['bankDetailId'] = bankDetailId;
    data['nameOnBankAccount'] = nameOnBankAccount;
    data['bankAccountNo'] = bankAccountNo;
    data['bankIFSCCode'] = bankIFSCCode;
    data['bankChequeImage'] = bankChequeImage;
    data['bankChequeImageName'] = bankChequeImageName;
    data['bankAddress'] = bankAddress;
    data['bussinessTypeId'] = bussinessTypeId;
    data['bussinessFirmName'] = bussinessFirmName;
    data['gstCertificateId'] = gstCertificateId;
    data['gstCertificateNo'] = gstCertificateNo;
    data['nameOnGSTCertificate'] = nameOnGSTCertificate;
    data['gstCertificateImage'] = gstCertificateImage;
    data['gstCertificateImageName'] = gstCertificateImageName;
    data['retailerSignBoardPhoneWithOwnerImage'] =
        retailerSignBoardPhoneWithOwnerImage;
    data['retailerSignBoardPhoneWithOwnerImageName'] =
        retailerSignBoardPhoneWithOwnerImageName;
    data['retailerShopImage'] = retailerShopImage;
    data['retailerShopImageName'] = retailerShopImageName;
    data['distributorCode'] = distributorCode;
    data['distributorName'] = distributorName;
    data['address'] = address;
    data['pincode'] = pincode;
    data['isKYC'] = isKYC;
    data['status'] = status;
    data['retailerShopImage2'] = retailerShopImage2;
    data['retailerShopImage2Name'] = retailerShopImage2Name;
    data['bankName'] = bankName;
    data['payoutSlabNo'] = payoutSlabNo;
    data['aadharBackImageName'] = aadharBackImageName;
    data['aadharBackImage'] = aadharBackImage;
    data['slabId'] = slabId;
    data['amount'] = amount;
    data['firstLevelId'] = firstLevelId;
    data['firstLevelName'] = firstLevelName;
    data['secondLevelId'] = secondLevelId;
    data['secondLevelName'] = secondLevelName;
    data['thirdLevelId'] = thirdLevelId;
    data['thirdLevelName'] = thirdLevelName;
    data['fourthLevelId'] = fourthLevelId;
    data['fourthLevelName'] = fourthLevelName;
    data['outletCode'] = outletCode;
    data['targetValue'] = targetValue;
    return data;
  }
}