import 'package:flutter/material.dart';
import 'package:humdard/utility/style/styles.dart';

class CalendarContainer extends StatelessWidget {
  final VoidCallback onClick;
  final String hint;
  final TextEditingController fieldController;

  const CalendarContainer(
      {super.key,
      required this.onClick,
      required this.hint,
      required this.fieldController});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onClick,
      child: Row(
        children: [
          SizedBox(
            height: 35,
            width: 100,
            child: TextFormField(
              textAlign: TextAlign.center,
              controller: fieldController,
              style: headLine4TextStyleFontSize13(kColorCode000000),
              cursorColor: Colors.white,
              textCapitalization: TextCapitalization.sentences,
              enabled: false,
              readOnly: false,
              onFieldSubmitted: (value){
                fieldController.text = value;
              },
              decoration: InputDecoration(
                  isDense: true,
                  contentPadding: const EdgeInsets.fromLTRB(5, 15, 5, 0),
                  border: const OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(0))
                  ),
                  counterText: '',
                  hintMaxLines: 1,
                  hintText: hint,
                  hintStyle: headLine5TextStyleFontSize15(kColorCode000000)),
            ),
          ),

          const SizedBox(width: 2),
          Image.asset("Assets.imagesIcCalendar", height: 30,width: 30),
        ],
      ),
    );
  }
}
