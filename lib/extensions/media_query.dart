import 'package:flutter/material.dart';

extension MediaQueryUtil on MediaQuery {
  static EdgeInsets get safeArea =>
      MediaQueryData.fromWindow(WidgetsBinding.instance.window).padding;
}
