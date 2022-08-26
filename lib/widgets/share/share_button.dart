import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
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
    required this.provider,
    this.theme = ShareButtonTheme.light,
    this.leftPadding = 9.5,
    this.rightPadding = 9.5,
  }) : super(key: key);
  final ShareButtonTheme theme;
  final ShareContentProvider provider;
  final double leftPadding;
  final double rightPadding;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      child: ConvenientButton(
        direction: Axis.horizontal,
        children: [
          SizedBox(
            width: leftPadding,
          ),
          IconFont(
            IconNames.icon_share_icon,
            size: 18,
            color: theme == ShareButtonTheme.light ? '#fff' : '#000',
          ),
          SizedBox(
            width: rightPadding,
          ),
        ],
        onTap: () {
          final content = provider();
          EventTrackerShare.clickShareBtn(current: content.current);
          SharePlatformPicker(
            content: content,
          ).present(context);
        },
      ),
    );
  }
}
