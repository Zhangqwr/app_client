import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:flutter/material.dart';

/// 固定样式的加载视图
class Loading extends StatelessWidget {
  const Loading({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 22.customFit,
      height: 22.customFit,
      child: const CircularProgressIndicator(
        strokeWidth: 2,
        color: AppColors.primaryYellow,
      ),
    );
  }
}
