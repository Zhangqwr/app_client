import 'package:cs2go_app/constants/colors.dart';
import 'package:flutter/material.dart';

mixin AppbarBuilder on Widget {
  AppBar buildAppbar(BuildContext context, String? title) {
    return AppBar(
      centerTitle: true,
      elevation: 0,
      title: title != null ? Text(title) : null,
    );
  }

  Widget buildAppbarTitle(String title) {
    return Text(title);
  }

  Widget buildAppbarTextAction({required String title, VoidCallback? action}) {
    return TextButton(
      onPressed: action,
      child: Text(
        title,
        style: const TextStyle(color: AppColors.primaryBtnText),
      ),
    );
  }
}
