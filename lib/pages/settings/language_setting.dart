import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/events/reboot_app_event.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/provider/current_locale.dart';
import 'package:cs2go_app/provider/system_message_model.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/widgets/custom_back_btn.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LanguageSettingItem {
  String languageCode;
  String? title;
  String? desc;
  String? icon;

  LanguageSettingItem(this.languageCode, this.title, this.desc, this.icon);
}

/// 语言设置界面
class LanguageSetting extends StatefulWidget {
  const LanguageSetting({Key? key}) : super(key: key);

  @override
  _LanguageSettingState createState() => _LanguageSettingState();
}

class _LanguageSettingState extends State<LanguageSetting> {
  List<LanguageSettingItem> lists = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    initLists();
    return Consumer<CurrentLocale>(
      builder: (context, currentLocale, child) {
        return Scaffold(
          appBar: AppBar(
            leading: const CustomBackButton(),
            title: Text(S.of(context).settingLanguage),
          ),
          body: ListView.builder(
            itemCount: lists.length,
            itemBuilder: (BuildContext context, int index) {
              final item = lists[index];
              final selected =
                  item.languageCode == currentLocale.value?.languageCode;
              return settingLanguageItemWidget(item.icon ?? '',
                  item.title ?? '', item.desc ?? '', selected, false, () {
                if (selected == false) {
                  AppDialog(
                    title: S.of(context).languageChangeTitle,
                    content: S.of(context).languageChangeDesc(item.desc ?? ''),
                    actions: [
                      AppDialogAction.cancel(
                        onTap: () {
                          Navigator.pop(context, true);
                        },
                      ),
                      AppDialogAction.confirm(
                        onTap: () async {
                          // 1、退出弹窗
                          Navigator.pop(context, true);
                          // 2、更新语言设置
                          currentLocale.setLocalByCode(item.languageCode, null);
                          // 3、清理系统消息
                          globalSystemMessageProvider.clearAllData();
                          // 4、重启应用
                          eventBusUtil.emit(RebootAppEvent());
                          // 5、清空路由
                          context.router.popUntilRoot();
                        },
                      ),
                    ],
                  ).present(context).then((v) => Log.d('你点击了$v'));
                }
              });
            },
          ),
        );
      },
    );
  }

  void initLists() {
    lists.clear();
    final allSupport = CurrentLocale.customSupportedLocales;
    for (var element in allSupport) {
      switch (element.languageCode) {
        case 'en':
          lists.add(LanguageSettingItem(
              element.languageCode,
              S.of(context).languageEnglish,
              S.of(context).languageEnglishDesc,
              "https://cs2go-thai.oss-cn-hongkong.aliyuncs.com/images/20221201/4889ce56a504c2321e17833feaacb0fd.png"));
          break;
        case 'th':
          lists.add(LanguageSettingItem(
              element.languageCode,
              S.of(context).languageThai,
              S.of(context).languageThaiDesc,
              "https://cs2go-thai.oss-cn-hongkong.aliyuncs.com/project-assets/20221201/5425e08920635b1eae45bccbf44be155.png"));
          break;
        case 'zh':
          lists.add(LanguageSettingItem(
              element.languageCode,
              S.of(context).languageChineseSimplified,
              S.of(context).languageChineseSimplifiedDesc,
              "https://cs2go-thai.oss-cn-hongkong.aliyuncs.com/project-assets/20221201/8c90e2a8f87d7beea6aa300a0b16e6f7.png"));
          break;
        default:
          break;
      }
    }
  }

  /*
  创建语言设置列表样式Item
  title 图标
  title 标题
  value 内容
  isShowArrow 是否显示箭头
  onTap 点击回调
   */
  Widget settingLanguageItemWidget(String icon, String title, String value,
      bool isShowArrow, bool isLastOne, GestureTapCallback? onTap) {
    Widget widget = GestureDetector(
        onTap: onTap,
        child: Column(
          children: [
            Container(
              color: AppColors.colorFFF, // 这里加一个颜色
              padding: EdgeInsets.symmetric(
                  horizontal: Dimens.screenPadding, vertical: 12),
              child: Row(
                children: [
                  Container(
                    width: 21,
                    height: 14,
                    child: NetImage(
                      fit: BoxFit.cover,
                      url: icon,
                    ),
                  ),
                  Gaps.hGap5,
                  Text(title,
                      style: const TextStyle(
                          color: AppColors.color333, fontSize: 13)),
                  const Expanded(child: SizedBox()),
                  // Visibility(
                  //   visible: value.isNotEmpty,
                  //   maintainState: false,
                  //   child: Container(
                  //     margin: const EdgeInsets.only(right: 5),
                  //     child: Text(
                  //       value,
                  //       style: const TextStyle(
                  //           color: AppColors.color666, fontSize: 13),
                  //     ),
                  //   ),
                  // ),
                  Visibility(
                      visible: isShowArrow,
                      maintainState: false,
                      child: const Icon(Icons.check,
                          color: AppColors.primaryYellow, size: 20))
                ],
              ),
            ),
            isLastOne
                ? Container()
                : const Divider(
                    height: 1, color: AppColors.settingDivider, indent: 0)
          ],
        ));
    return widget;
  }
}
