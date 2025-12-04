import 'package:humdard/utility/style/styles.dart';
import 'package:flutter/material.dart';

class BadgeWidget extends StatelessWidget {
  final String points;
  final void Function() onTap;
  const BadgeWidget({super.key, required this.points, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
        onTap: points == "0" ? null : onTap,
        child: SizedBox(
          height: 40,
          width: 40,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Badge(
                child: Image.asset("Assets.imagesIcCart", height: 35, width: 35),
              ),
              Positioned(
                  right: -10,
                  top: -2,
                  child: Container(
                    decoration: BoxDecoration(
                        color: points == '0'.trim()
                            ? kTransparentColor
                            : kColorCodeFFFFFF,
                        borderRadius:
                            const BorderRadius.all(Radius.circular(20))),
                    padding: const EdgeInsets.only(
                        left: 10, right: 10, bottom: 5, top: 5),
                    child: Text(points == "0" ? "" : points,
                        style: headLine3TextStyleFontSize14(kColorCode000000)),
                  ))
            ],
          ),
        ));
  }
}
