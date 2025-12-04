import 'package:humdard/utility/style/styles.dart';
import 'package:flutter/material.dart';

class GenericErrorWidget extends StatelessWidget {
  final String assetImage,errorText;
  const GenericErrorWidget({super.key , required this.assetImage,  required this.errorText,});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(assetImage,width: 80,height: 80),
        Padding(
          padding: const EdgeInsets.all(10.0),
          child: Text(errorText.toUpperCase(),style: headLine4TextStyleFontSize13(kColorCode000000) , textAlign: TextAlign.center),
        ),
      ],

    );
  }
}
