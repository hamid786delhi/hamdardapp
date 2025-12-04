import 'package:humdard/utility/style/styles.dart';
import 'package:humdard/utility/utils/screen_util.dart';
import 'package:flutter/material.dart';

class TabItem extends StatelessWidget {
  final String assetImage;
  final String count;
  final String text;
  final String title;
  final bool isCircle;
  final VoidCallback onTap;

  const TabItem(
      {super.key,
      required this.assetImage,
      required this.count,
      required this.text,
      required this.title,
      required this.isCircle,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return isCircle
        ? Container(
            height: getScreenHeight(context) * 0.14,
            width: getScreenWidth(context) * 0.30,
            decoration:
                kBorderColorDecoration_15(kColorCodeFFFFFF, kColorCodeFAA0A0),
            child: GestureDetector(
              onTap: onTap,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                      onTap: onTap,
                      child: Image.asset(assetImage, height: 30, width: 30)),
                  getHeightSpace_10,
                  Text(text.toUpperCase(),
                      style: headLine7TextStyleFontSize10(kColorCode000000),
                      textAlign: TextAlign.center),
                ],
              ),
            ),
          )
        : GestureDetector(
            onTap: onTap,
            child: Container(
              height: getScreenHeight(context) * 0.14,
              width: getScreenWidth(context) * 0.30,
              decoration: BoxDecoration(
                  gradient:
                      kLinearGradientColor(kColorCodeCB070B, kColorCodeE34234)),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(count,
                      style: headLine3TextStyleFontSize35(kColorCodeFFFFFF),
                      textAlign: TextAlign.center),
                  getHeightSpace_2,
                  Text(text.toUpperCase(),
                      style: headLine7TextStyleFontSize10(kColorCodeFFFFFF),
                      textAlign: TextAlign.center),
                  getHeightSpace_5,
                  Text(title,
                      style: headLine3TextStyleFontSize10(kColorCodeFFFFFF),
                      textAlign: TextAlign.center),
                ],
              ),
            ),
          );
  }
}
