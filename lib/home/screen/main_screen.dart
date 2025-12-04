import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:curved_labeled_navigation_bar/curved_navigation_bar.dart';
import 'package:curved_labeled_navigation_bar/curved_navigation_bar_item.dart';
import 'package:humdard/generated/assets.dart';
import 'package:humdard/home/screen/home_screen.dart';
import 'package:humdard/home/screen/manager_home_screen.dart'; // 👈 Added
import 'package:humdard/profile/screen/profile_screen.dart';
import 'package:humdard/support/screen/support_screen.dart';
import 'package:humdard/utility/style/colors.dart';
import 'package:humdard/utility/style/font.dart';
import 'package:humdard/utility/utils/utils.dart';

class MainScreen extends StatefulWidget {
  final Object? argument;
  const MainScreen({super.key, required this.argument});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  var scaffoldKey = GlobalKey<ScaffoldState>();
  var pageIndex = 0;

  late String userId;
  late String name;
  late String mobileNo;
  late String memberType;

  List<Widget> children = [];

  @override
  void initState() {
    super.initState();
    final encodedJson = json.encode(widget.argument);
    final data = json.decode(encodedJson);

    userId = data[argumentUserId];
    name = data[argumentMemberName];
    mobileNo = data[argumentLoggedInMobileNumber];
    memberType = data[argumentMemberType];

    // ✅ Select home screen based on MemberType
    Widget homeWidget;
    if (memberType == "Area Sales Manager" || memberType == "Regional Sales Manager" || memberType == "Central Head") {
      homeWidget = ManagerHomeScreen(
        argument: {
          argumentUserId: userId,
          argumentMemberName: name,
          argumentLoggedInMobileNumber: mobileNo,
          argumentMemberType: memberType
        },
      );
    } else {
      homeWidget = HomeScreen(
        argument: {
          argumentUserId: userId,
          argumentMemberName: name,
          argumentLoggedInMobileNumber: mobileNo,
          argumentMemberType: memberType
        },
      );
    }

    // ✅ Build tab navigation
    children = [
      homeWidget,
      ProfileScreen(
        isVisible: false,
        argument: {
          argumentUserId: userId,
          argumentMemberName: name,
          argumentLoggedInMobileNumber: mobileNo,
          argumentMemberType: memberType
        },
      ),
      SupportScreen(
        isVisible: false,
        argument: {
          argumentUserId: userId,
          argumentMemberName: name,
          argumentLoggedInMobileNumber: mobileNo,
          argumentMemberType: memberType
        },
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      bottomNavigationBar: SafeArea(
        child: CurvedNavigationBar(
          index: 0,
          height: 60.0,
          items: [
            CurvedNavigationBarItem(
              child: Image.asset(
                Assets.assetsIcHome,
                height: 24,
                width: 24,
                color: kColorCodeFFFFFF,
              ),
              label: hintHome,
              labelStyle: headLine5TextStyleFontSize12(kColorCodeFFFFFF),
            ),
            CurvedNavigationBarItem(
              child: Image.asset(
                Assets.assetsIcProfile,
                height: 24,
                width: 24,
                color: kColorCodeFFFFFF,
              ),
              label: hintProfile,
              labelStyle: headLine5TextStyleFontSize12(kColorCodeFFFFFF),
            ),
            CurvedNavigationBarItem(
              child: Image.asset(
                Assets.assetsIcSupport,
                height: 24,
                width: 24,
                color: kColorCodeFFFFFF,
              ),
              label: hintAboutProgram,
              labelStyle: headLine5TextStyleFontSize12(kColorCodeFFFFFF),
            ),
          ],
          color: kColorCodeCB070B,
          buttonBackgroundColor: kColorCodeCB070B,
          backgroundColor: kColorCodeFFFFFF,
          animationCurve: Curves.easeInOut,
          animationDuration: const Duration(milliseconds: 400),
          onTap: (index) {
            setState(() {
              pageIndex = index;
            });
          },
          letIndexChange: (index) => true,
        ),
      ),
      body: children[pageIndex],
    );
  }
}
