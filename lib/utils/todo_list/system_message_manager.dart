import 'dart:convert';

import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/provider/system_message_model.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/dialog/dialog_pop_value.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'dart:async';

// 用于弹窗显示的数据
class SystemMessageWaitDealItem {
  final SystemMessage data;

  SystemMessageWaitDealItem(this.data);
}

// 用于小喇叭显示的数据
class SmallHornDataModel {
  final SystemMessage data;
  late String title;
  Color? titleColor;
  Color? backgroundColor;

  SmallHornDataModel(this.data) {
    this.title = data.content;
    try {
      // 解析样式配置
      Map<String, dynamic>? styleObject;
      final style = data.style;
      if (style != null) {
        try {
          final jsonObj = jsonDecode(style) as Map<String, dynamic>;
          styleObject = jsonObj;
        } catch (_) {}
      }

      final backgroundColorStr = styleObject?['background-color'] as String?;
      final textColorStr = styleObject?['color'] as String?;
      if (backgroundColorStr != null && backgroundColorStr.isNotEmpty) {
        backgroundColor = AppColors.fromHex(backgroundColorStr);
      }
      if (textColorStr != null && textColorStr.isNotEmpty) {
        titleColor = AppColors.fromHex(textColorStr);
      }
    } catch (_) {}
  }
}

class SystemMessageManager {
  static final SystemMessageManager _instance =
      SystemMessageManager._internal();

  static SystemMessageManager get instance => _instance;

  ///工厂构造函数
  factory SystemMessageManager() {
    return _instance;
  }

  ///构造函数私有化，防止被误创建
  SystemMessageManager._internal();

  // 当前使用的Context
  late BuildContext currentContext;

  // 全部待处理内容
  List<SystemMessageWaitDealItem> list = <SystemMessageWaitDealItem>[];

  // 正在加载数据
  bool loadingData = false;

  // 正在处理的Item
  SystemMessageWaitDealItem? handlingItem;

  void getData(BuildContext? context, bool firstLaunch) {
    if (context == null) {
      return;
    }
    if (list.isEmpty) {
      currentContext = context;
      // 没有数据，请求数据
      if (!loadingData) {
        loadData(firstLaunch).then((value) {
          list.clear();
          list.addAll(value);
          dealWithTodoList();
        });
      }
    } else {
      // 有数据，继续处理
      dealWithTodoList();
    }
  }

  /// 清理全部数据
  void clearAllData() {
    list.clear();
    if (handlingItem != null) {
      Navigator.of(currentContext).pop();
      handlingItem = null;
    }
  }

  /// 处理待完成列表
  void dealWithTodoList() {
    if (loadingData == false && handlingItem == null && list.isNotEmpty) {
      handlingItem = list.first;
      if (handlingItem != null) {
        showSystemMessageDialog(currentContext);
      }
    }
  }

  // 升级提醒：2:建议升级，可以忽略 1：必须升级 其他：忽略
  int upGradeType = 0;

  // 升级提示
  String verNote = '';

  // 0元购活动数据
  BuyExperienceResp? buyExperience;

  /// 加载待完成数据
  /// 第一次启动
  Future<List<SystemMessageWaitDealItem>> loadData(bool firstLaunch) async {
    try {
      final api = BaseNetWork.instance.openapi.getMeApi();
      Response<PackListAbcSystemMessage> resp = await api.systemMessages();
      if (resp.statusCode == 200 && resp.data!.code == 0) {
        final result = resp.data!.data?.toList() ?? [];
        List<SystemMessageWaitDealItem> resultList = [];

        result.forEach((element) {
          // 0:弹出，多条 1：首页 2：商城 3：库存
          // 弹出的解析多个，其他的只解析第一个
          if (element.messageType == 0) {
            resultList.add(SystemMessageWaitDealItem(element));
          } else if (element.messageType == 1) {
            if (globalSystemMessageProvider.smallHornHome == null) {
              globalSystemMessageProvider
                  .updateSmallHornHome(SmallHornDataModel(element));
            }
          } else if (element.messageType == 2) {
            if (globalSystemMessageProvider.smallHornMarket == null) {
              globalSystemMessageProvider
                  .updateSmallHornMarket(SmallHornDataModel(element));
            }
          } else if (element.messageType == 3) {
            if (globalSystemMessageProvider.smallHornStock == null) {
              globalSystemMessageProvider
                  .updateSmallHornStock(SmallHornDataModel(element));
            }
          }
        });

        return resultList;
      }
      return [];
    } catch (_) {
      return [];
    }
  }

  /// 展示需要弹出的系统消息弹窗
  void showSystemMessageDialog(BuildContext context) {
    if (handlingItem == null) {
      return;
    }
    final title = handlingItem?.data.title ?? '';
    final content = handlingItem?.data.content ?? '';
    AppDialog<DialogPopValue?>(
      title: title,
      contentWidgets: [
        Center(
          child: Text(
            content,
            textAlign: TextAlign.center,
          ),
        )
      ],
      actions: [
        AppDialogAction.confirm(
          title: S.current.commonBtnTitleSure,
          onTap: () {
            AppDialog.dismiss(context, DialogPopValueCancel());
          },
        ),
      ],
    ).present(context).then((value) {
      closeDialog(value);
    });
  }

  /// 关闭弹窗处理流程
  /// value 关闭携带的值
  void closeDialog(dynamic value) {
    if (value is DialogPopValueOk) {
      Log.d("进入处理流程");
      list.remove(handlingItem);
      handlingItem = null;
    } else {
      // 点击取消，或者点击空白收起弹窗
      Log.d("执行下一个");
      list.remove(handlingItem);
      handlingItem = null;
      dealWithTodoList();
    }
  }
}
