import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:humdard/utility/style/styles.dart';

class InputField extends StatefulWidget {

  final double height;
  final double width;
  final List<TextInputFormatter> inputFormatter;
  final String hintText;
  final bool isEnable;
  final int isLength;
  final int maxLine;
  final bool isPrefix;
  final IconData icon;
  final TextEditingController? fieldController;
  final TextInputAction textInputAction;
  final TextInputType textInputType;
  final TextCapitalization textCapitalization;
  const InputField(
      {super.key,
        required this.height,
        required this.width,
        required this.inputFormatter,
        required this.hintText,
        required this.isEnable,
        required this.isLength,
        required this.maxLine,
        required this.isPrefix,
        required this.icon,
        required this.fieldController,
        required this.textInputAction,
        required this.textInputType,
        required this.textCapitalization
      });

  @override
  State<InputField> createState() => _InputFieldState();
}

class _InputFieldState extends State<InputField> {

  @override
  Widget build(BuildContext context) {
    OutlineInputBorder border = OutlineInputBorder(
        borderRadius: BorderRadius.circular(10.0),
        borderSide: const BorderSide(color: kColorCodeD8D8D8, width: 1));

    return Container(
      height: widget.height,
      width: widget.width,
      alignment: Alignment.center,
      child: TextFormField(
        textAlign: TextAlign.start,
        controller: widget.fieldController,
        textInputAction: widget.textInputAction,
        style: headLine3TextStyleFontSize14(kColorCode000000),
        cursorColor: kColorCode000000,
        textCapitalization: widget.textCapitalization,
        inputFormatters: widget.inputFormatter,
        maxLength: widget.isLength,
        keyboardType: widget.textInputType,
        enabled: widget.isEnable,
        maxLines: widget.maxLine,
        decoration: InputDecoration(
            prefixIcon: widget.isPrefix
                ? Container(
                color: kColorCodeCB070B,
                child: IconButton(
                    onPressed: (){},
                    icon: Icon(
                      widget.icon,
                      color: kColorCodeFFFFFF,
                      size: 25,
                    )))
                : Container(),
            isDense: true,
            filled: true,
            fillColor: kColorCodeFFFFFF,
            contentPadding: const EdgeInsets.fromLTRB(40, 15, 50, 15),
            alignLabelWithHint: true,
            labelText: widget.hintText,
            hintText: widget.hintText,
            border: border,
            enabledBorder: border,
            focusedBorder: border,
            disabledBorder: border,
            counterText: "",
            hintMaxLines: 1,
            hintStyle: headLine3TextStyleFontSize14(kColorCode000000),
            labelStyle: headLine3TextStyleFontSize14(kColorCode000000)),
      ),
    );
  }
}

