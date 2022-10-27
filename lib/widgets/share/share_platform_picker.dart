import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/extensions/media_query.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/pages/stocks/widgets/safe_area_bar.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/widgets/button/button.dart';
import 'package:cs2go_app/widgets/modal_bottom_sheet.dart';
import 'package:cs2go_app/widgets/share/line_share.dart';
import 'package:cs2go_app/widgets/share/share_content.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_share_me/flutter_share_me.dart';
import 'package:share_plus/share_plus.dart';

/// 分享渠道
enum SharePlatform {
  none, // 标识取消
  facebook, // facebook
  line, // line
  copy, // 复制
  system, // 系统分享
}

/// 分享渠道选择视图
class SharePlatformPicker {
  final ShareContent content;

  /// 选择回调（如果设置了，就不会继续处理链接分享）
  final void Function(SharePlatform)? selectedCallBack;

  /// 允许的分享渠道列表（默认全部支持，特殊需求需要单独配置）
  final List<SharePlatform> enabledPlatforms;

  SharePlatformPicker(
      {required this.content,
      this.enabledPlatforms = SharePlatform.values,
      this.selectedCallBack});

  present(BuildContext context) {
    ModalBottomSheet(
      height: 170 + MediaQueryUtil.safeArea.bottom,
      builder: (BuildContext sheetContext) => Column(
        children: <Widget>[
          Expanded(
            child: Row(
              children: [
                // 分享选项（facebook）
                if (this.enabledPlatforms.contains(SharePlatform.facebook))
                  Expanded(
                    child: InkWell(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          IconFont(
                            IconNames.icon_facebook,
                            size: 42,
                          ),
                          Gaps.vGap10,
                          Text('FaceBook')
                        ],
                      ),
                      onTap: () {
                        dealWithMethod(SharePlatform.facebook, context);
                      },
                    ),
                  ),
                // Line
                if (this.enabledPlatforms.contains(SharePlatform.line))
                  Expanded(
                    child: InkWell(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          IconFont(
                            IconNames.icon_line,
                            size: 42,
                          ),
                          Gaps.vGap10,
                          Text('LINE')
                        ],
                      ),
                      onTap: () {
                        dealWithMethod(SharePlatform.line, context);
                      },
                    ),
                  ),
                // 拷贝（链接）
                if (this.enabledPlatforms.contains(SharePlatform.copy))
                  Expanded(
                    child: InkWell(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          IconFont(
                            IconNames.icon_copy,
                            size: 42,
                          ),
                          Gaps.vGap10,
                          Text(S.current.webCopy)
                        ],
                      ),
                      onTap: () {
                        dealWithMethod(SharePlatform.copy, context);
                      },
                    ),
                  ),
                // 系统分享
                if (this.enabledPlatforms.contains(SharePlatform.system))
                  Expanded(
                    child: InkWell(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          IconFont(
                            IconNames.icon_more_1,
                            size: 42,
                          ),
                          Gaps.vGap10,
                          Text(S.current.more)
                        ],
                      ),
                      onTap: () {
                        dealWithMethod(SharePlatform.system, context);
                      },
                    ),
                  )
              ],
            ),
          ),
          // 分割线
          Container(
            height: 7,
            width: double.infinity,
            decoration: const BoxDecoration(
              color: AppColors.disableColor,
            ),
          ),
          SafeAreaBar(
            children: [
              Container(
                height: 44,
                alignment: Alignment.center,
                child: AppButton(
                  text: S.current.cancel,
                  textStyle: TextStyle(
                    color: AppColors.color333,
                  ),
                  onPressed: () {
                    dealWithMethod(SharePlatform.none, context);
                  },
                ),
              )
            ],
          ),
        ],
      ),
    ).present(context);
  }

  /// 处理分享渠道点击
  /// platform 分享渠道
  /// context
  dealWithMethod(SharePlatform platform, BuildContext context) {
    ModalBottomSheet.dismiss(context);
    if (this.selectedCallBack != null) {
      this.selectedCallBack!(platform);
      return;
    }
    switch (platform) {
      case SharePlatform.none:
        // TODO: Handle this case.
        break;
      case SharePlatform.facebook:
        EventTrackerShare.clickShareChannelBtn(
            current: content.current, channel: 'facebook');
        FlutterShareMe()
            .shareToFacebook(url: content.url ?? '', msg: content.title ?? '');
        break;
      case SharePlatform.line:
        EventTrackerShare.clickShareChannelBtn(
            current: content.current, channel: 'line');
        LineShare.text(content.url ?? '');
        break;
      case SharePlatform.copy:
        EventTrackerShare.clickShareChannelBtn(
            current: content.current, channel: 'copy');
        Clipboard.setData(ClipboardData(text: content.url));
        toastInfo(S.current.shareActiveLink.toString());
        break;
      case SharePlatform.system:
        EventTrackerShare.clickShareChannelBtn(
            current: content.current, channel: 'system');
        Share.share(content.url ?? '', subject: content.title ?? '');
        break;
    }
  }
}
