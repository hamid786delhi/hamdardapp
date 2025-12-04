import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:humdard/distributor/bloc/distributor_bloc.dart';
import 'package:humdard/distributor/bloc/distributor_state.dart';
import 'package:humdard/distributor/model/show_distributor_request_model.dart';
import 'package:humdard/generated/assets.dart';
import 'package:humdard/utility/style/styles.dart';
import 'package:humdard/utility/utils/utils.dart';
import 'package:humdard/utility/widget/widgets.dart';

class ShowDistributorDetailsScreen extends StatefulWidget {
  final Object? argument;
  const ShowDistributorDetailsScreen({super.key, required this.argument});

  @override
  State<ShowDistributorDetailsScreen> createState() =>
      _ShowDistributorDetailsScreenState();
}

class _ShowDistributorDetailsScreenState
    extends State<ShowDistributorDetailsScreen> {
  var scaffoldKey = GlobalKey<ScaffoldState>();

  var mobileNumberController = TextEditingController();
  var retailerNameController = TextEditingController();
  var retailerCodeController = TextEditingController();
  var payoutSlabController = TextEditingController();
  var distributorNameController = TextEditingController();
  var memberTypeController = TextEditingController();

  var targetController = TextEditingController();
  var outletCodeController = TextEditingController();

  var addressController = TextEditingController();
  var pinCodeController = TextEditingController();
  var outletPictureController = TextEditingController();
  var panCardNumberController = TextEditingController();
  var panCardNameController = TextEditingController();
  var gstNumberController = TextEditingController();
  var addressProofController = TextEditingController();
  var aadhaarCardNumberController = TextEditingController();
  var voterIdCardController = TextEditingController();
  var passportController = TextEditingController();
  var drivingLicenceController = TextEditingController();
  var bankNameController = TextEditingController();
  var bankAccountNumberController = TextEditingController();
  var ifscCodeController = TextEditingController();

  var userId = "";
  var name = "";
  var loggedInMobileNo = "";
  var mobileNo = "";
  var memberType = "";

  List<String> outletPicturesPath = [];

  var panCardImagePath = "";
  var gstImagePath = "";
  var govtIdType = "";
  List<String> aadhaarCardPath = [];
  var addressImagePath = "";
  var chequeImagePath = "";

  late DistributorBloc distributorBloc;

  @override
  void initState() {
    distributorBloc = BlocProvider.of(context);
    var encodedJson = json.encode(widget.argument);
    var data = json.decode(encodedJson);
    super.initState();

    setState(() {
      userId = data[argumentUserId];
      name = data[argumentMemberName];
      loggedInMobileNo = data[argumentLoggedInMobileNumber];
      mobileNo = data[argumentMobileNumber];
      memberType = data[argumentMemberType];
    });

    _showDistributorViaMobileNo();
  }

  void _showDistributorViaMobileNo() {
    var requestModel = ShowDistributorRequestModel()
      ..token = token
      ..mobileNo = mobileNo;
    distributorBloc.showDistributorViaMobileNoApi(requestModel, context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        key: scaffoldKey,
        backgroundColor: kColorCodeFFFFFF,
        appBar: AppUtil().getAppBarView(context, titleViewRegisterPartner, true),

       /* appBar: AppBar(
            toolbarHeight: 150,
            title: Text(titleViewRegisterPartner,
                style: headLine7TextStyleFontSize18(kColorCodeFFFFFF)),
            iconTheme: const IconThemeData(color: kColorCodeFFFFFF),
            flexibleSpace: Container(
                decoration: const BoxDecoration(
                    image: DecorationImage(
                        image: AssetImage(Assets.assetsIcInsideHeader),
                        fit: BoxFit.fill)))),*/
        body: _addDistributorDetailsView(context));
  }

  Widget _addDistributorDetailsView(BuildContext context) {
    return BlocConsumer<DistributorBloc, DistributorState>(
        builder: (context, state) {
      if (state is ShowDistributorResponse) {
        return _distributorDetails(context);
      } else {
        return _distributorDetails(context);
      }
    }, listener: (context, state) {
      if (state is LoadingState) {
        AppUtil().showProgressbar();
      } else if (state is ErrorState) {
        AppUtil().dismissProgressbar();
      } else if (state is ErrorDataState) {
        AppUtil().dismissProgressbar();
      } else if (state is NoInternetConnection) {
        AppUtil().dismissProgressbar();
      } else if (state is ShowDistributorResponse) {
        var response = state.responseModel.response?.elementAt(0);
        if (response != null) {
          mobileNumberController.text = response.mobileNo ?? "";
          retailerNameController.text = response.fullName ?? "";
          retailerCodeController.text = response.retailershipSAPID ?? "";
          payoutSlabController.text = response.payoutSlabNo ?? "";
          distributorNameController.text = response.distributorName ?? "";
          memberTypeController.text = response.memberTypeName ?? "";
          targetController.text = response.targetValue ?? "";
          outletCodeController.text = response.outletCode ?? "";

          addressController.text = response.address ?? "";
          pinCodeController.text = response.pincode ?? "";
          outletPicturesPath.add(response.retailerShopImage ?? "");
          outletPicturesPath.add(response.retailerShopImage2 ?? "");
          panCardNumberController.text = response.pancardNo ?? "";
          panCardNameController.text = response.nameOnPancard ?? "";
          panCardImagePath = response.pancardImage ?? "";
          gstNumberController.text = response.gstCertificateNo ?? "";
          gstImagePath = response.gstCertificateImage ?? "";
          govtIdType = response.govtIdType?.trim() ?? "";
          if (govtIdType == requestFlag1) {
            addressProofController.text = hintAadhaarCard;
            aadhaarCardNumberController.text = response.govtTypeNo ?? "";
            aadhaarCardPath.add(response.govtDocImage ?? "");
            aadhaarCardPath.add(response.aadharBackImage ?? "");
          } else if (govtIdType == requestFlag2) {
            addressProofController.text = hintVoterIdCard;
            voterIdCardController.text = response.govtTypeNo ?? "";
            addressImagePath = response.govtDocImage ?? "";
          } else if (govtIdType == requestFlag3) {
            addressProofController.text = hintPassport;
            passportController.text = response.govtTypeNo ?? "";
            addressImagePath = response.govtDocImage ?? "";
          } else if (govtIdType == requestFlag4) {
            addressProofController.text = hintDrivingLicence;
            drivingLicenceController.text = response.govtTypeNo ?? "";
            addressImagePath = response.govtDocImage ?? "";
          }
          bankNameController.text = response.bankName ?? "";
          bankAccountNumberController.text = response.bankAccountNo ?? "";
          ifscCodeController.text = response.bankIFSCCode ?? "";
          chequeImagePath = response.bankChequeImage ?? "";
        }
        AppUtil().dismissProgressbar();
      }
    });
  }

  Widget _distributorDetails(BuildContext context) {
    return SingleChildScrollView(
        child: Container(
            margin: EdgeInsets.symmetric(
                horizontal: getScreenWidth(context) * 0.03,
                vertical: getScreenHeight(context) * 0.02),
            child: Column(children: [
              InputTextField(
                  height: getScreenHeight(context) * 0.08,
                  width: getScreenWidth(context),
                  inputFormatter: const [],
                  hintText: hintMobileNoComp,
                  isEnable: false,
                  isLength: 10,
                  maxLine: 1,
                  textInputType: TextInputType.text,
                  fieldController: mobileNumberController,
                  textCapitalization: TextCapitalization.characters,
                  textInputAction: TextInputAction.next),
              getHeightSpace_5,
              InputTextField(
                  height: getScreenHeight(context) * 0.08,
                  width: getScreenWidth(context),
                  inputFormatter: const [],
                  hintText: hintRetailerNameComp,
                  isEnable: false,
                  isLength: 10,
                  maxLine: 1,
                  textInputType: TextInputType.text,
                  fieldController: retailerNameController,
                  textCapitalization: TextCapitalization.characters,
                  textInputAction: TextInputAction.next),
              getHeightSpace_5,


              InputTextField(
                  height: getScreenHeight(context) * 0.08,
                  width: getScreenWidth(context),
                  inputFormatter: const [],
                  hintText: hintMemberTypeComp,
                  isEnable: false,
                  isLength: 10,
                  maxLine: 1,
                  textInputType: TextInputType.text,
                  fieldController: memberTypeController,
                  textCapitalization: TextCapitalization.characters,
                  textInputAction: TextInputAction.next),
              getHeightSpace_5,


              DropDownField(
                  hintText: hintSlabComp,
                  assets: Assets.assetsIcDropDown,
                  fieldController: payoutSlabController,
                  onTap: () => {}),
              getHeightSpace_5,

              InputTextField(
                  height: getScreenHeight(context) * 0.08,
                  width: getScreenWidth(context),
                  inputFormatter: const [],
                  hintText: hintAddressComp,
                  isEnable: false,
                  isLength: 10,
                  maxLine: 1,
                  textInputType: TextInputType.text,
                  fieldController: addressController,
                  textCapitalization: TextCapitalization.characters,
                  textInputAction: TextInputAction.next),
              getHeightSpace_5,
              InputTextField(
                  height: getScreenHeight(context) * 0.08,
                  width: getScreenWidth(context),
                  inputFormatter: const [],
                  hintText: hintPinCodeComp,
                  isEnable: false,
                  isLength: 10,
                  maxLine: 1,
                  textInputType: TextInputType.text,
                  fieldController: pinCodeController,
                  textCapitalization: TextCapitalization.characters,
                  textInputAction: TextInputAction.next),
              getHeightSpace_5,

              InputTextField(
                  height: getScreenHeight(context) * 0.08,
                  width: getScreenWidth(context),
                  inputFormatter: const [],
                  hintText: hintDistributorNameComp,
                  isEnable: false,
                  isLength: 10,
                  maxLine: 1,
                  textInputType: TextInputType.text,
                  fieldController: distributorNameController,
                  textCapitalization: TextCapitalization.characters,
                  textInputAction: TextInputAction.next),
              getHeightSpace_5,

              InputTextField(
                  height: getScreenHeight(context) * 0.08,
                  width: getScreenWidth(context),
                  inputFormatter: const [],
                  hintText: hintTargetComp,
                  isEnable: false,
                  isLength: 10,
                  maxLine: 1,
                  textInputType: TextInputType.text,
                  fieldController: targetController,
                  textCapitalization: TextCapitalization.characters,
                  textInputAction: TextInputAction.next),
              getHeightSpace_5,


              InputTextField(
                  height: getScreenHeight(context) * 0.08,
                  width: getScreenWidth(context),
                  inputFormatter: const [],
                  hintText: hintOutletCodeComp,
                  isEnable: false,
                  isLength: 10,
                  maxLine: 1,
                  textInputType: TextInputType.text,
                  fieldController: outletCodeController,
                  textCapitalization: TextCapitalization.characters,
                  textInputAction: TextInputAction.next),
              getHeightSpace_5,

              CustomTextField(
                  height: getScreenHeight(context) * 0.08,
                  width: getScreenWidth(context),
                  inputFormatter: const [],
                  hintText: hintAddOutletPictureComp,
                  isEnable: false,
                  isLength: 10,
                  maxLine: 1,
                  textInputType: TextInputType.text,
                  fieldController: outletPictureController,
                  textCapitalization: TextCapitalization.characters,
                  textInputAction: TextInputAction.next,
                  onTap: () {},
                  initialSet: 0,
                  onTextCallback: (value) {},
                  iconData: Icons.camera_alt_rounded),
              SizedBox(
                  height: 100,
                  child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      shrinkWrap: true,
                      primary: false,
                      itemCount: outletPicturesPath.length,
                      itemBuilder: (context, index) {
                        return Padding(
                            padding: const EdgeInsets.all(5.0),
                            child: ImageWidget(
                                height: 100,
                                width: 100,
                                assetsUrl: outletPicturesPath[index],
                                placeHolder: Assets.assetsIcPlaceHolder,
                                imageBoxFit: BoxFit.contain,
                                placeHolderBoxFit: BoxFit.contain));
                      })),
              getHeightSpace_5,
              CustomTextField(
                  height: getScreenHeight(context) * 0.08,
                  width: getScreenWidth(context),
                  inputFormatter: const [],
                  hintText: hintEnterPanNumberEVerified,
                  isEnable: false,
                  isLength: 10,
                  maxLine: 1,
                  textInputType: TextInputType.text,
                  fieldController: panCardNumberController,
                  textCapitalization: TextCapitalization.characters,
                  textInputAction: TextInputAction.next,
                  onTap: () => {},
                  initialSet: 0,
                  onTextCallback: (value) {},
                  iconData: Icons.camera_alt_rounded),
              getHeightSpace_5,
              ImageWidget(
                  height: 100,
                  width: 100,
                  assetsUrl: panCardImagePath,
                  placeHolder: Assets.assetsIcPlaceHolder,
                  imageBoxFit: BoxFit.contain,
                  placeHolderBoxFit: BoxFit.contain),
              getHeightSpace_5,
              InputTextField(
                  height: getScreenHeight(context) * 0.08,
                  width: getScreenWidth(context),
                  inputFormatter: const [],
                  hintText: hintNameOfPanCardComp,
                  isEnable: false,
                  isLength: 10,
                  maxLine: 1,
                  textInputType: TextInputType.text,
                  fieldController: panCardNameController,
                  textCapitalization: TextCapitalization.characters,
                  textInputAction: TextInputAction.next),
              getHeightSpace_5,
              CustomTextField(
                  height: getScreenHeight(context) * 0.08,
                  width: getScreenWidth(context),
                  inputFormatter: const [],
                  hintText: hintGstNumber,
                  isEnable: false,
                  isLength: 10,
                  maxLine: 1,
                  textInputType: TextInputType.text,
                  fieldController: gstNumberController,
                  textCapitalization: TextCapitalization.characters,
                  textInputAction: TextInputAction.next,
                  onTap: () => {},
                  initialSet: 0,
                  onTextCallback: (value) {},
                  iconData: Icons.camera_alt_rounded),
              getHeightSpace_5,
              ImageWidget(
                  height: 100,
                  width: 100,
                  assetsUrl: gstImagePath,
                  placeHolder: Assets.assetsIcPlaceHolder,
                  imageBoxFit: BoxFit.contain,
                  placeHolderBoxFit: BoxFit.contain),
              getHeightSpace_5,
              DropDownField(
                  hintText: hintAddressProof,
                  assets: Assets.assetsIcDropDown,
                  fieldController: addressProofController,
                  onTap: () {}),
              govtIdType == requestFlag1
                  ? Column(children: [
                      InputTextField(
                          height: getScreenHeight(context) * 0.08,
                          width: getScreenWidth(context),
                          inputFormatter: const [],
                          hintText: hintAadhaarCard,
                          isEnable: false,
                          isLength: 10,
                          maxLine: 1,
                          textInputType: TextInputType.text,
                          fieldController: aadhaarCardNumberController,
                          textCapitalization: TextCapitalization.characters,
                          textInputAction: TextInputAction.next),
                      getHeightSpace_5,
                      SizedBox(
                          height: 100,
                          child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              shrinkWrap: true,
                              primary: false,
                              itemCount: aadhaarCardPath.length,
                              itemBuilder: (context, index) {
                                return Padding(
                                    padding: const EdgeInsets.all(5.0),
                                    child: ImageWidget(
                                        height: 100,
                                        width: 100,
                                        assetsUrl: aadhaarCardPath[index],
                                        placeHolder: Assets.assetsIcPlaceHolder,
                                        imageBoxFit: BoxFit.contain,
                                        placeHolderBoxFit: BoxFit.contain));
                              }))
                    ])
                  : govtIdType == requestFlag2
                      ? Column(children: [
                          InputTextField(
                              height: getScreenHeight(context) * 0.08,
                              width: getScreenWidth(context),
                              inputFormatter: const [],
                              hintText: hintVoterIdCard,
                              isEnable: false,
                              isLength: 10,
                              maxLine: 1,
                              textInputType: TextInputType.text,
                              fieldController: voterIdCardController,
                              textCapitalization: TextCapitalization.characters,
                              textInputAction: TextInputAction.next),
                          getHeightSpace_5,
                          ImageWidget(
                              height: 100,
                              width: 100,
                              assetsUrl: addressImagePath,
                              placeHolder: Assets.assetsIcPlaceHolder,
                              imageBoxFit: BoxFit.contain,
                              placeHolderBoxFit: BoxFit.contain)
                        ])
                      : govtIdType == requestFlag3
                          ? Column(children: [
                              InputTextField(
                                  height: getScreenHeight(context) * 0.08,
                                  width: getScreenWidth(context),
                                  inputFormatter: const [],
                                  hintText: hintPassport,
                                  isEnable: false,
                                  isLength: 10,
                                  maxLine: 1,
                                  textInputType: TextInputType.text,
                                  fieldController: passportController,
                                  textCapitalization:
                                      TextCapitalization.characters,
                                  textInputAction: TextInputAction.next),
                              getHeightSpace_5,
                              ImageWidget(
                                  height: 100,
                                  width: 100,
                                  assetsUrl: addressImagePath,
                                  placeHolder: Assets.assetsIcPlaceHolder,
                                  imageBoxFit: BoxFit.contain,
                                  placeHolderBoxFit: BoxFit.contain)
                            ])
                          : govtIdType == requestFlag4
                              ? Column(children: [
                                  InputTextField(
                                      height: getScreenHeight(context) * 0.08,
                                      width: getScreenWidth(context),
                                      inputFormatter: const [],
                                      hintText: hintDrivingLicence,
                                      isEnable: false,
                                      isLength: 10,
                                      maxLine: 1,
                                      textInputType: TextInputType.text,
                                      fieldController: drivingLicenceController,
                                      textCapitalization:
                                          TextCapitalization.characters,
                                      textInputAction: TextInputAction.next),
                                  getHeightSpace_5,
                                  ImageWidget(
                                      height: 100,
                                      width: 100,
                                      assetsUrl: addressImagePath,
                                      placeHolder: Assets.assetsIcPlaceHolder,
                                      imageBoxFit: BoxFit.contain,
                                      placeHolderBoxFit: BoxFit.contain)
                                ])
                              : Container(),
              getHeightSpace_5,
              InputTextField(
                  height: getScreenHeight(context) * 0.08,
                  width: getScreenWidth(context),
                  inputFormatter: const [],
                  hintText: hintEnterBankNameComp,
                  isEnable: false,
                  isLength: 10,
                  maxLine: 1,
                  textInputType: TextInputType.text,
                  fieldController: bankNameController,
                  textCapitalization: TextCapitalization.characters,
                  textInputAction: TextInputAction.next),
              getHeightSpace_5,
              InputTextField(
                  height: getScreenHeight(context) * 0.08,
                  width: getScreenWidth(context),
                  inputFormatter: const [],
                  hintText: hintEnterBankAccountNumberComp,
                  isEnable: false,
                  isLength: 10,
                  maxLine: 1,
                  textInputType: TextInputType.text,
                  fieldController: bankAccountNumberController,
                  textCapitalization: TextCapitalization.characters,
                  textInputAction: TextInputAction.next),
              getHeightSpace_5,
              CustomTextField(
                  height: getScreenHeight(context) * 0.08,
                  width: getScreenWidth(context),
                  inputFormatter: const [],
                  hintText: hintIfscCodeComp,
                  isEnable: false,
                  isLength: 10,
                  maxLine: 1,
                  textInputType: TextInputType.text,
                  fieldController: ifscCodeController,
                  textCapitalization: TextCapitalization.characters,
                  textInputAction: TextInputAction.next,
                  onTap: () => {},
                  initialSet: 0,
                  onTextCallback: (value) {},
                  iconData: Icons.camera_alt_rounded),
              getHeightSpace_5,
              ImageWidget(
                  height: 100,
                  width: 100,
                  assetsUrl: chequeImagePath,
                  placeHolder: Assets.assetsIcPlaceHolder,
                  imageBoxFit: BoxFit.contain,
                  placeHolderBoxFit: BoxFit.contain),
              getHeightSpace_5,
            ])));
  }
}
