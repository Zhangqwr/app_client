import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/events/reboot_app_event.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/settings/system_setting.dart';
import 'package:cs2go_app/provider/current_locale.dart';
import 'package:cs2go_app/provider/system_message_model.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/widgets/custom_back_btn.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LanguageSettingItem {
  String languageCode;
  String? title;
  String? desc;

  LanguageSettingItem(this.languageCode, this.title, this.desc);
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
              return settingItemWidget(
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
              S.of(context).languageEnglishDesc));
          break;
        case 'th':
          lists.add(LanguageSettingItem(element.languageCode,
              S.of(context).languageThai, S.of(context).languageThaiDesc));
          break;
        case 'zh':
          lists.add(LanguageSettingItem(
              element.languageCode,
              S.of(context).languageChineseSimplified,
              S.of(context).languageChineseSimplifiedDesc));
          break;
        default:
          break;
      }
    }
  }
}
