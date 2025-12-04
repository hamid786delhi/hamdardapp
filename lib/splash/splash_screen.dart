import 'dart:async';

import 'package:flutter/material.dart';
import 'package:humdard/generated/assets.dart';
import 'package:humdard/manager/manager_preference.dart';
import 'package:humdard/utility/utils/utils.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  var scaffoldKey = GlobalKey<ScaffoldState>();
  var preferenceManager = PreferenceManager.getInstance();
  var splashDelay = 3;
  var isLogin = false;
  var userId = "";
  var name = "";
  var mobileNo = "";
  var memberType = "";
  var profileImage = "";

  @override
  void initState() {
    _loadData();
    super.initState();
  }

  Future<void> _loadData() async {
    userId = await preferenceManager.getUserId();
    name = await preferenceManager.getMemberName();
    mobileNo = await preferenceManager.getMobileNumber();
    memberType = await preferenceManager.getMemberType();
    profileImage = await preferenceManager.getProfileImage();

    _checkLoggedIn();
  }

  void _checkLoggedIn() {
    preferenceManager.isLogin().then((status) {
      if (status == true) {
        setState(() {
          isLogin = status;
        });
      } else {
        setState(() {
          isLogin = false;
        });
      }
    });

    loadWidget(context);
  }

  loadWidget(BuildContext context) {
    var duration = Duration(seconds: splashDelay);
    return Timer(duration, () => homeOrLog(context));
  }

  homeOrLog(BuildContext context) {
    if (isLogin) {
      if (!mounted) return;
      NavigationUtil.intentPushReplacementNamedWithData(
          context, routeMainScreen, <String, String>{
        argumentUserId: userId,
        argumentMemberName: name,
        argumentLoggedInMobileNumber: mobileNo,
        argumentMemberType: memberType,
        argumentProfileImage: profileImage
      });
    } else {
      return NavigationUtil.intentPushReplacementNamed(
          context, routeLoginScreen);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        key: scaffoldKey, body: Image.asset(Assets.assetsIcSplashLogo));
  }
}
