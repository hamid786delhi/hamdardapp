import 'package:flutter/material.dart';

import 'network_load_image.dart';

class ImageWidget extends StatelessWidget {
  final double height;
  final double width;
  final String assetsUrl;
  final String placeHolder;
  final BoxFit imageBoxFit;
  final BoxFit placeHolderBoxFit;

  const ImageWidget({
    super.key,
    required this.height,
    required this.width,
    required this.assetsUrl,
    required this.placeHolder,
    required this.imageBoxFit,
    required this.placeHolderBoxFit,
  });

  @override
  Widget build(BuildContext context) {
    return NetworkLoadImage(
      height: height,
      width: width,
      imageUrl: assetsUrl,
      placeHolder: placeHolder,
      imageBoxFit: imageBoxFit,
      placeHolderBoxFit: placeHolderBoxFit
    );
  }
}
