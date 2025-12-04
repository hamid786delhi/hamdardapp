import 'package:flutter/material.dart';

// Colors that we use in our app
const kGreyColor = Color(0xFFd5d3cc);
const kTransparentColor = Colors.transparent;
const kGoldColor = Color(0xFFb3833c);

const kColorCode094754 = Color(0xFF094754);
const kColorCode537A89 = Color(0xFF537a89);
const kColorCodeE6F3FF = Color(0xFFe6f3ff);
const kColorCodeFFFFFF = Color(0xFFFFFFFF);
const kColorCode000000 = Color(0xFF000000);
const kColorCodeD8D8D8 = Color(0xFFd8d8d8);
const kColorCodeCB070B = Color(0xFFCB070B);
const kColorCodeE34234 = Color(0xFFE34234);
const kColorCodeFAA0A0 = Color(0xFFFAA0A0);


const kLightGoldColor = Color(0xFFffe48c);
const kDarkBlueColor = Color(0xFF1a295e);
const kDarkBlueColor1 = Color(0xFF021b3a);
const kDarkWhite = Color(0xFFe0e4ed);
const kYellow = Color(0xFFf26624);
const kDarkOrange = Color(0xFFee4036);
const selectedItemColor = kColorCodeFFFFFF;
const unselectedItemColor = Color(0xFFe0e4ed);
const kColorCodeGray = Color(0xFFE0E0E0);
const kColorCodeDADADA = Color(0xFFDADADA);



  kLinearGradientColor(Color color, Color colorBorder) =>   LinearGradient(colors: [ color,  colorBorder]);


final kInnerDecoration = BoxDecoration(
  color: Colors.transparent,
  border: Border.all(color: const Color(0xff633f06),width: 2),
  borderRadius: BorderRadius.circular(32),

);


BoxDecoration kCircleDecoration_20(Color color) {
  return BoxDecoration(
    shape: BoxShape.circle,
    color: color,
  );
}

BoxDecoration kBorderColorDecoration_15(Color color, Color colorBorder) {
  return BoxDecoration(
    borderRadius: BorderRadius.circular(15.0),
    border: Border.all(width: 1, color: colorBorder),
    color: color,
  );
}

BoxDecoration kBorderColorDecoration_10(Color color, Color colorBorder) {
  return BoxDecoration(
    borderRadius: BorderRadius.circular(10.0),
    border: Border.all(width: 1, color: colorBorder),
    color: color,
  );
}

BoxDecoration kLightBoxDecoration = BoxDecoration(
    color: kYellow,
   borderRadius: BorderRadius.circular(5),
);

BoxDecoration kBoxDecoration_2(Color color, Color colorBorder) {
  return BoxDecoration(
      color: color,
      border: Border.all(color: colorBorder, width: 0.2),
      borderRadius: const BorderRadius.all(Radius.circular(2)));
}


BoxDecoration kBorderDecorationTopLeftRight_10(Color color, Color colorBorder) {
  return BoxDecoration(
    borderRadius: const BorderRadius.only(topLeft: Radius.circular(10), topRight: Radius.circular(10)),
    border: Border.all(width: 1, color: colorBorder),
    color: color,
  );
}

BoxDecoration kBorderDecorationBottomLeftRight_10(Color color, Color colorBorder) {
  return BoxDecoration(
    borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(10), bottomRight: Radius.circular(10)),
    border: Border.all(width: 1, color: colorBorder),
    color: color,
  );
}


LinearGradient kColorLeftToRightGradient(Color startColor, Color endColor) {
  return LinearGradient(
    colors: <Color>[startColor, endColor],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );
}

BoxDecoration kColorDecoration(Color color) {
  return BoxDecoration(
    color: color,
  );
}


MaterialColor createMaterialColor(Color color) {
  List strengths = <double>[.05];
  Map<int, Color> swatch = <int, Color>{};
  final int r = color.red, g = color.green, b = color.blue;

  for (int i = 1; i < 10; i++) {
    strengths.add(0.1 * i);
  }
  for (var strength in strengths) {
    final double ds = 0.5 - strength;
    swatch[(strength * 1000).round()] = Color.fromRGBO(
      r + ((ds < 0 ? r : (255 - r)) * ds).round(),
      g + ((ds < 0 ? g : (255 - g)) * ds).round(),
      b + ((ds < 0 ? b : (255 - b)) * ds).round(),
      1,
    );
  }
  return MaterialColor(color.value, swatch);
}