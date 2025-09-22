import 'package:flutter/material.dart';
import 'package:plan_history/helpers/size_extensions.dart';

Widget sizedBoxWithHeight(int? height) {
  return SizedBox(height: height!.h);
}

Widget sizedBoxWithWidth(int? width) {
  return SizedBox(width: width!.w);
}
