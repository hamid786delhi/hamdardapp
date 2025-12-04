import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:humdard/distributor/bloc/distributor_bloc.dart';
import 'package:humdard/distributor/bloc/distributor_state.dart';
import 'package:humdard/distributor/model/show_distributor_request_model.dart';
import 'package:humdard/distributor/model/upload_image_response_model.dart';
import 'package:humdard/document/bloc/document_bloc.dart';
import 'package:humdard/document/bloc/document_state.dart' as document;
import 'package:humdard/dropdown/bloc/drop_down_bloc.dart';
import 'package:humdard/dropdown/bloc/drop_down_state.dart' as dropdown;
import 'package:humdard/dropdown/bottom_drop_down.dart';
import 'package:humdard/dropdown/model/document_type_response_model.dart';
import 'package:humdard/dropdown/model/drop_down_type_request_model.dart';
import 'package:humdard/dropdown/model/payout_slab_request_model.dart';
import 'package:humdard/dropdown/model/payout_slab_response_model.dart';
import 'package:humdard/generated/assets.dart';
import 'package:humdard/profile/bloc/profile_bloc.dart';
import 'package:humdard/profile/bloc/profile_state.dart' as profile;
import 'package:humdard/profile/model/update_profile_request_model.dart';
import 'package:humdard/utility/style/styles.dart';
import 'package:humdard/utility/utils/utils.dart';
import 'package:humdard/utility/widget/widgets.dart';

class AddDistributorDetailsScreen extends StatefulWidget {
  final Object? argument;
  const AddDistributorDetailsScreen({super.key, required this.argument});

  @override
  State<AddDistributorDetailsScreen> createState() =>
      _AddDistributorDetailsScreenState();
}

class _AddDistributorDetailsScreenState
    extends State<AddDistributorDetailsScreen> {
  var scaffoldKey = GlobalKey<ScaffoldState>();

  var mobileNumberController = TextEditingController();
  var retailerNameController = TextEditingController();
  var memberTypeController = TextEditingController();

  var targetValueController = TextEditingController();
  var outletCodeController = TextEditingController();

  var retailerCodeController = TextEditingController();
  var payoutSlabController = TextEditingController();
  var distributorNameController = TextEditingController();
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
  var retailerId = "";

  List<String> outletPicturesName = [];
  List<String> outletPicturesPath = [];
  var panCardImageName = "";
  var panCardImagePath = "";
  var gstImageName = "";
  var gstImagePath = "";

  var govtIdType = "";

  var panInitialSet = 0;
  var gstLegalName = "";
  var govDocName = "";
  var gstInitialSet = 0;
  var bankInitialSet = 0;
  var nameBankAccount = "";
  var slabId = "";

  List<String> aadhaarCardName = [];
  List<String> aadhaarCardPath = [];
  var addressImageName = "";
  var addressImagePath = "";
  var chequeImageName = "";
  var chequeImagePath = "";

  late DistributorBloc distributorBloc;
  late DocumentBloc documentBloc;
  late DropDownBloc dropDownBloc;
  late ProfileBloc profileBloc;

  var documentTypeResponse = DocumentTypeResponseModel();
  var payoutSlabResponse = PayoutSlabResponseModel();
  @override
  void initState() {
    distributorBloc = BlocProvider.of(context);
    documentBloc = BlocProvider.of(context);
    dropDownBloc = BlocProvider.of(context);
    profileBloc = BlocProvider.of(context);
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

    /// Document Type
    _documentTypeApi();
  }

  void _showDistributorViaMobileNo() {
    var requestModel = ShowDistributorRequestModel()
      ..token = token
      ..mobileNo = mobileNo;
    distributorBloc.showDistributorViaMobileNoApi(requestModel, context);
  }

  void _documentTypeApi() {
    var requestModel = DropDownTypeRequestModel()
      ..token = token
      ..bindType = hintGetDocumentType
      ..userId = "";
    dropDownBloc.documentTypeApi(requestModel, context);

    /// Payout Slab
    _payoutSlabApi();
  }

  void _payoutSlabApi() {
    var requestModel = PayoutSlabRequestModel()
      ..token = token
      ..slabId = "";
    dropDownBloc.payoutSlabApi(requestModel, context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        key: scaffoldKey,
        backgroundColor: kColorCodeFFFFFF,
        appBar: AppUtil().getAppBarView(context, titleRegisterPartner,true),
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
          retailerId = response.retailerId ?? "";
          mobileNumberController.text = response.mobileNo ?? "";
          retailerNameController.text = response.fullName ?? "";
          memberTypeController.text = response.memberTypeName ?? "";
          retailerCodeController.text = response.retailershipSAPID ?? "";
          payoutSlabController.text = response.payoutSlabNo ?? "";
          slabId = response.slabId ?? "";
          targetValueController.text = response.targetValue ?? "";
          outletCodeController.text = response.outletCode ?? "";

          distributorNameController.text = response.distributorName ?? "";
          addressController.text = response.address ?? "";
          pinCodeController.text = response.pincode ?? "";
          if (response.retailerShopImageName != "") {
            outletPicturesName.add(response.retailerShopImageName ?? "");
          }
          if (response.retailerShopImage2Name != "") {
            outletPicturesName.add(response.retailerShopImage2Name ?? "");
          }

          if (response.retailerShopImage != "") {
            outletPicturesPath.add(response.retailerShopImage ?? "");
          }
          if (response.retailerShopImage2 != "") {
            outletPicturesPath.add(response.retailerShopImage2 ?? "");
          }

          panCardNumberController.text = response.pancardNo ?? "";
          panCardNameController.text = response.nameOnPancard ?? "";
          panCardImageName = response.pancardImageName ?? "";
          panCardImagePath = response.pancardImage ?? "";
          gstNumberController.text = response.gstCertificateNo ?? "";
          gstImageName = response.gstCertificateImageName ?? "";
          gstImagePath = response.gstCertificateImage ?? "";
          govtIdType = response.govtIdType?.trim() ?? "";
          if (govtIdType == requestFlag1) {
            addressProofController.text = hintAadhaarCard;
            aadhaarCardNumberController.text = response.govtTypeNo ?? "";
            if (response.govtDocImageName != "") {
              aadhaarCardName.add(response.govtDocImageName ?? "");
            }

            if (response.aadharBackImageName != "") {
              aadhaarCardName.add(response.aadharBackImageName ?? "");
            }

            if (response.aadharBackImageName != "") {
              aadhaarCardPath.add(response.govtDocImage ?? "");
            }

            if (response.aadharBackImage != "") {
              aadhaarCardPath.add(response.aadharBackImage ?? "");
            }
          } else if (govtIdType == requestFlag2) {
            addressProofController.text = hintVoterIdCard;
            voterIdCardController.text = response.govtTypeNo ?? "";
            addressImageName = response.govtDocImageName ?? "";
            addressImagePath = response.govtDocImage ?? "";
          } else if (govtIdType == requestFlag3) {
            addressProofController.text = hintPassport;
            passportController.text = response.govtTypeNo ?? "";
            addressImageName = response.govtDocImageName ?? "";
            addressImagePath = response.govtDocImage ?? "";
          } else if (govtIdType == requestFlag4) {
            addressProofController.text = hintDrivingLicence;
            drivingLicenceController.text = response.govtTypeNo ?? "";
            addressImageName = response.govtDocImageName ?? "";
            addressImagePath = response.govtDocImage ?? "";
          }
          bankNameController.text = response.bankName ?? "";
          bankAccountNumberController.text = response.bankAccountNo ?? "";
          ifscCodeController.text = response.bankIFSCCode ?? "";
          chequeImageName = response.bankChequeImageName ?? "";
          chequeImagePath = response.bankChequeImage ?? "";
        }
        AppUtil().dismissProgressbar();
      }
    });
  }

  Widget _distributorDetails(BuildContext context) {
    return SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 60), // 👈 adds 100px space at bottom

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
                  isEnable: true,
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
                  isEnable: true,
                  isLength: 10,
                  maxLine: 1,
                  textInputType: TextInputType.text,
                  fieldController: memberTypeController,
                  textCapitalization: TextCapitalization.characters,
                  textInputAction: TextInputAction.next),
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
                  isEnable: true,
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
                  inputFormatter: [
                    FilteringTextInputFormatter.allow(RegExp('[A-Z a-z 0-9]'))
                  ],
                  hintText: hintDistributorNameComp,
                  isEnable: false,
                  isLength: 10,
                  maxLine: 1,
                  textInputType: TextInputType.text,
                  fieldController: distributorNameController,
                  textCapitalization: TextCapitalization.sentences,
                  textInputAction: TextInputAction.next),
              getHeightSpace_5,


              DropDownField(
                  hintText: hintSlabComp,
                  assets: Assets.assetsIcDropDown,
                  fieldController: payoutSlabController,
                  onTap: () {
                    var slabList = payoutSlabResponse.response ?? [];
                    if (slabList.isNotEmpty) {
                      BottomDropDown(context, selectedIndex: 0,
                          onSelectCallback: (index, id, value) {
                        setState(() {
                          payoutSlabController.text = value;
                          slabId = id;
                        });
                      }).showSlabPicker(slabList);
                    }
                  }),
              getHeightSpace_5,


              InputTextField(
                  height: getScreenHeight(context) * 0.08,
                  width: getScreenWidth(context),
                  inputFormatter: const [],
                  hintText: hintTargetComp,
                  isEnable: true,
                  isLength: 10,
                  maxLine: 1,
                  textInputType: TextInputType.text,
                  fieldController: targetValueController,
                  textCapitalization: TextCapitalization.characters,
                  textInputAction: TextInputAction.next),
              getHeightSpace_5,

              InputTextField(
                  height: getScreenHeight(context) * 0.08,
                  width: getScreenWidth(context),
                  inputFormatter: const [],
                  hintText: hintOutletCodeComp,
                  isEnable: true,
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
                  isEnable: true,
                  isLength: 10,
                  maxLine: 1,
                  textInputType: TextInputType.text,
                  fieldController: outletPictureController,
                  textCapitalization: TextCapitalization.characters,
                  textInputAction: TextInputAction.next,
                  onTap: () => outletPicturesName.length == 2
                      ? AppUtil.showSnackBar(context, errorMinimumTowImages)
                      : BottomPicker(context,
                          onSelectCallback: (String base64, File? file) {
                          _documentUpload(file, hintRetailerShopImageFile);
                        }).bottomPickerSheet(context),
                  initialSet: 0,
                  onTextCallback: (value) {},
                  iconData: Icons.camera_alt_rounded),
              Text(hintRemarksOutletPicture,
                  style: headLine5TextStyleFontSize15(kColorCodeCB070B)),
              getHeightSpace_5,
              outletPicturesPath.isEmpty
                  ? const ImageWidget(
                      height: 100,
                      width: 100,
                      assetsUrl: "",
                      placeHolder: Assets.assetsIcPlaceHolder,
                      imageBoxFit: BoxFit.contain,
                      placeHolderBoxFit: BoxFit.contain)
                  : SizedBox(
                      height: 140,
                      child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          shrinkWrap: true,
                          primary: false,
                          itemCount: outletPicturesPath.length,
                          itemBuilder: (context, index) {
                            return Padding(
                                padding: const EdgeInsets.all(5.0),
                                child: Column(children: [
                                  ImageWidget(
                                      height: 100,
                                      width: 130,
                                      assetsUrl: outletPicturesPath[index],
                                      placeHolder: Assets.assetsIcPlaceHolder,
                                      imageBoxFit: BoxFit.contain,
                                      placeHolderBoxFit: BoxFit.contain),
                                  GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          outletPicturesPath.removeAt(index);
                                          outletPicturesName.removeAt(index);
                                        });
                                      },
                                      child: Container(
                                          width: 100,
                                          alignment: Alignment.center,
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 3),
                                          color: kColorCode000000,
                                          child: Text(hintDelete,
                                              style:
                                                  headLine5TextStyleFontSize15(
                                                      kColorCodeFFFFFF))))
                                ]));
                          })),
              getHeightSpace_5,
              CustomTextField(
                height: getScreenHeight(context) * 0.08,
                width: getScreenWidth(context),
                inputFormatter: const [],
                hintText: hintEnterPanNumberEVerified,
                isEnable: true,
                isLength: 10,
                maxLine: 1,
                textInputType: TextInputType.text,
                fieldController: panCardNumberController,
                textCapitalization: TextCapitalization.characters,
                textInputAction: TextInputAction.next,
                onTap: () => BottomPicker(context,
                    onSelectCallback: (String base64, File? file) {
                  _uploadImage(file, hintPanOcr);
                }).bottomPickerSheet(context),
                initialSet: panInitialSet,
                onTextCallback: (value) {
                  if (value.length == 10) {
                    panInitialSet = 2;
                    validatePanCard(value);
                  } else {
                    panInitialSet = 2;
                  }
                },
                iconData: Icons.camera_alt_rounded,
              ),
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
                  isEnable: true,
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
                  isEnable: true,
                  isLength: 10,
                  maxLine: 1,
                  textInputType: TextInputType.text,
                  fieldController: gstNumberController,
                  textCapitalization: TextCapitalization.characters,
                  textInputAction: TextInputAction.next,
                  onTap: () => BottomPicker(context,
                          onSelectCallback: (String base64, File? file) {
                        _uploadImage(file, hintGstOcr);
                      }).bottomPickerSheet(context),
                  initialSet: gstInitialSet,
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
              BlocConsumer<DropDownBloc, dropdown.DropDownState>(
                  builder: (context, state) {
                if (state is dropdown.DocumentTypeResponse) {
                  return _addressProofView(context);
                } else {
                  return _addressProofView(context);
                }
              }, listener: (context, state) {
                if (state is dropdown.LoadingState) {
                  AppUtil().showProgressbar();
                } else if (state is dropdown.ErrorDataState) {
                  AppUtil().dismissProgressbar();
                  AppUtil.showSnackBar(context, state.errorMsg);
                } else if (state is dropdown.ErrorState) {
                  AppUtil().dismissProgressbar();
                  AppUtil.showSnackBar(context, state.errorMsg);
                } else if (state is dropdown.NoInternetConnection) {
                  AppUtil().dismissProgressbar();
                  AppUtil.showSnackBar(context, checkInternetConnection);
                } else if (state is dropdown.DocumentTypeResponse) {
                  AppUtil().dismissProgressbar();
                  setState(() {
                    documentTypeResponse = state.responseModel;
                  });
                } else if (state is dropdown.PayoutSlabResponse) {
                  AppUtil().dismissProgressbar();
                  setState(() {
                    payoutSlabResponse = state.responseModel;
                  });
                }
              }),
              govtIdType == requestFlag1
                  ? Column(children: [
                      CustomTextField(
                          height: getScreenHeight(context) * 0.08,
                          width: getScreenWidth(context),
                          inputFormatter: const [],
                          hintText: hintAadhaarCard,
                          isEnable: true,
                          isLength: 12,
                          maxLine: 1,
                          textInputType: TextInputType.text,
                          fieldController: aadhaarCardNumberController,
                          textCapitalization: TextCapitalization.characters,
                          textInputAction: TextInputAction.next,
                          onTap: () => BottomPicker(context, onSelectCallback:
                                  (String base64, File? file) {
                                _uploadImage(file, hintUidaiOcr);
                              }).bottomPickerSheet(context),
                          initialSet: 0,
                          onTextCallback: (value) {},
                          iconData: Icons.camera_alt_rounded),
                      getHeightSpace_5,
                      Text(hintRemarksAadhaarCard,
                          style:
                              headLine5TextStyleFontSize15(kColorCodeCB070B)),
                      getHeightSpace_5,
                      aadhaarCardPath.isEmpty
                          ? const ImageWidget(
                              height: 100,
                              width: 100,
                              assetsUrl: "",
                              placeHolder: Assets.assetsIcPlaceHolder,
                              imageBoxFit: BoxFit.contain,
                              placeHolderBoxFit: BoxFit.contain)
                          : SizedBox(
                              height: 140,
                              child: ListView.builder(
                                  scrollDirection: Axis.horizontal,
                                  shrinkWrap: true,
                                  primary: false,
                                  itemCount: aadhaarCardPath.length,
                                  itemBuilder: (context, index) {
                                    return Padding(
                                        padding: const EdgeInsets.all(5.0),
                                        child: Column(children: [
                                          ImageWidget(
                                              height: 100,
                                              width: 130,
                                              assetsUrl: aadhaarCardPath[index],
                                              placeHolder:
                                                  Assets.assetsIcPlaceHolder,
                                              imageBoxFit: BoxFit.contain,
                                              placeHolderBoxFit:
                                                  BoxFit.contain),
                                          GestureDetector(
                                              onTap: () {
                                                setState(() {
                                                  aadhaarCardPath
                                                      .removeAt(index);
                                                  aadhaarCardName
                                                      .removeAt(index);
                                                });
                                              },
                                              child: Container(
                                                  width: 100,
                                                  alignment: Alignment.center,
                                                  padding: const EdgeInsets
                                                      .symmetric(vertical: 3),
                                                  color: kColorCode000000,
                                                  child: Text(hintDelete,
                                                      style:
                                                          headLine5TextStyleFontSize15(
                                                              kColorCodeFFFFFF))))
                                        ]));
                                  }))
                    ])
                  : govtIdType == requestFlag2
                      ? Column(children: [
                          CustomTextField(
                              height: getScreenHeight(context) * 0.08,
                              width: getScreenWidth(context),
                              inputFormatter: const [],
                              hintText: hintVoterIdCard,
                              isEnable: true,
                              isLength: 10,
                              maxLine: 1,
                              textInputType: TextInputType.text,
                              fieldController: voterIdCardController,
                              textCapitalization: TextCapitalization.characters,
                              textInputAction: TextInputAction.next,
                              onTap: () => BottomPicker(context,
                                      onSelectCallback:
                                          (String base64, File? file) {
                                    _documentUpload(file, hintOtherImageFile);
                                  }).bottomPickerSheet(context),
                              initialSet: 0,
                              onTextCallback: (value) {},
                              iconData: Icons.camera_alt_rounded),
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
                              CustomTextField(
                                  height: getScreenHeight(context) * 0.08,
                                  width: getScreenWidth(context),
                                  inputFormatter: const [],
                                  hintText: hintPassport,
                                  isEnable: true,
                                  isLength: 9,
                                  maxLine: 1,
                                  textInputType: TextInputType.text,
                                  fieldController: passportController,
                                  textCapitalization:
                                      TextCapitalization.characters,
                                  textInputAction: TextInputAction.next,
                                  onTap: () => BottomPicker(context,
                                          onSelectCallback:
                                              (String base64, File? file) {
                                        _documentUpload(
                                            file, hintOtherImageFile);
                                      }).bottomPickerSheet(context),
                                  initialSet: 0,
                                  onTextCallback: (value) {},
                                  iconData: Icons.camera_alt_rounded),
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
                                  CustomTextField(
                                      height: getScreenHeight(context) * 0.08,
                                      width: getScreenWidth(context),
                                      inputFormatter: const [],
                                      hintText: hintDrivingLicence,
                                      isEnable: true,
                                      isLength: 16,
                                      maxLine: 1,
                                      textInputType: TextInputType.text,
                                      fieldController: drivingLicenceController,
                                      textCapitalization:
                                          TextCapitalization.characters,
                                      textInputAction: TextInputAction.next,
                                      onTap: () => BottomPicker(context,
                                              onSelectCallback:
                                                  (String base64, File? file) {
                                            _documentUpload(
                                                file, hintOtherImageFile);
                                          }).bottomPickerSheet(context),
                                      initialSet: 0,
                                      onTextCallback: (value) {},
                                      iconData: Icons.camera_alt_rounded),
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
                  inputFormatter: [
                    FilteringTextInputFormatter.allow(RegExp('[A-Z a-z]'))
                  ],
                  hintText: hintEnterBankNameComp,
                  isEnable: true,
                  isLength: 40,
                  maxLine: 1,
                  textInputType: TextInputType.text,
                  fieldController: bankNameController,
                  textCapitalization: TextCapitalization.characters,
                  textInputAction: TextInputAction.next),
              getHeightSpace_5,
              CustomTextField(
                  height: getScreenHeight(context) * 0.08,
                  width: getScreenWidth(context),
                  inputFormatter: [
                    FilteringTextInputFormatter.allow(RegExp('[A-Z 0-9]'))
                  ],
                  hintText: hintEnterBankAccountNumberComp,
                  isEnable: true,
                  isLength: 16,
                  maxLine: 1,
                  textInputType: TextInputType.text,
                  fieldController: bankAccountNumberController,
                  textCapitalization: TextCapitalization.characters,
                  textInputAction: TextInputAction.next,
                  onTap: () {},
                  initialSet: bankInitialSet,
                  onTextCallback: (value) {},
                  iconData: null),
              getHeightSpace_5,
              CustomTextField(
                  height: getScreenHeight(context) * 0.08,
                  width: getScreenWidth(context),
                  inputFormatter: [
                    FilteringTextInputFormatter.allow(RegExp('[A-Z 0-9]'))
                  ],
                  hintText: hintIfscCodeComp,
                  isEnable: true,
                  isLength: 11,
                  maxLine: 1,
                  textInputType: TextInputType.text,
                  fieldController: ifscCodeController,
                  textCapitalization: TextCapitalization.characters,
                  textInputAction: TextInputAction.next,
                  onTap: () => BottomPicker(context,
                          onSelectCallback: (String base64, File? file) {
                        _documentUpload(file, hintBankImageFile);
                      }).bottomPickerSheet(context),
                  initialSet: bankInitialSet,
                  onTextCallback: (value) {
                    if (value.length == 11) {
                      validateBankNumber(
                          bankAccountNumberController.text, value);
                    }
                  },
                  iconData: Icons.camera_alt_rounded),
              getHeightSpace_5,
              ImageWidget(
                  height: 100,
                  width: 100,
                  assetsUrl: chequeImagePath,
                  placeHolder: Assets.assetsIcPlaceHolder,
                  imageBoxFit: BoxFit.contain,
                  placeHolderBoxFit: BoxFit.contain),
              getHeightSpace_40,
              _documentView(context),
              BlocConsumer<ProfileBloc, profile.ProfileState>(
                  builder: (context, state) {
                if (state is profile.UpdateProfileResponse) {
                  return ButtonWidget(
                      onTap: () => _validation(context),
                      title: hintSubmit,
                      isWidth: getScreenWidth(context) * 0.35,
                      isHeight: getScreenHeight(context) * 0.05,
                      isButtonStyle: kBlackBackGroundTextColorWhite14_500);
                } else {
                  return ButtonWidget(
                      onTap: () => _validation(context),
                      title: hintSubmit,
                      isWidth: getScreenWidth(context) * 0.35,
                      isHeight: getScreenHeight(context) * 0.05,
                      isButtonStyle: kBlackBackGroundTextColorWhite14_500);
                }
              }, listener: (context, state) {
                if (state is profile.LoadingState) {
                  AppUtil().showProgressbar();
                } else if (state is profile.ErrorDataState) {
                  AppUtil().dismissProgressbar();
                  AppUtil.showSnackBar(context, state.errorMsg);
                } else if (state is profile.ErrorState) {
                  AppUtil().dismissProgressbar();
                  AppUtil.showSnackBar(context, state.errorMsg);
                } else if (state is profile.NoInternetConnection) {
                  AppUtil().dismissProgressbar();
                  AppUtil.showSnackBar(context, checkInternetConnection);
                } else if (state is profile.UpdateProfileResponse) {
                  AppUtil().dismissProgressbar();
                  NavigationUtil.intentPushNamedWithData(
                      context, routeMainScreen, <String, String>{
                    argumentUserId: userId,
                    argumentMemberName: name,
                    argumentLoggedInMobileNumber: loggedInMobileNo,
                    argumentMemberType: memberType
                  });

                  AppUtil.showSnackBar(
                      context, state.responseModel.errorMessage ?? "");
                }
              })
            ])));
  }

  Future<void> _uploadImage(documentFile, type) async {
    AppUtil().showProgressbar();

    final headers = <String, dynamic>{
      'content-type': hintContentType,
      "Authorization": authorization
    };
    headers.removeWhere((k, v) => v == null);
    final data = FormData();
    data.files.add(MapEntry(
        'file',
        MultipartFile.fromFileSync(documentFile.path,
            filename: documentFile.path.split(Platform.pathSeparator).last)));
    final result = await Dio().fetch<Map<String, dynamic>>(
        _setStreamType<UploadImageResponseModel>(Options(
                method: 'POST', headers: headers, contentType: hintContentType)
            .compose(Dio().options, '/multipart', data: data)
            .copyWith(baseUrl: uploadImage)));

    final response = UploadImageResponseModel.fromJson(result.data!);
    AppUtil().dismissProgressbar();

    if (type == hintPanOcr) {
      ocrApi(response.sId ?? "", hintPanOcr);
      _documentUpload(documentFile, hintPanCardImageFile);
    } else if (type == hintUidaiOcr) {
      ocrApi(response.sId ?? "", hintUidaiOcr);
      _documentUpload(documentFile, hintAadhaarImageFile);
    } else if (type == hintGstOcr) {
      ocrApi(response.sId ?? "", hintGstOcr);
      _documentUpload(documentFile, hintGSTImageFile);
    }
  }

  RequestOptions _setStreamType<T>(RequestOptions requestOptions) {
    if (T != dynamic &&
        !(requestOptions.responseType == ResponseType.bytes ||
            requestOptions.responseType == ResponseType.stream)) {
      if (T == String) {
        requestOptions.responseType = ResponseType.plain;
      } else {
        requestOptions.responseType = ResponseType.json;
      }
    }
    return requestOptions;
  }

  Future<void> ocrApi(String id, String type) async {
    AppUtil().showProgressbar();
    Map data = {"src": id, "additional": null, "type": type};
    var body = json.encode(data);
    HttpClient httpClient = HttpClient();
    HttpClientRequest request = await httpClient.postUrl(Uri.parse(ocr));
    request.headers.set('content-type', 'application/json');
    request.headers.set('Authorization', authorization);
    request.add(utf8.encode(body));
    HttpClientResponse response = await request.close();

    ///  You should check the response StatusCode
    if (response.statusCode == 200) {
      AppUtil().dismissProgressbar();
      String reply = await response.transform(utf8.decoder).join();
      var res = json.decode(reply);
      setState(() {
        bool isValid = res["valid"];
        if (isValid) {
          if (type == hintPanOcr) {
            validatePanCard(res["data"]["pan"]);
          } else if (type == hintGstOcr) {
            validateGstNumber(res["data"]["gstin"]);
            gstNumberController.text = res["data"]["gstin"];
          } else if (type == hintUidaiOcr) {
            aadhaarCardNumberController.text = res["data"]["uuid"];
            govDocName = res["data"]["name"];
          }
        } else {}
      });
    } else {
      AppUtil().dismissProgressbar();
    }
    httpClient.close();
  }

  Future<void> validatePanCard(String panNumber) async {
    AppUtil().showProgressbar();
    Map data = {"pan": panNumber};
    var body = json.encode(data);
    HttpClient httpClient = HttpClient();
    HttpClientRequest request =
        await httpClient.postUrl(Uri.parse(panVerification));
    request.headers.set('content-type', 'application/json');
    request.headers.set('Authorization', authorization);
    request.add(utf8.encode(body));
    HttpClientResponse response = await request.close();

    ///  You should check the response StatusCode
    if (response.statusCode == 200) {
      AppUtil().dismissProgressbar();
      String reply = await response.transform(utf8.decoder).join();
      var res = json.decode(reply);
      setState(() {
        bool isPanValid = res["valid"];
        if (isPanValid) {
          panInitialSet = 1;
          panCardNumberController = TextEditingController(text: panNumber);
          panCardNameController = TextEditingController(text: res["name"]);
        } else {
          panInitialSet = 2;
        }
      });
    } else {
      setState(() {
        panInitialSet = 2;
      });
      AppUtil().dismissProgressbar();
    }
    httpClient.close();
  }

  Future<void> validateGstNumber(String gstNo) async {
    AppUtil().showProgressbar();
    Map data = {"gstin": gstNo, "fetchFilings": true, "fy": "2022-23"};
    var body = json.encode(data);
    HttpClient httpClient = HttpClient();
    HttpClientRequest request =
        await httpClient.postUrl(Uri.parse(gstVerification));
    request.headers.set('content-type', 'application/json');
    request.headers.set('Authorization', authorization);
    request.add(utf8.encode(body));
    HttpClientResponse response = await request.close();

    ///  You should check the response StatusCode
    if (response.statusCode == 200) {
      AppUtil().dismissProgressbar();
      String reply = await response.transform(utf8.decoder).join();
      var res = json.decode(reply);
      setState(() {
        bool isGstValid = res["valid"];
        if (isGstValid) {
          gstInitialSet = 1;
          gstLegalName = res["legalName"];
        } else {
          gstInitialSet = 2;
        }
      });
    } else {
      setState(() {
        gstInitialSet = 2;
      });
      AppUtil().dismissProgressbar();
    }
    httpClient.close();
  }

  Future<void> validateBankNumber(String accountNo, String ifsc) async {
    AppUtil().showProgressbar();
    Map data = {"acc": accountNo, "ifsc": ifsc};
    var body = json.encode(data);
    HttpClient httpClient = HttpClient();
    HttpClientRequest request =
        await httpClient.postUrl(Uri.parse(accountVerification));
    request.headers.set('content-type', 'application/json');
    request.headers.set('Authorization', authorization);
    request.add(utf8.encode(body));
    HttpClientResponse response = await request.close();

    ///  You should check the response StatusCode
    if (response.statusCode == 200) {
      AppUtil().dismissProgressbar();
      String reply = await response.transform(utf8.decoder).join();
      var res = json.decode(reply);
      setState(() {
        bool isBankValid = res["valid"];
        if (isBankValid) {
          bankInitialSet = 1;
          nameBankAccount = res["name"];
        } else {
          bankInitialSet = 2;
        }
      });
    } else {
      setState(() {
        bankInitialSet = 2;
      });
      AppUtil().dismissProgressbar();
    }
    httpClient.close();
  }

  void _documentUpload(documentFile, String type) {
    documentBloc.documentUploadApi(documentFile, type, context);
  }

  Widget _documentView(BuildContext context) {
    return BlocConsumer<DocumentBloc, document.DocumentState>(
        builder: (context, state) {
      return Container();
    }, listener: (context, state) {
      if (state is document.LoadingState) {
        AppUtil().showProgressbar();
      } else if (state is document.ErrorState) {
        AppUtil().dismissProgressbar();
      } else if (state is document.ErrorDataState) {
        AppUtil().dismissProgressbar();
      } else if (state is document.NoInternetConnection) {
        AppUtil().dismissProgressbar();
      } else if (state is document.DocumentResponse) {
        AppUtil().dismissProgressbar();
        var response = state.responseModel.result?.elementAt(0);
        if (response != null) {
          setState(() {
            if (response.fileFor == hintRetailerShopImageFile) {
              outletPicturesName.add(response.fileName ?? "");
              outletPicturesPath.add(response.filePath ?? "");
            } else if (response.fileFor == hintPanCardImageFile) {
              panCardImageName = response.fileName ?? "";
              panCardImagePath = response.filePath ?? "";
            } else if (response.fileFor == hintGSTImageFile) {
              gstImageName = response.fileName ?? "";
              gstImagePath = response.filePath ?? "";
            } else if (response.fileFor == hintAadhaarImageFile) {
              aadhaarCardName.add(response.fileName ?? "");
              aadhaarCardPath.add(response.filePath ?? "");
            } else if (response.fileFor == hintOtherImageFile) {
              addressImageName = response.fileName ?? "";
              addressImagePath = response.filePath ?? "";
            } else if (response.fileFor == hintBankImageFile) {
              chequeImageName = response.fileName ?? "";
              chequeImagePath = response.filePath ?? "";
            }
          });
        }
      }
    });
  }

  Widget _addressProofView(BuildContext context) {
    return DropDownField(
        hintText: hintAddressProof,
        assets: Assets.assetsIcDropDown,
        fieldController: addressProofController,
        onTap: () {
          var documentList = documentTypeResponse.response ?? [];
          if (documentList.isNotEmpty) {
            BottomDropDown(context, selectedIndex: 0,
                onSelectCallback: (index, id, value) {
              setState(() {
                govtIdType = id;
                addressProofController.text = value;
              });
            }).showDocumentPicker(documentList);
          }
        });
  }

  void _validation(BuildContext context) {
    if (mobileNumberController.text.isEmpty) {
      AppUtil.showSnackBar(context, errorEnterMobileNumber);
    } else if (mobileNumberController.text.length != 10) {
      AppUtil.showSnackBar(context, errorEnterValidMobileNumber);
    } else if (retailerNameController.text.isEmpty) {
      AppUtil.showSnackBar(context, errorEnterRegion);
    } else if (distributorNameController.text.isEmpty) {
      AppUtil.showSnackBar(context, errorEnterDistributorName);
    } else if (addressController.text.isEmpty) {
      AppUtil.showSnackBar(context, errorEnterAddress);
    } else if (pinCodeController.text.isEmpty) {
      AppUtil.showSnackBar(context, errorEnterPinCode);
    } else if (pinCodeController.text.length != 6) {
      AppUtil.showSnackBar(context, errorEnterValidPinCode);
    } else if (payoutSlabController.text.isEmpty) {
      AppUtil.showSnackBar(context, errorSelectSlab);
    } else if (outletPicturesName.isEmpty) {
      AppUtil.showSnackBar(context, errorSelectAddOutletPicture);
    } else if (outletPicturesName.length != 2) {
      AppUtil.showSnackBar(context, errorSelectAddOutletBothPicture);
    } else if (panCardNumberController.text.isEmpty) {
      AppUtil.showSnackBar(context, errorEnterPanCardNo);
    } else if (!Validation.isValidPanCard(panCardNumberController.text) &&
        panInitialSet == 2) {
      AppUtil.showSnackBar(context, errorEnterValidPanCardNo);
    } else if (panCardImageName.isEmpty) {
      AppUtil.showSnackBar(context, errorPanCardImage);
    } else if (gstNumberController.text.isNotEmpty && gstInitialSet == 2) {
      AppUtil.showSnackBar(context, errorEnterValidGstNo);
    } else if (govtIdType == requestFlag1 &&
        aadhaarCardNumberController.text.isEmpty) {
      AppUtil.showSnackBar(context, errorEnterAadhaarNo);
    } else if (govtIdType == requestFlag1 && aadhaarCardName.isEmpty) {
      AppUtil.showSnackBar(context, errorAadhaarCardImage);
    } else if (govtIdType == requestFlag2 &&
        voterIdCardController.text.isEmpty) {
      AppUtil.showSnackBar(context, errorEnterVoterId);
    } else if (govtIdType == requestFlag2 && addressImageName.isEmpty) {
      AppUtil.showSnackBar(context, errorVoterIdCardImage);
    } else if (govtIdType == requestFlag3 && passportController.text.isEmpty) {
      AppUtil.showSnackBar(context, errorEnterPassport);
    } else if (govtIdType == requestFlag3 && addressImageName.isEmpty) {
      AppUtil.showSnackBar(context, errorPassportImage);
    } else if (govtIdType == requestFlag4 &&
        drivingLicenceController.text.isEmpty) {
      AppUtil.showSnackBar(context, errorEnterDrivingLicence);
    } else if (govtIdType == requestFlag4 && addressImageName.isEmpty) {
      AppUtil.showSnackBar(context, errorDrivingLicenceImage);
    } else if (bankNameController.text.isEmpty) {
      AppUtil.showSnackBar(context, errorEnterBankName);
    } else if (bankAccountNumberController.text.isEmpty) {
      AppUtil.showSnackBar(context, errorEnterBankAccountNumber);
    } else if (ifscCodeController.text.isEmpty) {
      AppUtil.showSnackBar(context, errorEnterIfscCode);
    } else if (!Validation.isValidIfscCode(ifscCodeController.text)) {
      AppUtil.showSnackBar(context, errorEnterValidIfscCode);
    } else if (bankInitialSet == 2) {
      AppUtil.showSnackBar(context, errorEnterValidBankAccountIfscCode);
    } else if (chequeImageName.isEmpty) {
      AppUtil.showSnackBar(context, errorChequeImage);
    } else {
      _updateProfileApi(context);
    }
  }

  void _updateProfileApi(BuildContext context) {
    var requestModel = UpdateProfileRequestModel()
      ..token = token
      ..memberId = retailerId
      ..profileImage = ""
      ..memberName = retailerNameController.text
      ..memberTypeName = memberTypeController.text
      ..govtIdType = govtIdType
      ..govtTypeNo = govtIdType == requestFlag1
          ? aadhaarCardNumberController.text
          : govtIdType == requestFlag2
              ? voterIdCardController.text
              : govtIdType == requestFlag3
                  ? passportController.text
                  : govtIdType == requestFlag4
                      ? drivingLicenceController.text
                      : ""
      ..govtNameOnDoc = govDocName
      ..govtDocImage = govtIdType == requestFlag1
          ? aadhaarCardName.join(",")
          : addressImageName
      ..pancardId = ""
      ..nameOnPancard = panCardNameController.text
      ..pancardNo = panCardNumberController.text
      ..pancardImage = panCardImageName
      ..bankDetailId = ""
      ..nameOnBankAccount = nameBankAccount
      ..bankAccountNo = bankAccountNumberController.text
      ..bankIFSCCode = ifscCodeController.text
      ..bankChequeImage = chequeImageName
      ..bankAddress = ""
      ..bussinessTypeId = ""
      ..bussinessFirmName = ""
      ..gSTCertificateId = ""
      ..gSTCertificateNo = gstNumberController.text
      ..nameOnGSTCertificate = gstLegalName
      ..gSTCertificateImage = gstImageName
      ..retailerSignBoardPhoneWithOwnerImage = ""
      ..retailerShopImage = outletPicturesName.join(",")
      ..pincode = pinCodeController.text
      ..address = addressController.text
      ..updatedBy = userId
      ..iPAddress = ""
      ..payoutSlab = slabId
      ..retailerShopImage2 = ""
      ..bankName = bankNameController.text;

    profileBloc.updateMemberProfileApi(requestModel, context);
  }
}
