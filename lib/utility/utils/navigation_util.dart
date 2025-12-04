import 'package:flutter/material.dart';

class NavigationUtil {
  static intentPushNamed(BuildContext context, String nameRouted) {
    Navigator.pushNamed(context, nameRouted);
  }

  static intentPushReplacementNamed(BuildContext context, String nameRouted) {
    Navigator.pushReplacementNamed(
      context,
      nameRouted,
    );
  }

  static intentPopUntil(BuildContext context , String nameRouted){
    Navigator.popUntil(context, (route) => false);

  }
  static intentPopAndPushed(BuildContext context, String nameRouted) {
    Navigator.popAndPushNamed(context, nameRouted);
  }

  static intentPushNamedAndRemoveUntil(
      BuildContext context, String nameRouted) {
    Navigator.pushNamedAndRemoveUntil(
      context,
      nameRouted,
      (route) => false,
    );
  }

  static intentPushNamedAndRemoveUntilWithData(
      BuildContext context, String nameRouted, Object argumentClass) {
    Navigator.pushNamedAndRemoveUntil(context, nameRouted, (route) => false,
        arguments: argumentClass);
  }

  static intentPushNamedWithData(
      BuildContext context, String nameRouted, Object argumentClass) {
    Navigator.pushNamed(context, nameRouted, arguments: argumentClass);
  }

  static intentPushReplacementNamedWithData(
      BuildContext context, String nameRouted, Object argumentClass) {
    Navigator.pushReplacementNamed(context, nameRouted,
        arguments: argumentClass);
  }

  static intentPopAndPushedWithData(
      BuildContext context, String nameRouted, Object argumentClass) {
    Navigator.popAndPushNamed(context, nameRouted, arguments: argumentClass);
  }

  static intentPop(BuildContext context){
    Navigator.pop(context);
  }

  void hideKeyBoard() {
    FocusManager.instance.primaryFocus?.unfocus();
  }
}
