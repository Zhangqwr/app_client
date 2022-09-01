import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/widgets/btn_custom_widget.dart';
import 'package:cs2go_app/widgets/button/button.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Steam信息获取枚举
enum SteamMsgLoadingState {
  /// 默认状态
  none,

  /// 正在获取
  loading,

  /// 获取成功
  success,
}

// Steam设置界面输入框顶部的标题
class SteamSettingFormTitle extends StatelessWidget {
  /// 标题
  final String title;

  /// 手动获取点击回调
  final VoidCallback? onPressedManualGet;

  /// 自动获取点击回调
  final VoidCallback? onPressedAutoGet;

  /// 点击保存的回调
  final VoidCallback? onSave;

  /// 获取状态
  final SteamMsgLoadingState loadingState;

  const SteamSettingFormTitle({
    Key? key,
    required this.title,
    required this.loadingState,
    this.onPressedManualGet,
    this.onPressedAutoGet,
    this.onSave,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: Row(
        children: <Widget>[
          Container(
            alignment: Alignment.centerLeft,
            child: Text(
              title,
              style: TextStyle(
                  color: AppColors.color333, fontSize: duSetFontSize(24)),
            ),
          ),
          TextButton(
            style: ButtonStyle(
                foregroundColor:
                    MaterialStateProperty.all(AppColors.primaryYellow)),
            onPressed: onPressedManualGet,
            child: Text(
              '${S.current.goToGet}>>',
              style: const TextStyle(
                fontSize: 12,
                decoration: TextDecoration.underline,
              ),
            ),
          ),
          const Spacer(),
          buildActionView()
        ],
      ),
    );
  }

  Widget buildActionView() {
    if (kIsWeb) {
      return AppButton.positive(
        text: S.current.save,
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 3),
        onPressed: () {
          onSave?.call();
        },
      );
    }
    if (loadingState == SteamMsgLoadingState.loading) {
      return Container(
        margin: const EdgeInsets.only(right: 5),
        constraints: BoxConstraints.expand(
          width: 22.w,
          height: 22.w,
        ),
        child: const CircularProgressIndicator(
            strokeWidth: 2, color: AppColors.primaryYellow),
      );
    } else if (loadingState == SteamMsgLoadingState.success) {
      return IconFont(
        IconNames.icon_complete,
        color: AppColors.okGreenStr,
        size: duSetFontSize(25),
      );
    } else {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          BtnCustomWidget(
            title: S.current.obtain,
            borderColor: AppColors.primaryYellow,
            backgroundColor: Colors.transparent,
            titleColor: AppColors.primaryYellow,
            titleSize: 11,
            titleFontWeight: fontWeightBold,
            padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 14),
            onPressed: onPressedAutoGet,
          )
        ],
      );
    }
  }
}
