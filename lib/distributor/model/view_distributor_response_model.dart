class ViewDistributorResponseModel {
  List<DistributorResponse>? response;
  String? errorCode;
  String? errorMessage;

  ViewDistributorResponseModel(
      {this.response, this.errorCode, this.errorMessage});

  ViewDistributorResponseModel.fromJson(Map<String, dynamic> json) {
    if (json['response'] != null) {
      response = <DistributorResponse>[];
      json['response'].forEach((v) {
        response?.add(DistributorResponse.fromJson(v));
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

class DistributorResponse {
  String? memberTypeName;
  String? fullName;
  String? mobileNo;
  String? firmName;
  String? retailerShipSAPID;
  String? panCardId;
  String? nameOnPanCard;
  String? panCardNo;
  String? panCardImage;
  String? aadhaarCardId;
  String? nameOnAadhaarCard;
  String? aadhaarCardNo;
  String? aadhaarCardImage;
  String? bankDetailId;
  String? nameOnBankAccount;
  String? bankAccountNo;
  String? bankChequeImage;
  String? businessTypeId;
  String? businessFirmName;
  String? gstCertificateId;
  String? gstCertificateNo;
  String? nameOnGSTCertificate;
  String? gstCertificateImage;
  String? isKYC;
  String? status;
  String? firstLevelId;
  String? firstLevelName;
  String? secondLevelId;
  String? secondLevelName;
  String? thirdLevelId;
  String? thirdLevelName;
  String? fourthLevelId;
  String? fourthLevelName;

  DistributorResponse(
      {this.memberTypeName,
        this.fullName,
        this.mobileNo,
        this.firmName,
        this.retailerShipSAPID,
        this.panCardId,
        this.nameOnPanCard,
        this.panCardNo,
        this.panCardImage,
        this.aadhaarCardId,
        this.nameOnAadhaarCard,
        this.aadhaarCardNo,
        this.aadhaarCardImage,
        this.bankDetailId,
        this.nameOnBankAccount,
        this.bankAccountNo,
        this.bankChequeImage,
        this.businessTypeId,
        this.businessFirmName,
        this.gstCertificateId,
        this.gstCertificateNo,
        this.nameOnGSTCertificate,
        this.gstCertificateImage,
        this.isKYC,
        this.status,
        this.firstLevelId,
        this.firstLevelName,
        this.secondLevelId,
        this.secondLevelName,
        this.thirdLevelId,
        this.thirdLevelName,
        this.fourthLevelId,
        this.fourthLevelName});

  DistributorResponse.fromJson(Map<String, dynamic> json) {
    memberTypeName = json['memberTypeName'];
    fullName = json['fullName'];
    mobileNo = json['mobileNo'];
    firmName = json['firmName'];
    retailerShipSAPID = json['retailershipSAPID'];
    panCardId = json['pancardId'];
    nameOnPanCard = json['nameOnPancard'];
    panCardNo = json['pancardNo'];
    panCardImage = json['pancardImage'];
    aadhaarCardId = json['aadharCardId'];
    nameOnAadhaarCard = json['nameOnAadharCard'];
    aadhaarCardNo = json['aadharCardNo'];
    aadhaarCardImage = json['aadharCardImage'];
    bankDetailId = json['bankDetailId'];
    nameOnBankAccount = json['nameOnBankAccount'];
    bankAccountNo = json['bankAccountNo'];
    bankChequeImage = json['bankChequeImage'];
    businessTypeId = json['bussinessTypeId'];
    businessFirmName = json['bussinessFirmName'];
    gstCertificateId = json['gstCertificateId'];
    gstCertificateNo = json['gstCertificateNo'];
    nameOnGSTCertificate = json['nameOnGSTCertificate'];
    gstCertificateImage = json['gstCertificateImage'];
    isKYC = json['isKYC'];
    status = json['status'];
    firstLevelId = json['firstLevelId'];
    firstLevelName = json['firstLevelName'];
    secondLevelId = json['secondLevelId'];
    secondLevelName = json['secondLevelName'];
    thirdLevelId = json['thirdLevelId'];
    thirdLevelName = json['thirdLevelName'];
    fourthLevelId = json['fourthLevelId'];
    fourthLevelName = json['fourthLevelName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['memberTypeName'] = memberTypeName;
    data['fullName'] = fullName;
    data['mobileNo'] = mobileNo;
    data['firmName'] = firmName;
    data['retailershipSAPID'] = retailerShipSAPID;
    data['pancardId'] = panCardId;
    data['nameOnPancard'] = nameOnPanCard;
    data['pancardNo'] = panCardNo;
    data['pancardImage'] = panCardImage;
    data['aadharCardId'] = aadhaarCardId;
    data['nameOnAadharCard'] = nameOnAadhaarCard;
    data['aadharCardNo'] = aadhaarCardNo;
    data['aadharCardImage'] = aadhaarCardImage;
    data['bankDetailId'] = bankDetailId;
    data['nameOnBankAccount'] = nameOnBankAccount;
    data['bankAccountNo'] = bankAccountNo;
    data['bankChequeImage'] = bankChequeImage;
    data['bussinessTypeId'] = businessTypeId;
    data['bussinessFirmName'] = businessFirmName;
    data['gstCertificateId'] = gstCertificateId;
    data['gstCertificateNo'] = gstCertificateNo;
    data['nameOnGSTCertificate'] = nameOnGSTCertificate;
    data['gstCertificateImage'] = gstCertificateImage;
    data['isKYC'] = isKYC;
    data['status'] = status;
    data['firstLevelId'] = firstLevelId;
    data['firstLevelName'] = firstLevelName;
    data['secondLevelId'] = secondLevelId;
    data['secondLevelName'] = secondLevelName;
    data['thirdLevelId'] = thirdLevelId;
    data['thirdLevelName'] = thirdLevelName;
    data['fourthLevelId'] = fourthLevelId;
    data['fourthLevelName'] = fourthLevelName;
    return data;
  }
}