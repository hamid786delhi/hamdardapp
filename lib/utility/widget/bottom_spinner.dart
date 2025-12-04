import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:humdard/utility/style/styles.dart';
import 'package:humdard/utility/utils/utils.dart';

typedef OnVoidCallback = void Function(int);

class BottomSpinner<T> {
  @required
  BuildContext context;
  @required
  List<T> dataList;
  int selectedIndex;
  String title;
  OnVoidCallback onSelectCallback;

  BottomSpinner(this.context,
      {required this.dataList,
      this.selectedIndex = 0,
      this.title = "Select an option",
      required this.onSelectCallback});

  Future<dynamic> show() {
    return showModalBottomSheet(
        context: context,
        builder: (BuildContext context) {
          return Container(
            height: getScreenHeight(context),
            color: Colors.white,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                CupertinoButton(
                  child: Text(
                    hintCancel,
                    style: headLine6TextStyleFontSize16(kColorCodeFFFFFF)
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
                Expanded(
                  child: CupertinoPicker(
                    scrollController: FixedExtentScrollController(
                      initialItem: selectedIndex,
                    ),
                    itemExtent: 60,
                    backgroundColor: Colors.white,
                    onSelectedItemChanged: (int index) {
                      selectedIndex = index;
                    },
                    children: dataList.map((data) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        child: Text(
                          "$data",
                          style: headLine6TextStyleFontSize16(kColorCodeFFFFFF),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                CupertinoButton(
                  child: Text(
                    hintDone,
                    style: headLine6TextStyleFontSize16(kColorCodeFFFFFF),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                    onSelectCallback(selectedIndex);
                  },
                ),
              ],
            ),
          );
        });
  }
}
