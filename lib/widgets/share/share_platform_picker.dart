import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/widgets/modal_bottom_sheet.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_share_me/flutter_share_me.dart';
import 'package:share_plus/share_plus.dart';

class SharePlatformPicker {
  final String? title;
  final String? url;

  SharePlatformPicker({this.title, this.url});

  present(BuildContext context) {
    ModalBottomSheet(
      heightFactor: 0.24,
      builder: (BuildContext sheetContext) => Column(
        children: <Widget>[
          Row(
            children: [
              // 分享选项（facebook）
              InkWell(
                child: Padding(
                  padding: const EdgeInsets.only(
                      top: 26, bottom: 26, left: 21, right: 21),
                  child: Column(
                    children: [
                      IconFont(
                        IconNames.icon_facebook,
                        size: 42,
                      ),
                      const Padding(
                        padding: EdgeInsets.only(top: 9.5),
                        child: Text('FaceBook'),
                      )
                    ],
                  ),
                ),
                onTap: () {
                  // 分享方法
                  FlutterShareMe()
                      .shareToFacebook(url: url ?? '', msg: title ?? '');
                  ModalBottomSheet.dismiss(context);
                },
              ),

              // InkWell(
              //   child: Padding(
              //     padding: const EdgeInsets.only(
              //         top: 26, bottom: 26, left: 21, right: 21),
              //     child: Column(
              //       children: [
              //         IconFont(
              //           IconNames.icon_facebook,
              //           size: 42,
              //         ),
              //         const Padding(
              //           padding: EdgeInsets.only(top: 9.5),
              //           child: Text('Line'),
              //         )
              //       ],
              //     ),
              //   ),
              //   onTap: () {
              //     ModalBottomSheet.dismiss(context);
              //     LineShare.text(url ?? '');
              //   },
              // ),
              // 分享选项（链接）
              InkWell(
                child: Padding(
                  padding: const EdgeInsets.only(
                      top: 26, bottom: 26, left: 21, right: 21),
                  child: Column(
                    children: [
                      IconFont(
                        IconNames.icon_fuzhi,
                        size: 42,
                      ),
                      Padding(
                          padding: const EdgeInsets.only(top: 9.5),
                          child: Text(S.current.webCopy))
                    ],
                  ),
                ),
                onTap: () {
                  // 分享方法
                  Clipboard.setData(ClipboardData(text: url));
                  ModalBottomSheet.dismiss(context);
                  toastInfo(S.current.shareActiveLink.toString());
                },
              ),
              // 系统分享
              InkWell(
                child: Padding(
                  padding: const EdgeInsets.only(
                      top: 26, bottom: 26, left: 21, right: 21),
                  child: Column(
                    children: [
                      IconFont(
                        IconNames.icon_more_2,
                        size: 42,
                      ),
                      Padding(
                          padding: const EdgeInsets.only(top: 9.5),
                          child: Text(S.current.more))
                    ],
                  ),
                ),
                onTap: () {
                  ModalBottomSheet.dismiss(context);
                  Share.share(url ?? '', subject: title ?? '');
                },
              )
            ],
          ),
          // 分割线
          Container(
            height: 7,
            width: double.infinity,
            decoration: const BoxDecoration(
              color: AppColors.disableColor,
            ),
          ),
          // 取消按钮
          InkWell(
            child: SizedBox(
              width: double.infinity,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 20),
                    child: Text(S.current.cancel,
                        style: TextStyle(fontSize: 28.customFit)),
                  )
                ],
              ),
            ),
            onTap: () {
              ModalBottomSheet.dismiss(context);
            },
          )
        ],
      ),
    ).present(context);
  }
}
