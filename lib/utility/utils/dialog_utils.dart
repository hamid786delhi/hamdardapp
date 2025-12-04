import 'package:cached_network_image/cached_network_image.dart';
import 'package:humdard/utility/style/styles.dart';
import 'package:flutter/material.dart';

class DialogUtils {
  static DialogUtils? _instance;

  factory DialogUtils.getInstance() {
    _instance ??= DialogUtils._();
    return _instance!;
  }

  DialogUtils._();

  Future showCustomDialog(BuildContext context, String assets) {
    return showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return AlertDialog(
              backgroundColor: kTransparentColor,
              contentPadding: const EdgeInsets.only(top: 10.0),
              content: Stack(
                children: <Widget>[
                  SizedBox(
                    child: ClipRRect(
                      borderRadius:
                          const BorderRadius.all(Radius.circular(12.0)),
                      child: Stack(
                        children: [
                          CachedNetworkImage(
                            imageUrl: assets,
                            fit: BoxFit.fill,
                            height: 250,
                            width: 290,
                          ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    top: 0.0,
                    right: 0.0,
                    child: InkWell(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.close,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                ],
              ));
        });
  }


}
