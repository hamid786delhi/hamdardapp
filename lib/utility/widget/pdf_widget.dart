import 'package:humdard/utility/utils/utils.dart';
import 'package:flutter/material.dart';

class PdfWidget extends StatelessWidget {
  final String assetsUrl;
  final void Function() onTap;

  const PdfWidget({
    super.key,
    required this.assetsUrl,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: const BorderRadius.all(Radius.circular(14.0)),
        child: Stack(
          fit: StackFit.expand,
          children: [
            SizedBox(
              height: 100,
              width: 100,
              child: Image.asset('assets/images/ic_thumbnail.png'),
            ),
            Container(
              margin: EdgeInsets.only(
                top: getScreenHeight(context) * 0.03,
                bottom: getScreenHeight(context) * 0.03,
                left: getScreenWidth(context) * 0.10,
                right: getScreenWidth(context) * 0.10,
              ),
              child: Image.asset('assets/images/ic_pdf.png'),
            )
          ],
        ),
      ),
    );
  }
}
