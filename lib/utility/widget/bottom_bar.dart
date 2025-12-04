import 'package:humdard/utility/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:humdard/utility/style/styles.dart';

typedef OnSelectCallback = void Function();

class BottomBar<T> {
  @required
  BuildContext context;
  String heading;
  String title;
  String confirmationTitle;
  OnSelectCallback onSelectCallback;


  BottomBar(this.context,
      {required this.heading,
      this.title = "Select an option",
      required this.confirmationTitle,
      required this.onSelectCallback});

  Future show() {
    return showModalBottomSheet(
        context: context,
        builder: (BuildContext context) {
          return Container(
            height: 249.0,
            color: Colors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 8), // Equal to the space of Divider
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 15, vertical: 4),
                  child: Text(heading, style: headLine7TextStyleFontSize12(kColorCode000000))
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  child: Divider(
                    color: kDarkOrange.withOpacity(0.3),
                  ),
                ),
                const SizedBox(height: 5),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: Text(title, style: headLine7TextStyleFontSize12(kColorCode000000))
                ),
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child:
                      Text(confirmationTitle, style: headLine7TextStyleFontSize12(kColorCode000000))
                ),
                const SizedBox(height: 20),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: <Widget>[
                    CupertinoButton(
                      child: Text(hintYes , style: headLine6TextStyleFontSize16(kColorCodeCB070B)),
                      onPressed: () {
                        Navigator.pop(context);
                         onSelectCallback();
                      },
                    ),
                    CupertinoButton(
                      child:  Text(hintNo , style: headLine6TextStyleFontSize16(kColorCodeCB070B)),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                  ],
                ),
              ],
            ),
          );
        });
  }
}
