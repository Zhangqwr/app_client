import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/widgets/custom_back_btn.dart';
import 'package:flutter/material.dart';

mixin AppbarBuilder on Widget {
  AppBar buildAppbar(BuildContext context, String? title,
      {List<Widget>? actions}) {
    return AppBar(
      leading: const CustomBackButton(),
      centerTitle: true,
      elevation: 0,
      title: title != null ? buildAppbarTitle(title) : null,
      actions: actions,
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

  Widget buildAppbarTextAction({
    required String title,
    VoidCallback? action,
    double leftPadding = Dimens.screenPadding,
    double rightPadding = Dimens.screenPadding,
  }) {
    return TextButton(
      onPressed: action,
      style: ButtonStyle(
        padding: MaterialStateProperty.all(
          EdgeInsets.only(
            left: leftPadding,
            right: rightPadding,
            top: Dimens.gap4,
            bottom: Dimens.gap4,
          ),
        ),
      ),
      child: Text(
        title,
        style: const TextStyle(
          color: AppColors.color333,
          fontSize: 14,
        ),
      ),
    );
  }
}
