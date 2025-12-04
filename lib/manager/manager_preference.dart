import 'package:humdard/utility/utils/utils.dart';

import 'package:shared_preferences/shared_preferences.dart';

class PreferenceManager {
  static PreferenceManager? _instance;

  PreferenceManager._();

  factory PreferenceManager.getInstance() {
    _instance ??= PreferenceManager._();
    return _instance!;
  }

  Future<String> getUserId() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(keyUserId) ?? "";
  }

  Future<bool> setUserId(String userId) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return await prefs.setString(keyUserId, userId);
  }

  Future<String> getMemberName() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(keyMemberName) ?? "";
  }

  Future<bool> setMemberName(String memberName) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return await prefs.setString(keyMemberName, memberName);
  }

  Future<String> getMobileNumber() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(keyMobileNumber) ?? "";
  }

  Future<bool> setMobileNumber(String mobileNumber) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return await prefs.setString(keyMobileNumber, mobileNumber);
  }


  Future<String> getMemberType() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(keyMemberType) ?? "";
  }

  Future<bool> setMemberType(String memberType) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return await prefs.setString(keyMemberType, memberType);
  }


  Future<String> getProfileImage() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(keyProfileImage) ?? "";
  }

  Future<bool> setProfileImage(String profile) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return await prefs.setString(keyProfileImage, profile);
  }
  Future<bool> isLogin() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool(keyUserIsLogin) ?? false;
  }

  Future<bool> setIsLogin(bool value) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return await prefs.setBool(keyUserIsLogin, value);
  }


  Future<bool> clearPreference() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.clear();
  }
}
