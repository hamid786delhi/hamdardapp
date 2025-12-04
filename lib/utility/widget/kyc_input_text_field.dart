import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:humdard/utility/style/styles.dart';

typedef OnTextChangeCallback = void Function(String value);

class KycTextInputField extends StatelessWidget {
  final double height;
  final double width;
  final List<TextInputFormatter> inputFormatter;
  final String hintText;
  final bool isPassword;
  final bool? isEnable;
  final int isLength;
  final int maxLine;
  final TextInputType textInputType;
  final TextEditingController? fieldController;
  final TextInputAction textInputAction;
  final TextCapitalization textCapitalization;
  final int initialSet;
  final OnTextChangeCallback onChangeCallback;

  const KycTextInputField(
      {super.key,
      required this.height,
      required this.width,
      required this.inputFormatter,
      required this.hintText,
      required this.isPassword,
      required this.isEnable,
      required this.isLength,
      required this.maxLine,
      required this.textInputType,
      required this.fieldController,
      required this.textInputAction,
      required this.textCapitalization,
      required this.initialSet,
      required this.onChangeCallback});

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
            obscureText: false,
            inputFormatters: inputFormatter,
            maxLength: isLength,
            keyboardType: textInputType,
            enabled: isEnable ?? true,
            maxLines: maxLine,
            decoration: InputDecoration(
                isDense: true,
                fillColor: kColorCodeFFFFFF,
                filled: true,
                suffixIcon: initialSet == 1
                    ? const Padding(
                        padding: EdgeInsets.all(10.0),
                        child: SizedBox(
                            height: 2,
                            width: 2,
                            child:
                                Icon(Icons.verified, color: kColorCodeFAA0A0)),
                      )
                    : initialSet == 2
                        ? const Padding(
                            padding: EdgeInsets.all(10.0),
                            child: SizedBox(
                                height: 2,
                                width: 2,
                                child:
                                    Icon(Icons.close, color: kColorCodeCB070B)),
                          )
                        : const Padding(
                            padding: EdgeInsets.all(10.0),
                            child: SizedBox(
                              height: 2,
                              width: 2,
                            )),
                contentPadding: const EdgeInsets.fromLTRB(15, 15, 15, 15),
                alignLabelWithHint: true,
                counterText: "",
                hintMaxLines: 1,
                hintText: hintText,
                hintStyle: headLine4TextStyleFontSize14(kColorCode000000)),
            onChanged: (value) {
              onChangeCallback(value);
            }));
  }
}
