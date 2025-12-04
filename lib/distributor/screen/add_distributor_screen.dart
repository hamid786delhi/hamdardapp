import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:humdard/retailer/bloc/retailer_bloc.dart';
import 'package:humdard/retailer/bloc/retailer_state.dart';
import 'package:humdard/retailer/model/retailer_mobile_status_request_model.dart';
import 'package:humdard/utility/style/styles.dart';
import 'package:humdard/utility/utils/utils.dart';
import 'package:humdard/utility/widget/widgets.dart';

class AddDistributorScreen extends StatefulWidget {
  final Object? argument;
  const AddDistributorScreen({super.key, required this.argument});

  @override
  State<AddDistributorScreen> createState() => _AddDistributorScreenState();
}

class _AddDistributorScreenState extends State<AddDistributorScreen> {
  var scaffoldKey = GlobalKey<ScaffoldState>();

  var retailerCodeController = TextEditingController();
  var mobileNoController = TextEditingController();
  var otpController = TextEditingController();

  var userId = "";
  var name = "";
  var mobileNo = "";
  var memberType = "";
  var isOtp = false;
  var isMobileNo = false;

  late RetailerBloc retailerBloc;

  @override
  void initState() {
    retailerBloc = BlocProvider.of(context);
    var encodedJson = json.encode(widget.argument);
    var data = json.decode(encodedJson);
    super.initState();

    setState(() {
      userId = data[argumentUserId];
      name = data[argumentMemberName];
      mobileNo = data[argumentLoggedInMobileNumber];
      memberType = data[argumentMemberType];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        key: scaffoldKey,
        appBar: AppUtil().getAppBarView(context, titleRegisterPartner, true),
        body: GestureDetector(
            onTap: () => NavigationUtil().hideKeyBoard(),
            child: _addDistributorView(context)));
  }

  Widget _addDistributorView(BuildContext context) {
    return Container(
        margin: EdgeInsets.symmetric(
            horizontal: getScreenWidth(context) * 0.03,
            vertical: getScreenHeight(context) * 0.03),
        child: Column(children: [
          CustomTextField(
              height: getScreenHeight(context) * 0.08,
              width: getScreenWidth(context),
              inputFormatter: [
                FilteringTextInputFormatter.allow(RegExp('[0-9 A-Z]'))
              ],
              hintText: hintRetailerCode,
              isEnable: true,
              isLength: 10,
              maxLine: 1,
              textInputType: TextInputType.text,
              fieldController: retailerCodeController,
              textCapitalization: TextCapitalization.characters,
              textInputAction: TextInputAction.next,
              onTap: () => _validationRetailerCode(context),
              initialSet: 0,
              onTextCallback: (value) {},
              iconData: Icons.arrow_circle_right_outlined),
          isMobileNo
              ? InputTextField(
                  height: getScreenHeight(context) * 0.08,
                  width: getScreenWidth(context),
                  inputFormatter: [
                    FilteringTextInputFormatter.allow(RegExp('[0-9]'))
                  ],
                  hintText: hintMobileNoComp,
                  isEnable: true,
                  isLength: 10,
                  maxLine: 1,
                  textInputType: TextInputType.number,
                  fieldController: mobileNoController,
                  textCapitalization: TextCapitalization.characters,
                  textInputAction: TextInputAction.next)
              : Container(),
          isOtp
              ? Column(
                  children: [
                    InputTextField(
                        height: getScreenHeight(context) * 0.08,
                        width: getScreenWidth(context),
                        inputFormatter: [
                          FilteringTextInputFormatter.allow(RegExp('[0-9]'))
                        ],
                        hintText: hintEnterOtp,
                        isEnable: true,
                        isLength: 6,
                        maxLine: 1,
                        textInputType: TextInputType.number,
                        fieldController: otpController,
                        textCapitalization: TextCapitalization.characters,
                        textInputAction: TextInputAction.next),
                    OtpTimer(onVoidCallback: () => _resendOtp(context))
                  ],
                )
              : Container(),
          getHeightSpace_50,
          isMobileNo
              ? BlocConsumer<RetailerBloc, RetailerState>(
                  builder: (context, state) {
                  if (state is RetailerMobileStatusResponse) {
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
                  if (state is LoadingState) {
                    AppUtil().showProgressbar();
                  } else if (state is ErrorDataState) {
                    AppUtil().dismissProgressbar();
                    AppUtil.showSnackBar(context, state.errorMsg);
                  } else if (state is ErrorState) {
                    AppUtil().dismissProgressbar();
                    AppUtil.showSnackBar(context, state.errorMsg);
                  } else if (state is NoInternetConnection) {
                    AppUtil().dismissProgressbar();
                    AppUtil.showSnackBar(context, checkInternetConnection);
                  } else if (state is RetailerMobileStatusResponse) {
                    AppUtil().dismissProgressbar();
                    if (state.responseModel.errorCode == api11Response) {
                      setState(() {
                        isOtp = true;
                      });
                    } else if (state.responseModel.errorCode == api0Response) {
                      NavigationUtil.intentPushNamedWithData(
                          context, routeAddDistributorDetailsScreen, {
                        argumentUserId: userId,
                        argumentMemberName: name,
                        argumentLoggedInMobileNumber: mobileNo,
                        argumentMobileNumber: mobileNoController.text,
                        argumentMemberType: memberType
                      });
                    }
                  }
                })
              : Container(),
        ]));
  }

  void _validationRetailerCode(BuildContext context) {
    if (retailerCodeController.text.isEmpty) {
      AppUtil.showSnackBar(context, errorEnterRetailerCode);
    } else {
      setState(() {
        isMobileNo = true;
      });
    }
  }

  void _validation(BuildContext context) {
    if (mobileNoController.text.isEmpty) {
      AppUtil.showSnackBar(context, errorEnterMobileNumber);
    } else if (mobileNoController.text.length != 10) {
      AppUtil.showSnackBar(context, errorEnterValidMobileNumber);
    } else if (isOtp == true && otpController.text.isEmpty) {
      AppUtil.showSnackBar(context, errorEnterOtp);
    } else if (isOtp == true && otpController.text.length != 6) {
      AppUtil.showSnackBar(context, errorEnterValidOtp);
    } else {
      _retailerMobileStatusApi(context);
    }
  }

  void _retailerMobileStatusApi(BuildContext context) {
    var requestModel = RetailerMobileStatusRequestModel()
      ..token = token
      ..userMobileNo = mobileNo
      ..retailerMobileNo = mobileNoController.text
      ..retailerCode = retailerCodeController.text
      ..oTP = otpController.text
      ..flag = otpController.text.isNotEmpty ? requestFlagV : requestFlagB;

    retailerBloc.retailerMobileStatusApi(requestModel, context);
  }

  void _resendOtp(BuildContext context) {
    var requestModel = RetailerMobileStatusRequestModel()
      ..token = token
      ..userMobileNo = mobileNo
      ..retailerMobileNo = mobileNoController.text
      ..retailerCode = retailerCodeController.text
      ..oTP = ""
      ..flag = requestFlagR;

    retailerBloc.retailerMobileStatusApi(requestModel, context);
  }
}
