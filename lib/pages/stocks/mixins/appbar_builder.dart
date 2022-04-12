import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/widgets/custom_back_btn.dart';
import 'package:flutter/material.dart';

mixin AppbarBuilder on Widget {
  AppBar buildAppbar(BuildContext context, String? title) {
    return AppBar(
      leading: const CustomBackButton(),
      centerTitle: true,
      elevation: 0,
      title: title != null ? buildAppbarTitle(title) : null,
    );
  }

  Widget buildAppbarTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 17,
        fontWeight: FontWeight.w500,
      ),
    );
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
