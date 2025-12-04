import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:humdard/generated/assets.dart';
import 'package:humdard/login/bloc/auth_bloc.dart';
import 'package:humdard/login/bloc/auth_state.dart';
import 'package:humdard/login/model/login_request_model.dart';
import 'package:humdard/login/model/login_response_model.dart';
import 'package:humdard/manager/manager_preference.dart';
import 'package:humdard/utility/style/styles.dart';
import 'package:humdard/utility/utils/utils.dart';
import 'package:humdard/utility/widget/widgets.dart';

class OtpScreen extends StatefulWidget {
  final Object? argument;
  const OtpScreen({super.key, required this.argument});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  var scaffoldKey = GlobalKey<ScaffoldState>();
  var preferenceManager = PreferenceManager.getInstance();
  var otpController = TextEditingController();
  late AuthBloc authBloc;

  var mobileNo = "";
  @override
  void initState() {
    authBloc = BlocProvider.of(context);
    var encodedJson = json.encode(widget.argument);
    var data = json.decode(encodedJson);
    super.initState();

    setState(() {
      mobileNo = data[argumentMobileNumber];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(key: scaffoldKey, body: _otpView(context));
  }

  Widget _otpView(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Image.asset(Assets.assetsIcSplashLogo),
          Container(
            alignment: Alignment.center,
            margin: EdgeInsets.symmetric(
                horizontal: getScreenWidth(context) * 0.10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(hintSignIn.toUpperCase(),
                    style: headLine6TextStyleFontSize14(kColorCode000000)),
                getHeightSpace_30,
                InputField(
                    height: getScreenHeight(context) * 0.06,
                    width: getScreenWidth(context),
                    inputFormatter: [
                      FilteringTextInputFormatter.allow(RegExp("[0-9]")),
                      FilteringTextInputFormatter.deny(
                        RegExp(r'^0+'),
                      ),
                    ],
                    hintText: hintEnterOtp,
                    isEnable: true,
                    isLength: 6,
                    maxLine: 1,
                    isPrefix: true,
                    icon: Icons.mail_outline,
                    fieldController: otpController,
                    textInputAction: TextInputAction.done,
                    textInputType: TextInputType.number,
                    textCapitalization: TextCapitalization.sentences),
                getHeightSpace_50,
                BlocConsumer<AuthBloc, AuthState>(builder: (context, state) {
                  if (state is LoginResponse) {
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
                  } else if (state is LoginResponse) {
                    AppUtil().dismissProgressbar();
                    if (state.responseModel.errorCode == api1Response) {
                      updatePreferenceData(state.responseModel);
                    }
                  }
                }),
                getHeightSpace_50,
                getHeightSpace_50,
                RichText(
                  text: TextSpan(
                      text: hintPoweredBy,
                      style: headLine4TextStyleFontSize14(kColorCode000000),
                      children: <TextSpan>[
                        TextSpan(
                            text: hintXAPA,
                            style:
                                headLine7TextStyleFontSize14(kColorCode000000))
                      ]),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _validation(BuildContext context) {
    if (otpController.text.isEmpty) {
      AppUtil.showSnackBar(context, errorEnterOtp);
    } else if (otpController.text.length != 6) {
      AppUtil.showSnackBar(context, errorEnterValidOtp);
    } else {
      loginApi(context);
    }
  }

  Future<void> loginApi(BuildContext context) async {
    var requestModel = LoginRequestModel();
    var deviceId = await AppUtil().getDeviceInfo();
    var ipAddress = await AppUtil().getLocalIPAddress();

    requestModel.token = token;
    requestModel.mobileNo = mobileNo;
    requestModel.password = "";
    requestModel.oTP = otpController.text;
    requestModel.oSType = AppUtil().getDeviceType();
    requestModel.iPAddress = ipAddress;
    requestModel.deviceId = deviceId;
    requestModel.fCMToken = "8876887";
    requestModel.flag = requestFlagB;
    if (!context.mounted) return;
    authBloc.loginApi(requestModel, context);
  }

  Future<void> updatePreferenceData(LoginResponseModel responseModel) async {
    var response = responseModel.response?.elementAt(0);

    if (response != null) {
      await preferenceManager.setUserId(response.userId.toString());
      await preferenceManager.setMemberName(response.name.toString());
      await preferenceManager.setMobileNumber(response.mobileNo.toString());
      await preferenceManager.setMemberType(response.memberType.toString());
      await preferenceManager.setProfileImage(response.profileImage.toString());
      await preferenceManager.setIsLogin(true);

      if (!mounted) return;
      NavigationUtil.intentPushReplacementNamedWithData(
          context, routeMainScreen, {
        argumentUserId: response.userId,
        argumentMemberName: response.name,
        argumentLoggedInMobileNumber: response.mobileNo,
        argumentMemberType: response.memberType,
        argumentProfileImage: response.profileImage,
      });
    }
  }
}
