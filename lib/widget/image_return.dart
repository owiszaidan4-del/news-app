import 'dart:developer';

import 'package:flutter/material.dart';

// ignore: must_be_immutable, camel_case_types
class return_image extends StatelessWidget {
  return_image({super.key, required this.path, this.hight, this.width});
  String path;
  double? width;
  double? hight;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Image(image: AssetImage(path), width: width, height: hight),
    );
  }
}
