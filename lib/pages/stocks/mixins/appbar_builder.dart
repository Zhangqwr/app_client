import 'package:cs2go_app/constants/colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

mixin AppbarBuilder on Widget {
  buildAppbar(BuildContext context, String? title) {
    return AppBar(
      title: title != null ? Text('$title') : null,
    );
  }

  buildAppbarTitle(String title) {
    return Text(title);
  }

  buildAppbarTextAction({required String title, VoidCallback? action}) {
    return TextButton(
      onPressed: action,
      child: Text(
        title,
        style: TextStyle(color: AppColors.primaryBtnText),
      ),
    );
  }
}
