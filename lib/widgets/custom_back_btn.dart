import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:flutter/material.dart';

/// 自定义返回按钮样式
class CustomBackButton extends StatelessWidget {
  /// Creates an [IconButton] with the appropriate "back" icon for the current
  /// target platform.
  const CustomBackButton({Key? key, this.onPressed, this.lightColor})
      : super(key: key);

  /// 浅色（默认深色）
  final bool? lightColor;

  /// An override callback to perform instead of the default behavior which is
  /// to pop the [Navigator].
  ///
  /// It can, for instance, be used to pop the platform's navigation stack
  /// via [SystemNavigator] instead of Flutter's [Navigator] in add-to-app
  /// situations.
  ///
  /// Defaults to null.
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    assert(debugCheckHasMaterialLocalizations(context));
    return IconButton(
      padding: const EdgeInsets.only(left: 15),
      alignment: Alignment.centerLeft,
      icon: IconFont(
        IconNames.icon_return,
        color: lightColor == true ? '#FFFFFF' : null,
        size: 14,
      ),
      onPressed: () {
        Navigator.maybePop(context);
      },
    );
  }
}
