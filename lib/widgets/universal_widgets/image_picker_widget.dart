import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:image_picker/image_picker.dart';
import 'package:cantemus_mobile/misc/constants.dart';
import 'package:cantemus_mobile/misc/themes.dart';

class ImagePickWidget extends StatefulWidget {
  const ImagePickWidget({
    required this.text,
    super.key,
  });

  final String text;

  @override
  State<ImagePickWidget> createState() => _ImagePickWidgetState();
}

class _ImagePickWidgetState extends State<ImagePickWidget> {
  File? selectedImage;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: GestureDetector(
        onTap: _pickImageFromGallery,
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                border: Border.all(
                  color: brown,
                  width: borderWidthPicker,
                ),
                borderRadius:
                    const BorderRadius.all(Radius.circular(borderRadiusPicker)),
              ),
              child: CircleAvatar(
                radius: radiusSize,
                backgroundColor: white,
                child: selectedImage != null
                    ? Image.file(selectedImage as File)
                    : const Center(
                        child: Icon(
                          FontAwesomeIcons.image,
                          color: brown,
                          size: iconSizeImage,
                        ),
                      ),
              ),
            ),
            const Gap(gapImagePicker),
            const Text(
              pressImageToChange,
              style: TextStyle(
                fontSize: fontSizeTag,
                color: brown,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future _pickImageFromGallery() async {
    try {
      final returnedImage =
          await ImagePicker().pickImage(source: ImageSource.gallery);
      if (returnedImage == null) return;

      final imageTemp = File(returnedImage.path);

      setState(() => selectedImage = imageTemp);
    } on PlatformException catch (e) {
      return print(failedToPrintText);
    }
  }
}
