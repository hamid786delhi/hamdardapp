import 'package:flutter/material.dart';

getScreenHeight(BuildContext context) => MediaQuery.of(context).size.height;

getScreenWidth(BuildContext context) => MediaQuery.of(context).size.width;


Widget get getHeightSpace_2 => const SizedBox(height: 2);
Widget get getHeightSpace_5 => const SizedBox(height: 5);
Widget get getHeightSpace_10 => const SizedBox(height: 10);
Widget get getHeightSpace_15 => const SizedBox(height: 15);
Widget get getHeightSpace_20 => const SizedBox(height: 20);
Widget get getHeightSpace_30 => const SizedBox(height: 30);
Widget get getHeightSpace_40 => const SizedBox(height: 40);
Widget get getHeightSpace_50 => const SizedBox(height: 50);

Widget get getWidthSpace_2 => const SizedBox(width: 2);
Widget get getWidthSpace_5 => const SizedBox(width: 5);
Widget get getWidthSpace_10 => const SizedBox(width: 10);
Widget get getWidthSpace_15 => const SizedBox(width: 15);