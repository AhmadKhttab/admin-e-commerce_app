// ignore_for_file: avoid_print, use_function_type_syntax_for_parameters, strict_top_level_inference

import 'dart:io';
import 'package:admin_e_commerce_app/core/constant/colors.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:image_picker/image_picker.dart';

/// Camera Upload
Future<File?> imageUploadCamera() async {
  final ImagePicker picker = ImagePicker();

  final XFile? file = await picker.pickImage(
    source: ImageSource.camera,
    imageQuality: 90,
  );

  if (file != null) {
    return File(file.path);
  } else {
    return null;
  }
}

/// Gallery Upload (All formats except SVG)
Future<File?> fileUploadGallery() async {
  FilePickerResult? result = await FilePicker.platform.pickFiles(
    type: FileType.image,
  );

  if (result != null) {
    String path = result.files.single.path!;

    /// منع SVG
    if (path.toLowerCase().endsWith(".svg")) {
      print("SVG files are not allowed");
      return null;
    }

    return File(path);
  }

  return null;
}

void showBottomMenu(Function imageUploadCamera, Function fileUploadGallery) {
  Get.bottomSheet(
    Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
        ),
        child: Wrap(
          children: [
            /// Title
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "اختيار صورة",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: colorApp.primary,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Get.back(),
                ),
              ],
            ),

            const SizedBox(height: 20),

            /// Camera
            ListTile(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              tileColor: Colors.grey.shade100,
              leading: Icon(
                Icons.camera_alt,
                size: 32,
                color: colorApp.primary,
              ),
              title: const Text(
                "التقاط صورة بالكاميرا",
                style: TextStyle(fontSize: 18),
              ),
              onTap: () {
                imageUploadCamera();
                Get.back();
              },
            ),

            const SizedBox(height: 12),

            /// Gallery
            ListTile(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              tileColor: Colors.grey.shade100,
              leading: Icon(
                Icons.photo_library,
                size: 32,
                color: colorApp.primary,
              ),
              title: const Text(
                "اختيار صورة من المعرض",
                style: TextStyle(fontSize: 18),
              ),
              onTap: () {
                fileUploadGallery();
                Get.back();
              },
            ),

            const SizedBox(height: 10),
          ],
        ),
      ),
    ),
    isScrollControlled: true,
  );
}
