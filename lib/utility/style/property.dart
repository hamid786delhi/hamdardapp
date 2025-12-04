import 'package:flutter/material.dart';
import 'package:humdard/utility/style/colors.dart';
import 'package:humdard/utility/style/font.dart';

  ShapeBorder cardShapeBorder =
      RoundedRectangleBorder(borderRadius: BorderRadius.circular(4.0));
  BorderRadius textFieldBorderRadius = BorderRadius.circular(10.0);
  BorderRadius labelBorderRadius = BorderRadius.circular(12.0);
  BorderRadius bottomSheetBorderRadius = const BorderRadius.only(
      topRight: Radius.circular(14.0), topLeft: Radius.circular(14.0));

  //FONT SIZE
  double fontSize35 = 35.0;
  double fontSize22 = 22.0;
  double fontSize20 = 20.0;
  double fontSize18 = 18.0;
  double fontSize17 = 17.0;
  double fontSize16 = 16.0;
  double fontSize15 = 15.0;
  double fontSize14 = 14.0;
  double fontSize13 = 13.0;
  double fontSize12 = 12.0;
  double fontSize10 = 10.0;


  double fontHeight = 1.3;


ButtonStyle kBlackBackGroundTextColorWhite14_500 = ElevatedButton.styleFrom(
  textStyle: headLine5TextStyleFontSize14(kColorCode000000),
  side: const BorderSide(width: 1, color: kColorCode000000),
  foregroundColor: kColorCodeFFFFFF,
  backgroundColor: kColorCode000000,
  shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(
        15,
      )),
);