import 'package:cs2go_app/constants/colors.dart';
import 'package:flutter/material.dart';

class Loading extends StatelessWidget {
  const Loading({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return const Center(
      child: SizedBox(
        child: CircularProgressIndicator(
          strokeWidth: 2,
          color: AppColors.primaryAuxiliaryYellow,
        ),
        height: 20,
        width: 20,
      ),
    );
  }
}
