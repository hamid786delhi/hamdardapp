import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class NetworkLoadImage extends StatelessWidget {
  const NetworkLoadImage({
    super.key,
    required this.imageUrl,
    required this.placeHolder,
    required this.imageBoxFit,
    required this.placeHolderBoxFit,
    required this.height,
    required this.width,

  });
  final String imageUrl;
  final String placeHolder;
  final BoxFit imageBoxFit;
  final BoxFit placeHolderBoxFit;
  final double height;
  final double width;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: CachedNetworkImage(
        fit: imageBoxFit,
        imageUrl: imageUrl,
        errorWidget: (context, imageUrl, error) => _placeholder()
      )
    );
  }

  Widget _placeholder() {
    return  Image(
      height: 100,
      width: 100,
      image: AssetImage(placeHolder),
      fit: placeHolderBoxFit
    );
  }
}
