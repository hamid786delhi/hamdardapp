import 'package:flutter/material.dart';
import 'package:humdard/distributor/model/view_distributor_response_model.dart';
import 'package:humdard/utility/style/styles.dart';
import 'package:humdard/utility/utils/utils.dart';

class DistributorView extends StatelessWidget {
  final DistributorResponse distributorResponseResult;
  final VoidCallback onTap;
  const DistributorView(
      {super.key,
      required this.distributorResponseResult,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
        decoration:
            kBorderColorDecoration_15(kColorCodeFFFFFF, kColorCode000000),
        padding: EdgeInsets.symmetric(
            horizontal: getScreenWidth(context) * 0.03,
            vertical: getScreenHeight(context) * 0.01),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text("$hintName :${distributorResponseResult.fullName ?? ""}",
              style: headLine5TextStyleFontSize15(kColorCode000000)),
          Text("$hintMobileNo :${distributorResponseResult.mobileNo ?? ""}",
              style: headLine5TextStyleFontSize15(kColorCode000000)),
          distributorResponseResult.isKYC == requestY
              ? Text("$hintStatus :$hintKycCompleted",
                  style: headLine5TextStyleFontSize15(kColorCode000000))
              : Text("$hintStatus :$hintKycPending",
                  style: headLine5TextStyleFontSize15(kColorCode000000)),
          getHeightSpace_10,
          Align(
              alignment: Alignment.bottomRight,
              child: GestureDetector(
                onTap: onTap,
                child: Text(hintViewDetails,
                    style: headLine6TextStyleFontSize18(kColorCode000000)),
              ))
        ]));
  }
}
