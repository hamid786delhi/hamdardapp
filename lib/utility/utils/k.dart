/*Demo Server URL */

// const String devUrl = 'http://hamdardotcdemo.curiousbrandz.com/';
const String devUrl = 'http://hmdapi.cinuniverse.com/';

const String token = 'LXGIWYLHESOYAMAEZAKMI';

String get authorization =>
    'Basic T1gwc3BHd21NYjJYcTQ3MEszLmUxNjZiNzE0Mjg4MmM1ZGQ1MjA2YTViNmViM2FjZjAzOmMxNWU0M2M3ZWEwOGQ5ZTg3ZDg4Y2U2NmJhNGRkY2E2NzMyYWM5ZjYzNmJlMjhmZA==';

String get uploadImage => 'https://api.attestr.com/api/v1/public/media/image';
String get ocr => 'https://api.attestr.com/api/v1/public/xtract';
String get panVerification =>
    'https://api.attestr.com/api/v2/public/checkx/pan';
String get gstVerification =>
    'https://api.attestr.com/api/v2/public/corpx/gstin';
String get accountVerification =>
    'https://api.attestr.com/api/v1/public/finanx/acc';
String get hintContentType => 'multipart/form-data';

String get hintPanOcr => 'PAN';
String get hintUidaiOcr => 'UIDAI';
String get hintGstOcr => 'GST';

String get hintGetDocumentType =>  "GetDocumentType";

String get hintINVFile                => 'INV';
String get hintAadhaarImageFile       => 'AadharImage';
String get hintPanCardImageFile       => 'PancardImage';
String get hintBankImageFile          => 'BankImage';
String get hintProfileImageFile       => 'ProfileImage';
String get hintRetailerShopImageFile  => 'RetailerShopImage';
String get hintGSTImageFile           => 'GSTImage';
String get hintOtherImageFile         => 'OtherImage';
String get hintMDFile                 => 'MD';

String get hintAadhaarCard => 'Aadhar Card';
String get hintVoterIdCard => 'VoterId Card';
String get hintPassport => 'Passport';
String get hintDrivingLicence => 'Driving Licence';

// network errors

const String checkInternetConnection =
    'No Internet! Please check your connection.';

const String typeAndroid = "ANDROID";
const String typeIos = "IOS";
const String typeMac = "MAC";
const String typeWindow = "WINDOW";
const String typeLinux = "LINUS";

const String typeRSM = "Regional Sales Manager";
const String typeElectrician = "E";
const String typeCMM = "CMM";
const String typeTSM = "TSM";

const String keyMD = 'MD';

/*Static Page Link Key */

const String staticPageAboutUs = "About Us";
const String staticContactUs = "ContactUs";
const String staticPageFaq = "FAQ";
const String staticPageTnC = "TNC";

/*App Name  & Title*/

const String appReleaseName = "HAMDARD";

/*Argument Key */

const String argumentUserId = "UserId";
const String argumentMemberName = "MemberName";
const String argumentMobileNumber = "MobileNo";
const String argumentMemberType = "MemberType";
const String argumentProfileImage = "ProfileImage";
const String argumentLoggedInMobileNumber = "LoggedInMobileNo";

/*Shared Preference Key */

const String keyUserId = 'MemberId';
const String keyMemberName = "MemberName";
const String keyMobileNumber = 'MobileNumber';
const String keyMemberType = 'MemberType';
const String keyProfileImage = 'ProfileImage';
const String keyUserIsLogin = 'isLogin';

/*SUBMIT CODE REQUEST FLAG  & INVOICE FREEZE */

const String requestY = "Y";
const String statusClickCheck = "N";

/*API HEADERS*/

Map<String, String> kHeaders = {
  'Content-Type': 'application/json; charset=utf-8',
  'Accept': 'application/json; charset=utf-8',
};

/*API RESPONSE CODE*/

const String api0Response = "0";
const String api1Response = "1";
const String api11Response = "11";

/* REQUEST FLAG */

const String requestFlag0 = "0";
const String requestFlag1 = "1";
const String requestFlag2 = "2";
const String requestFlag3 = "3";
const String requestFlag4 = "4";

const String requestFlagA = "A";
const String requestFlagB = "B";
const String requestFlagF = "F";
const String requestFlagP = "P";
const String requestFlagR = "R";
const String requestFlagS = "S";
const String requestFlagV= "V";

const String requestFlagMD = "MD";

const String requestGetDocumentType = "GetDocumentType";
const String requestGetFirmType = "GetFirmType";
const String requestGetMemberType = "GetMemberType";
const String requestGetUserType = "GetUserType";

const String requestGetRegionType = "GetRegionType";
const String requestGetStateByRegion = "GetStatebyRegion";
const String requestGetCityByStateRegion = "GetCityByStateRegion";

/*Validation Error MSG*/

const String errorProfileImage = " Please Upload Profile Image";
const String errorEnterRemarks = " Please Enter Remarks ";
const String errorOtp = " Please Enter Valid Otp ";
const String errorEnterMemberType = " Please Select Member Type";
const String errorEnterName = " Please Enter Name";
const String errorEnterRBPCode = " Please Enter RBP Code";
const String errorEnterDealerShipName = " Please Enter Dealer Ship Name";
const String errorEnterShopAddress = " Please Enter Address";
const String errorEnterZone = " Please Select Zone";
const String errorEnterRegion = " Please Select Region";
const String errorEnterDistrict = " Please Select District";
const String errorEnterArea = " Please Select Area";
const String errorEnterValidPinCode = " Please Enter Valid PinCode";
const String errorEnterDob = " Please Select Date of Birth";

const String errorEnterValidAadhaarCardNo = " Please Enter Valid Aadhaar No";
const String errorPasswordValid = " Password Enter Valid Password ";
const String errorPasswordLength =
    " Password must be atLeast 6 characters long ";
const String errorNewPassword = " Please Enter New Password ";
const String errorConfirmPassword = " Please Enter Confirm Password ";
const String errorMatchPassword = " Password must be same as above  ";
const String errorQrCode = " Please Enter QR Code ";
const String errorValidQrCode = " Please Enter Valid QR Code ";
const String errorDateRange = " Please Select Date Range  ";

/*Login Screen & Error Msg*/

const String hintSignIn = " Sign In ";
const String hintMobileNumber = "Mobile Number";

const String hintEnterOtp = "Enter OTP";
const String hintSubmit = "Submit";

const String errorEnterMobileNumber = " Please Enter mobile number ";
const String errorEnterValidMobileNumber = " Please Enter Valid mobile number ";
const String errorEnterOtp = " Please Enter Otp ";
const String errorEnterValidOtp = " Please Enter Valid Otp ";

const String hintPoweredBy = "Powered By";
const String hintXAPA = " XAPA";

/*Home Screen & Error Msg*/

const String hintHome = "Home";
const String hintProfile = "Profile ";
const String hintAboutProgram = "About Program";

String get hintMemberType => "Member Type ";

String get hintLogoutAccount => "Logout Account ";
String get hintAreYouSure => "Are you sure ";
String get hintDoYouWantToLogout => "Do you want to Logout ? ";

const String hintDistributorEnrolled = "Distributor\nEnrolled";
const String hintCurrentMonth = "Current Month";
const String hintTarget = "Enrollment Pending";

const String hintQuickAccess = "Quick Access";

const String hintRegisterPartner = "Enrollment Completed";
const String hintViewRegisterPartner = "View Registered \nPartner";

/*View Distributor Screen */

const String titleViewRegisterPartner = "View Register Partner";
const String hintName = "Name";
const String hintStatus = "Status";
const String hintKycCompleted = "KYC Completed";
const String hintKycPending = "KYC Pending";
const String hintViewDetails = "View Details";

/*Add Distributor Screen */



const String hintCamera = "Camera";
const String hintGallery = "Gallery";
String get hintDelete => "Delete";

const String hintRetailerCode = "Member Code";
const String hintEnterRetailerOTP = "Enter Member OTP";
const String titleRegisterPartner = "Register Partner";
const String hintMobileNoComp = "Mobile No.*";
const String hintMobileNo = "Mobile No";
const String hintSlabComp = "Slab *";
const String hintRetailerNameComp = "Member Name *";
const String hintDistributorNameComp = "Distributor Name *";
const String hintMemberTypeComp = "Member Type *";
const String hintTargetComp = "Target *";
const String hintOutletCodeComp = " Outlet code *";

const String hintAddressComp = "Address *";
const String hintPinCodeComp = "Pin Code *";
const String hintAddOutletPictureComp = "Add Outlet Picture *";
String get hintRemarksOutletPicture =>
    "Remarks : Add 2 Images -Outlet Front Image and Outlet Inside Image";
const String hintEnterPanNumberEVerified = "Enter PAN Number - E -verified *";
const String hintNameOfPanCardComp = "Name of Pan Card * ";
const String hintGstNumber = "GST NUMBER ";
const String hintAddressProof = "Address Proof";
const String hintEnterAadhaarNumber = "Enter Aadhaar Number";
String get hintRemarksAadhaarCard =>
    "Remarks : Add 2 Images -Front and Back side";
const String hintEnterBankNameComp = "Enter Bank Name*";
const String hintEnterBankAccountNumberComp = "Enter Bank Account Number*";
const String hintIfscCodeComp = "IFSC code *";

String get errorSelectSlab => "Please select slab";
String get errorEnterRetailerCode => "Please enter member code";
String get errorEnterRetailerName => "Please enter member name";
String get errorEnterDistributorName => "Please enter distributor name";
String get errorEnterAddress => "Please enter address";
String get errorEnterPinCode => "Please enter pin code";
String get errorSelectAddOutletPicture => "Please upload outlet image";
String get errorSelectAddOutletBothPicture => "Please upload at least two Outlet Image";
String get errorMinimumTowImages => "Minimum two Outlet Image";
String get errorEnterPanCardNo => "Please enter Pan No";
String get errorEnterValidPanCardNo => "Please enter valid Pan No";
String get errorPanCardImage => "Please upload pan card image";
String get errorEnterValidGstNo => "Please Enter Valid Gst No";
String get errorGSTImage => "Please upload gst image";
String get errorEnterAadhaarNo => "Please Enter Aadhaar No";
String get errorEnterValidAadhaarNo => "Please Enter Valid Aadhaar No";
String get errorAadhaarCardImage => "Please upload aadhaar card image";
String get errorEnterVoterId => "Please Enter voter id No";
String get errorVoterIdCardImage => "Please upload voter id card image";
String get errorEnterPassport => "Please Enter passport No";
String get errorPassportImage => "Please upload passport image";
String get errorEnterDrivingLicence => "Please Enter driving licence No";
String get errorDrivingLicenceImage => "Please upload driving licence image";
String get errorEnterBankName => "Please enter bank name";
String get errorEnterBankAccountNumber => "Please enter bank account no";
String get errorEnterIfscCode => "Please enter ifsc code";
String get errorEnterValidIfscCode => "Please enter valid ifsc code";
String get errorEnterValidBankAccountIfscCode => "Please enter valid account No and ifsc code";
String get errorChequeImage => "Please upload cheque image";

/*PROFILE SCREEN*/

const String hintUserCode = "User Code";
const String hintRegion = "Region";
const String hintState = "State";
const String hintCity = "City";

/*Bottom Sheet Data */

const String hintYes = " Yes ";
const String hintNo = " No ";
const String hintCancel = " Cancel ";
const String hintDone = " Done ";
const String hintOk = " OK ";
const String hintSkip = " SKIP ";

/*Page Route Transition*/

const String routeLoginScreen = '/LoginScreen';
const String routeOtpScreen = '/OtpScreen';
const String routeSignUpScreen = '/SignUpScreen';
const String routeMainScreen = '/MainScreen';

const String routeAddDistributorScreen = '/AddDistributorScreen';
const String routeAddDistributorDetailsScreen = '/AddDistributorDetailsScreen';
const String routeShowDistributorDetailsScreen =
    '/ShowDistributorDetailsScreen';
const String routeViewDistributorScreen = '/ViewDistributorScreen';

/*Date Format Key */

const dateTimeFormat = "dd-MMM-yyyy HH:mm";
const dateFormat = "dd-MMM-yyyy";
const timeFormat = "HH:mm";

const ddMmmYyyy = "dd-MMM-yyyy";
const ddMmm = "dd-MMM";

/*DEACTIVATE  SCREEN */

const String hintEnterRemarks = "Enter Remarks ";
const String hintRemarksNotes = "Note : This will delete your account";
const String hintRemarksContent =
    "You're about to start the process of delete your account. Your display mobile No & Remarks would be recommendable with us. ";
