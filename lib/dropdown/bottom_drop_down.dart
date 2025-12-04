import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:humdard/dropdown/model/city_by_state_region_response_model.dart';
import 'package:humdard/dropdown/model/document_type_response_model.dart';
import 'package:humdard/dropdown/model/firm_type_response_model.dart';
import 'package:humdard/dropdown/model/member_type_response_model.dart';
import 'package:humdard/dropdown/model/payout_slab_response_model.dart';
import 'package:humdard/dropdown/model/region_type_response_model.dart';
import 'package:humdard/dropdown/model/state_by_region_response_model.dart';
import 'package:humdard/dropdown/model/user_type_response_model.dart';
import 'package:humdard/utility/style/styles.dart';
import 'package:humdard/utility/utils/utils.dart';

typedef OnChangeSelectCallback = void Function(
    int index, String id, String name);

class BottomDropDown {
  @required
  BuildContext context;
  int selectedIndex;
  OnChangeSelectCallback onSelectCallback;

  BottomDropDown(this.context,
      {this.selectedIndex = 0, required this.onSelectCallback});

  Future showDocumentPicker(List<DocumentResponse> documentResponse) {
    return showModalBottomSheet(
        context: context,
        builder: (BuildContext context) {
          return Container(
            height: getScreenHeight(context),
            color: kColorCodeFFFFFF,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                CupertinoButton(
                  child: Text(hintCancel,
                      style: headLine4TextStyleFontSize16(kColorCode000000)),
                  onPressed: () {
                    NavigationUtil.intentPop(context);
                  },
                ),
                Expanded(
                  child: CupertinoPicker(
                    scrollController: FixedExtentScrollController(
                      initialItem: selectedIndex,
                    ),
                    itemExtent: 50,
                    useMagnifier: true,
                    magnification: 0.8,
                    backgroundColor: kColorCodeFFFFFF,
                    onSelectedItemChanged: (int index) {
                      selectedIndex = index;
                    },
                    children: List.generate(documentResponse.length, (index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        child: Text(
                          documentResponse[index].typeName ?? "",
                          style: headLine4TextStyleFontSize16(kColorCode000000),
                        ),
                      );
                    }),
                  ),
                ),
                CupertinoButton(
                  child: Text(
                    hintDone,
                    style: headLine4TextStyleFontSize16(kColorCode000000),
                  ),
                  onPressed: () {
                    NavigationUtil.intentPop(context);
                    onSelectCallback(
                        selectedIndex,
                        documentResponse[selectedIndex].id ?? "",
                        documentResponse[selectedIndex].typeName ?? "");
                  },
                ),
              ],
            ),
          );
        });
  }

  Future showSlabPicker(List<SlabResponse> slabResponse) {
    return showModalBottomSheet(
        context: context,
        builder: (BuildContext context) {
          return Container(
            height: getScreenHeight(context),
            color: kColorCodeFFFFFF,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                CupertinoButton(
                  child: Text(hintCancel,
                      style: headLine4TextStyleFontSize16(kColorCode000000)),
                  onPressed: () {
                    NavigationUtil.intentPop(context);
                  },
                ),
                Expanded(
                  child: CupertinoPicker(
                    scrollController: FixedExtentScrollController(
                      initialItem: selectedIndex,
                    ),
                    itemExtent: 50,
                    useMagnifier: true,
                    magnification: 0.8,
                    backgroundColor: kColorCodeFFFFFF,
                    onSelectedItemChanged: (int index) {
                      selectedIndex = index;
                    },
                    children: List.generate(slabResponse.length, (index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        child: Text(
                          slabResponse[index].slabName ?? "",
                          style: headLine4TextStyleFontSize16(kColorCode000000),
                        ),
                      );
                    }),
                  ),
                ),
                CupertinoButton(
                  child: Text(
                    hintDone,
                    style: headLine4TextStyleFontSize16(kColorCode000000),
                  ),
                  onPressed: () {
                    NavigationUtil.intentPop(context);
                    onSelectCallback(
                        selectedIndex,
                        slabResponse[selectedIndex].slabNo ?? "",
                        slabResponse[selectedIndex].slabName ?? "");
                  },
                ),
              ],
            ),
          );
        });
  }

  Future showFirmPicker(List<FirmResponse> firmResponse) {
    return showModalBottomSheet(
        context: context,
        builder: (BuildContext context) {
          return Container(
            height: getScreenHeight(context),
            color: kColorCodeFFFFFF,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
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
                Expanded(
                  child: CupertinoPicker(
                    scrollController: FixedExtentScrollController(
                      initialItem: selectedIndex,
                    ),
                    itemExtent: 50,
                    useMagnifier: true,
                    magnification: 0.8,
                    backgroundColor: kColorCodeFFFFFF,
                    onSelectedItemChanged: (int index) {
                      selectedIndex = index;
                    },
                    children: List.generate(firmResponse.length, (index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        child: Text(
                          firmResponse[index].typeName!,
                          style: headLine4TextStyleFontSize16(kColorCode000000),
                        ),
                      );
                    }),
                  ),
                ),
                CupertinoButton(
                  child: Text(
                    hintDone,
                    style: headLine4TextStyleFontSize16(kColorCode000000),
                  ),
                  onPressed: () {
                    NavigationUtil.intentPop(context);
                    onSelectCallback(
                        selectedIndex,
                        firmResponse[selectedIndex].typeCode!,
                        firmResponse[selectedIndex].typeName!);
                  },
                ),
              ],
            ),
          );
        });
  }

  Future showMemberPicker(List<MemberResponse> memberResponse) {
    return showModalBottomSheet(
        context: context,
        builder: (BuildContext context) {
          return Container(
            height: getScreenHeight(context),
            color: kColorCodeFFFFFF,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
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
                Expanded(
                  child: CupertinoPicker(
                    scrollController: FixedExtentScrollController(
                      initialItem: selectedIndex,
                    ),
                    itemExtent: 50,
                    useMagnifier: true,
                    magnification: 0.8,
                    backgroundColor: kColorCodeFFFFFF,
                    onSelectedItemChanged: (int index) {
                      selectedIndex = index;
                    },
                    children: List.generate(memberResponse.length, (index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        child: Text(
                          memberResponse[index].typeName!,
                          style: headLine4TextStyleFontSize16(kColorCode000000),
                        ),
                      );
                    }),
                  ),
                ),
                CupertinoButton(
                  child: Text(
                    hintDone,
                    style: headLine4TextStyleFontSize16(kColorCode000000),
                  ),
                  onPressed: () {
                    NavigationUtil.intentPop(context);
                    onSelectCallback(
                        selectedIndex,
                        memberResponse[selectedIndex].typeCode!,
                        memberResponse[selectedIndex].typeName!);
                  },
                ),
              ],
            ),
          );
        });
  }

  Future showUserPicker(List<UserResponse> userResponse) {
    return showModalBottomSheet(
        context: context,
        builder: (BuildContext context) {
          return Container(
            height: getScreenHeight(context),
            color: kColorCodeFFFFFF,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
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
                Expanded(
                  child: CupertinoPicker(
                    scrollController: FixedExtentScrollController(
                      initialItem: selectedIndex,
                    ),
                    itemExtent: 50,
                    useMagnifier: true,
                    magnification: 0.8,
                    backgroundColor: kColorCodeFFFFFF,
                    onSelectedItemChanged: (int index) {
                      selectedIndex = index;
                    },
                    children: List.generate(userResponse.length, (index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        child: Text(
                          userResponse[index].typeName!,
                          style: headLine4TextStyleFontSize16(kColorCode000000),
                        ),
                      );
                    }),
                  ),
                ),
                CupertinoButton(
                  child: Text(
                    hintDone,
                    style: headLine4TextStyleFontSize16(kColorCode000000),
                  ),
                  onPressed: () {
                    NavigationUtil.intentPop(context);
                    onSelectCallback(
                        selectedIndex,
                        userResponse[selectedIndex].typeCode!,
                        userResponse[selectedIndex].typeName!);
                  },
                ),
              ],
            ),
          );
        });
  }

  Future showRegionPicker(List<RegionResponse> regionResponse) {
    return showModalBottomSheet(
        context: context,
        builder: (BuildContext context) {
          return Container(
            height: getScreenHeight(context),
            color: kColorCodeFFFFFF,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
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
                Expanded(
                  child: CupertinoPicker(
                    scrollController: FixedExtentScrollController(
                      initialItem: selectedIndex,
                    ),
                    itemExtent: 50,
                    useMagnifier: true,
                    magnification: 0.8,
                    backgroundColor: kColorCodeFFFFFF,
                    onSelectedItemChanged: (int index) {
                      selectedIndex = index;
                    },
                    children: List.generate(regionResponse.length, (index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        child: Text(
                          regionResponse[index].firstLevelName!,
                          style: headLine4TextStyleFontSize16(kColorCode000000),
                        ),
                      );
                    }),
                  ),
                ),
                CupertinoButton(
                  child: Text(
                    hintDone,
                    style: headLine4TextStyleFontSize16(kColorCode000000),
                  ),
                  onPressed: () {
                    NavigationUtil.intentPop(context);
                    onSelectCallback(
                        selectedIndex,
                        regionResponse[selectedIndex].firstLevelId!,
                        regionResponse[selectedIndex].firstLevelName!);
                  },
                ),
              ],
            ),
          );
        });
  }

  Future showStateByRegionPicker(List<StateResponse> stateResponse) {
    return showModalBottomSheet(
        context: context,
        builder: (BuildContext context) {
          return Container(
            height: getScreenHeight(context),
            color: kColorCodeFFFFFF,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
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
                Expanded(
                  child: CupertinoPicker(
                    scrollController: FixedExtentScrollController(
                      initialItem: selectedIndex,
                    ),
                    itemExtent: 50,
                    useMagnifier: true,
                    magnification: 0.8,
                    backgroundColor: kColorCodeFFFFFF,
                    onSelectedItemChanged: (int index) {
                      selectedIndex = index;
                    },
                    children: List.generate(stateResponse.length, (index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        child: Text(
                          stateResponse[index].secondLevelName!,
                          style: headLine4TextStyleFontSize16(kColorCode000000),
                        ),
                      );
                    }),
                  ),
                ),
                CupertinoButton(
                  child: Text(
                    hintDone,
                    style: headLine4TextStyleFontSize16(kColorCode000000),
                  ),
                  onPressed: () {
                    NavigationUtil.intentPop(context);
                    onSelectCallback(
                        selectedIndex,
                        stateResponse[selectedIndex].secondLevelId!,
                        stateResponse[selectedIndex].secondLevelName!);
                  },
                ),
              ],
            ),
          );
        });
  }

  Future showCityByStateRegionPicker(List<CityResponse> cityResponse) {
    return showModalBottomSheet(
        context: context,
        builder: (BuildContext context) {
          return Container(
            height: getScreenHeight(context),
            color: kColorCodeFFFFFF,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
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
                Expanded(
                  child: CupertinoPicker(
                    scrollController: FixedExtentScrollController(
                      initialItem: selectedIndex,
                    ),
                    itemExtent: 50,
                    useMagnifier: true,
                    magnification: 0.8,
                    backgroundColor: kColorCodeFFFFFF,
                    onSelectedItemChanged: (int index) {
                      selectedIndex = index;
                    },
                    children: List.generate(cityResponse.length, (index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        child: Text(
                          cityResponse[index].thirdLevelName!,
                          style: headLine4TextStyleFontSize16(kColorCode000000),
                        ),
                      );
                    }),
                  ),
                ),
                CupertinoButton(
                  child: Text(
                    hintDone,
                    style: headLine4TextStyleFontSize16(kColorCode000000),
                  ),
                  onPressed: () {
                    NavigationUtil.intentPop(context);
                    onSelectCallback(
                        selectedIndex,
                        cityResponse[selectedIndex].thirdLevelId!,
                        cityResponse[selectedIndex].thirdLevelName!);
                  },
                ),
              ],
            ),
          );
        });
  }
}
