import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:humdard/utility/style/styles.dart';


class InputTextField extends StatelessWidget {
  final List<TextInputFormatter> inputFormatter;
  final double height;
  final double width;
  final String hintText;
  final bool isEnable;
  final int isLength;
  final int maxLine;
  final TextInputType textInputType;
  final TextEditingController? fieldController;
  final TextCapitalization textCapitalization;
  final TextInputAction textInputAction;
  const InputTextField(
      {super.key,
      required this.height,
      required this.width,
      required this.inputFormatter,
      required this.hintText,
      required this.isEnable,
      required this.isLength,
      required this.maxLine,
      required this.textInputType,
      required this.fieldController,
      required this.textCapitalization,
      required this.textInputAction});

  @override
  Widget build(BuildContext context) {


    return Container(
      height: height,
      width: width,
      alignment: Alignment.center,
      child: TextField(
        textAlign: TextAlign.start,
        controller: fieldController,
        textInputAction: textInputAction,
        style: headLine3TextStyleFontSize14(kColorCode000000),
        cursorColor: kColorCode000000,
        textCapitalization: textCapitalization,
        inputFormatters: inputFormatter,
        maxLength: isLength,
        keyboardType: textInputType,
        enabled: isEnable,
        maxLines: maxLine,
        decoration: InputDecoration(
            isDense: true,
            fillColor: kColorCodeFFFFFF,
            filled: true,
            contentPadding: const EdgeInsets.fromLTRB(15, 10, 15, 10),
            alignLabelWithHint: true,
            counterText: "",
            hintMaxLines: 1,
            labelText: hintText,
            labelStyle: headLine3TextStyleFontSize14(kColorCode000000)),
      ),
    );
  }
}
