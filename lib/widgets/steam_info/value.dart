import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:flutter/material.dart';

/// 固定样式的数据展示视图
class Value extends StatelessWidget {
  const Value(
    this.value, {
    Key? key,
    this.security = false,
  }) : super(key: key);

  final String value;

  final bool security;

  @override
  Widget build(BuildContext context) {
    const border = OutlineInputBorder(
      gapPadding: 0,
      borderSide: BorderSide(
        color: AppColors.textFieldBackground,
      ),
    );
    return TextField(
      obscureText: security,
      readOnly: true,
      style: TextStyle(color: AppColors.darkerText, fontSize: 24.customFit),
      controller: TextEditingController(text: value),
      decoration: const InputDecoration(
        isCollapsed: true,
        filled: true,
        fillColor: AppColors.textFieldBackground,
        contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        border: border,
        focusedBorder: border,
        disabledBorder: border,
        enabledBorder: border,
        errorBorder: border,
        focusedErrorBorder: border,
      ),
    );
  }
}
