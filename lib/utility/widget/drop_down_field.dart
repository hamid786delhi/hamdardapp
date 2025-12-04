import 'package:flutter/material.dart';
import 'package:humdard/utility/style/styles.dart';
import 'package:humdard/utility/utils/utils.dart';

typedef OnSelectTextChange = void Function(String value);

class DropDownField extends StatelessWidget {
  final String hintText;
  final String assets;
  final TextEditingController fieldController;
  final VoidCallback onTap;

  const DropDownField({
    super.key,
    required this.hintText,
    required this.assets,
    required this.fieldController,
    required this.onTap
  });

  @override
  Widget build(BuildContext context) {

    return Container(
      width: getScreenWidth(context),
      height: getScreenHeight(context) * 0.08,
      alignment: Alignment.center,
      child: GestureDetector(
        onTap: onTap,
        child: TextField(
          textAlign: TextAlign.start,
          controller: fieldController,
          style: headLine3TextStyleFontSize14(kColorCode000000),
          cursorColor: kColorCode000000,
          enabled: false,
          decoration: InputDecoration(
              isDense: true,
              fillColor: kColorCodeFFFFFF,
              filled: true,
              contentPadding: const EdgeInsets.fromLTRB(15, 10, 15, 10),
              alignLabelWithHint: true,
              suffixIcon: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Image.asset(assets, height: 5, width: 5),
              ),
              counterText: "",
              hintMaxLines: 1,
              labelText: hintText,
              labelStyle: headLine3TextStyleFontSize14(kColorCode000000)),
        )
      ),
    );
  }
}
