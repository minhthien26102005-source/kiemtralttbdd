import 'package:flutter/widgets.dart';

class Parameter {
  static double width = 0;
  static double heigh = 0;

  static void update(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    width = size.width;
    heigh = size.height;
  }
}
