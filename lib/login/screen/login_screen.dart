import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:humdard/generated/assets.dart';
import 'package:humdard/login/bloc/auth_bloc.dart';
import 'package:humdard/login/bloc/auth_state.dart';
import 'package:humdard/login/model/login_request_model.dart';
import 'package:humdard/utility/style/styles.dart';
import 'package:humdard/utility/utils/utils.dart';
import 'package:humdard/utility/widget/widgets.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  var scaffoldKey = GlobalKey<ScaffoldState>();
  var mobileNumberController = TextEditingController();
  late AuthBloc authBloc;

  @override
  void initState() {
    authBloc = BlocProvider.of(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      body: _loginView(context),
    );
  }

  Widget _loginView(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Image.asset(Assets.assetsIcSplashLogo),
          Container(
            alignment: Alignment.center,
            margin: EdgeInsets.symmetric(
                horizontal: getScreenWidth(context) * 0.10,
                vertical: getScreenHeight(context) * 0.05),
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
                      FilteringTextInputFormatter.deny(RegExp(r'^0+')),
                    ],
                    hintText: hintMobileNumber,
                    isEnable: true,
                    isLength: 10,
                    maxLine: 1,
                    isPrefix: true,
                    icon: Icons.person,
                    fieldController: mobileNumberController,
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
                    if (state.responseModel.errorCode == api11Response) {
                      NavigationUtil.intentPushNamedWithData(
                          context, routeOtpScreen, <String, String>{
                        argumentMobileNumber: mobileNumberController.text
                      });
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
    if (mobileNumberController.text.isEmpty) {
      AppUtil.showSnackBar(context, errorEnterMobileNumber);
    } else if (mobileNumberController.text.length != 10) {
      AppUtil.showSnackBar(context, errorEnterValidMobileNumber);
    } else {
      loginApi(context);
    }
  }

  Future<void> loginApi(BuildContext context) async {
    var requestModel = LoginRequestModel();
    var deviceId = await AppUtil().getDeviceInfo();
    var ipAddress = await AppUtil().getLocalIPAddress();
    requestModel.token = token;
    requestModel.mobileNo = mobileNumberController.text;
    requestModel.password = "";
    requestModel.oTP = "";
    requestModel.oSType = AppUtil().getDeviceType();
    requestModel.iPAddress = ipAddress;
    requestModel.deviceId = deviceId;
    requestModel.fCMToken = "8876887";
    requestModel.flag = requestFlagB;
    if (!context.mounted) return;
    authBloc.loginApi(requestModel, context);
  }
}
