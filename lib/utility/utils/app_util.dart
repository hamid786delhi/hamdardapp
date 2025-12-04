import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:humdard/generated/assets.dart';
import 'package:humdard/utility/style/styles.dart';
import 'package:humdard/utility/utils/utils.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class AppUtil {
  static showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(message,
            textAlign: TextAlign.center,
            style: headLine4TextStyleFontSize16(kColorCodeFFFFFF)),
        duration: const Duration(seconds: 2),
        backgroundColor: kColorCodeCB070B,
        behavior: SnackBarBehavior.floating,
        elevation: 1.0,
        margin:
            EdgeInsets.symmetric(horizontal: getScreenWidth(context) * 0.04),
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0))));
  }

  void showProgressbar({String status = 'Processing...'}) {
    EasyLoading.instance
      ..displayDuration = const Duration(milliseconds: 2000)
      ..indicatorType = EasyLoadingIndicatorType.fadingCircle
      ..loadingStyle = EasyLoadingStyle.dark
      ..indicatorSize = 45.0
      ..radius = 10.0
      ..progressColor = Colors.yellow
      ..backgroundColor = Colors.green
      ..indicatorColor = Colors.yellow
      ..textColor = Colors.yellow
      ..maskColor = Colors.blue.withOpacity(0.5)
      ..userInteractions = true
      ..dismissOnTap = false;
    EasyLoading.show(status: status);
  }

  void dismissProgressbar() {
    EasyLoading.dismiss();
  }

  // DEVICE TYPE
  String getDeviceType() {
    if (Platform.isAndroid) {
      return typeAndroid;
    } else if (Platform.isIOS) {
      return typeIos;
    } else if (Platform.isMacOS) {
      return typeMac;
    } else if (Platform.isLinux) {
      return typeLinux;
    } else if (Platform.isWindows) {
      return typeWindow;
    }
    return "";
  }

  Future<void> launchInBrowser(Uri url) async {
    if (!await launchUrl(
      url,
      mode: LaunchMode.externalApplication,
    )) {
      throw 'Could not launch $url';
    }
  }

  String enforceLineCount(String text, int lines) {
    String nextLineCharacters = "";
    for (int index = 0; index < (lines - 1); index++) {
      nextLineCharacters += "\n";
    }
    return text + nextLineCharacters;
  }

  // DEVICE INFO
  Future<String?> getDeviceInfo() async {
    var deviceInfo = DeviceInfoPlugin();
    if (Platform.isIOS) {
      var iosDeviceInfo = await deviceInfo.iosInfo;
      return iosDeviceInfo.identifierForVendor; // Unique ID IOS
    } else if (Platform.isAndroid) {
      var androidDeviceInfo = await deviceInfo.androidInfo;
      return androidDeviceInfo.id; // Unique ID ANDROID
    } else {
      return "";
    }
  }

  // VIDEO ID
  String getVideoID(String url) {
    url = url.replaceAll("https://www.youtube.com/watch?v=", "");
    url = url.replaceAll("https://m.youtube.com/watch?v=", "");
    return url;
  }

  // APP VERSION
  Future<String> getAppVersion() async {
    var packageInfo = await PackageInfo.fromPlatform();
    return packageInfo.version;
  }

  // BUILD NUMBER
  Future<String> getAppBuildNumber() async {
    var packageInfo = await PackageInfo.fromPlatform();
    return packageInfo.buildNumber;
  }

  // PACKAGE NAME
  Future<String> getPackage() async {
    var packageInfo = await PackageInfo.fromPlatform();
    return packageInfo.packageName;
  }

  PreferredSize getAppBarView(
          BuildContext context, String title, bool isVisible) =>
      PreferredSize(
          preferredSize: const Size.fromHeight(150),
          child: AppBar(
              iconTheme: const IconThemeData(color: Colors.white),
              titleSpacing: 0,
              automaticallyImplyLeading: isVisible,
              title: Text(title,
                  style: headLine7TextStyleFontSize18(kColorCodeFFFFFF)),
              flexibleSpace: Container(
                  decoration: const BoxDecoration(
                      image: DecorationImage(
                          fit: BoxFit.cover,
                          image: AssetImage(Assets.assetsIcInsideHeader))))));

  Future<String?> getLocalIPAddress() async {
    for (var interface in await NetworkInterface.list()) {
      for (var ipAddress in interface.addresses) {
        if (ipAddress.type == InternetAddressType.IPv4) {
          return ipAddress.address;
        }
      }
    }
    return null;
  }
}
