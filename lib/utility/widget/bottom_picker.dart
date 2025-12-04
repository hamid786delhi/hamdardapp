import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:humdard/utility/style/styles.dart';
import 'package:humdard/utility/utils/utils.dart';


typedef OnSelectImage = void Function(String, File?);

class BottomPicker<T> {
  final BuildContext context;
  final OnSelectImage onSelectCallback;

  BottomPicker(this.context,
      {
        required this.onSelectCallback});

  var picker = ImagePicker();

  void bottomPickerSheet(BuildContext context) {
    showModalBottomSheet(
        context: context,
        builder: (BuildContext bc) {
          return SizedBox(
            height: getScreenHeight(context),
            child: SafeArea(
                child: Wrap(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.photo_camera),
                      title: Text(hintCamera, style: headLine7TextStyleFontSize14(kColorCode000000)),
                      onTap: () {
                        imageFromCamera();
                        Navigator.pop(context);
                      }
                    ),
                    ListTile(
                      leading: const Icon(Icons.photo_library),
                      title: Text(
                        hintGallery,
                        style: headLine7TextStyleFontSize14(kColorCode000000)
                      ),
                      onTap: () {
                        singleImageFromGallery();

                        Navigator.pop(context);
                      }
                    )

                  ]
                ))
          );
        });
  }

  Future<void> imageFromCamera() async {
    final pickedImage =
    await picker.pickImage(source: ImageSource.camera, imageQuality: 100);
    if (pickedImage != null) {
      File imageFile = File(pickedImage.path); //convert Path to File
      Uint8List imageByte = await imageFile.readAsBytes(); //convert to bytes
      onSelectCallback(base64.encode(imageByte), imageFile);
    }
  }



  Future<void> singleImageFromGallery() async {
    final pickedImage =
    await picker.pickImage(source: ImageSource.gallery, imageQuality: 100);
    if (pickedImage != null) {
      File imageFile = File(pickedImage.path); //convert Path to File
      Uint8List imageByte = await imageFile.readAsBytes(); //convert to bytes
      onSelectCallback(base64.encode(imageByte), imageFile);
    }
  }

}
