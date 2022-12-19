import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:flutter/material.dart';

class SettingButton extends StatelessWidget {
  const SettingButton({Key? key, required this.onPressed}) : super(key: key);

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 40,
      child: IconButton(
        onPressed: onPressed,
        icon: IconFont(
          IconNames.icon_shezhi,
          size: 20,
        ),
      ),
    );
  }
}
