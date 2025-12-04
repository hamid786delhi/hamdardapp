import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:humdard/utility/style/styles.dart';
import 'package:humdard/utility/utils/utils.dart';

typedef OnSelectDatePick = void Function(String);

class BottomDatePick<T> {
  @required
  BuildContext context;
  OnSelectDatePick onSelectCallback;
  bool isDobDate;
  bool isDateFormatChange;
  String date;

  BottomDatePick(this.context,
      {required this.onSelectCallback,
      required this.isDobDate,
      required this.isDateFormatChange,
      required this.date});

  Future show() {
    DateTime dateTime = DateTime.now();
    var value = '';
    return showModalBottomSheet(
        context: context,
        builder: (BuildContext context) {
          return Container(
            height: getScreenHeight(context),
            color: kColorCodeFFFFFF,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    CupertinoButton(
                      child: Text(
                        hintCancel,
                        style: headLine4TextStyleFontSize16(kColorCode000000),
                      ),
                      onPressed: () {
                        NavigationUtil.intentPop(context);
                      },
                    ),
                    CupertinoButton(
                      child: Text(
                        hintDone,
                        style: headLine4TextStyleFontSize16(kColorCode000000),
                      ),
                      onPressed: () {
                        if (isDateFormatChange) {
                          if (value == '') {
                            value = DateFormat(ddMmm).format(dateTime);
                            onSelectCallback(value);
                          } else {
                            onSelectCallback(value);
                          }
                        } else {
                          if (value == '') {
                            value = DateFormat(ddMmmYyyy).format(dateTime);
                            onSelectCallback(value);
                          } else {
                            onSelectCallback(value);
                          }
                        }

                        NavigationUtil.intentPop(context);
                      },
                    ),
                  ],
                ),
                SizedBox(
                  height: 180,
                  child: CupertinoDatePicker(
                      minimumYear: 1950,
                      maximumYear: DateTime.now().year,
                      maximumDate: dateTime,
                      initialDateTime: isDateFormatChange
                          ? date == ""
                              ? dateTime
                              : DateFormat(ddMmm).parse(date)
                          : date == ""
                              ? dateTime
                              : DateFormat(ddMmmYyyy).parse(date),
                      mode: CupertinoDatePickerMode.date,
                      onDateTimeChanged: (dateTime) {
                        if (isDateFormatChange) {
                          value = DateFormat(ddMmm).format(dateTime);
                        } else {
                          if (isDobDate) {
                            value = DateFormat(ddMmmYyyy).format(dateTime);
                          } else {
                            value = DateFormat(ddMmmYyyy).format(dateTime);
                          }
                        }

                        onSelectCallback(value);
                      }),
                )
              ],
            ),
          );
        });
  }
}
