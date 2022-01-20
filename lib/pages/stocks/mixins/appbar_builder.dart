import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

mixin AppbarBuilder on Widget {
  buildAppbar(BuildContext context, String? title) {
    return AppBar(
      title: title != null ? Text(title!) : null,
    );
  }
}
