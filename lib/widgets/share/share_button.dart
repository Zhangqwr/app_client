import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/widgets/convenient_button.dart';
import 'package:cs2go_app/widgets/share/share_content.dart';
import 'package:cs2go_app/widgets/share/share_platform_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

enum ShareButtonTheme { light, dark }

/// 分享按钮
class ShareButton extends StatelessWidget {
  const ShareButton({
    Key? key,
    this.theme = ShareButtonTheme.light,
    required this.provider,
  }) : super(key: key);
  final ShareButtonTheme theme;
  final ShareContentProvider provider;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      child: ConvenientButton(
        direction: Axis.horizontal,
        children: [
          const SizedBox(
            width: 9.5,
          ),
          IconFont(
            IconNames.icon_share_icon,
            size: 18,
            color: theme == ShareButtonTheme.light ? '#fff' : '#000',
          ),
          const SizedBox(
            width: 9.5,
          ),
        ],
        onTap: () {
          final content = provider();
          SharePlatformPicker(
            title: content.title,
            url: content.url,
          ).present(context);
        },
      ),
    );
  }
}
