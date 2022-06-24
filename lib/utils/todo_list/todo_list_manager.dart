import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/order/list/buy_order_page.dart';
import 'package:cs2go_app/routes/route_name.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/dialog/dialog_pop_value.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'dart:async';

/// 待完成列表类型
enum TodoListType {
  none, // 没有找到对应值
  waitReceiveGood, // 等待收货
  waitReceiveGoodByWantToBuy, // 求购待收货
  waitSendGood, // 等待发货
  waitSendOffer, // 等待发报价
  invalidApiKey, // ApiKey 失效
  invalidTradeUrl, // tradeUrl 失效
  invalidPublicInfo, // 公开资料 失效
}

extension TodoListTypeExtension on TodoListType {
  // 错误状态码，需要跟CommonFailCode一一对应
  static const statusCodes = {
    TodoListType.none: 0, // 没有找到对应值
    TodoListType.waitReceiveGood: 1, // 等待收货
    TodoListType.waitReceiveGoodByWantToBuy: 2, // 求购待收货
    TodoListType.waitSendGood: 3, // 等待发货
    TodoListType.waitSendOffer: 4, // 等待发报价
    TodoListType.invalidApiKey: 5, // ApiKey 失效
  };

  // 获取错误状态对应的code
  int get statusCode {
    final status = statusCodes[this];

    if (status == null) {
      Log.d('错误状态值对应有误');
      return 0;
    } else {
      return status;
    }
  }

  // 获取对应类型的枚举值
  static TodoListType getEnumByCode(int? code) {
    TodoListType enumValue = TodoListType.none;
    for (final key in statusCodes.keys) {
      if (statusCodes[key] == code) {
        enumValue = key;
      }
    }
    if (enumValue == TodoListType.none) {
      Log.d('错误状态值对应有误');
    }
    return enumValue;
  }
}

class TodoListItem {
  final TodoListType type;

  TodoListItem(this.type);
}

class TodoListManager {
  static final TodoListManager _todoListManager = TodoListManager._internal();

  ///工厂构造函数
  factory TodoListManager() {
    return _todoListManager;
  }

  ///构造函数私有化，防止被误创建
  TodoListManager._internal();

  BuildContext? context;

  // 全部待处理内容
  List<TodoListItem> list = <TodoListItem>[];

  // 正在加载数据
  bool loadingData = false;

  // 正在处理的Item
  TodoListItem? handlingItem;

  void getData() {
    if (!canDealWith()) {
      return;
    }
    if (context == null) {
      return;
    }
    if (list.isEmpty) {
      // 没有数据，请求数据
      if (!loadingData) {
        loadData().then((value) {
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

  /// 是否可以进行处理
  bool canDealWith() {
    bool value = UserModel.isLogin();
    if (value == false) {
      list.clear();
      handlingItem = null;
    }
    return value;
  }

  /// 处理待完成列表
  void dealWithTodoList() {
    if (!canDealWith()) {
      return;
    }
    if (loadingData == false && handlingItem == null && list.isNotEmpty) {
      handlingItem = list.first;
      if (handlingItem != null) {
        switch (handlingItem!.type) {
          case TodoListType.none:
            // TODO: Handle this case.
            break;
          case TodoListType.waitReceiveGood:
            // TODO: Handle this case.
            break;
          case TodoListType.waitReceiveGoodByWantToBuy:
            // TODO: Handle this case.
            break;
          case TodoListType.waitSendGood:
            // TODO: Handle this case.
            break;
          case TodoListType.waitSendOffer:
            showWaitSendTradeOffer(context!);
            break;
          case TodoListType.invalidApiKey:
            showPerfectSteamMsg(context!);
            break;
          case TodoListType.invalidTradeUrl:
            showPerfectSteamMsg(context!);
            break;
          case TodoListType.invalidPublicInfo:
            showPerfectSteamMsg(context!);
            break;
        }
      }
    }
  }

  /// 加载待完成数据
  Future<List<TodoListItem>> loadData() async {
    final api = BaseNetWork.instance.openapi.getMeApi();
    Response<PackToDoList> resp = await api.todoList();
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      final result = resp.data!.data!;
      List<TodoListItem> resultList = [];
      // 填写或者更正交易链接
      final steamTradeUrl = result.steamTradeUrl ?? 0;
      // 填写或者更正key
      final steamApiKey = result.steamApiKey ?? 0;
      // 公开资料
      final publicInfo = result.publicInfo ?? 0;
      // 待支付订单数量
      // final payBill = result.payBill ?? 0;
      // 待发送的订单数量
      final sendTradeOffer = result.sendTradeOffer ?? 0;
      // 待回应的订单数量
      // final recvTradeOffer = result.recvTradeOffer ?? 0;
      // 需要令牌确认的订单数量
      // final guard = result.guard ?? 0;
      if (steamTradeUrl > 0) {
        resultList.add(TodoListItem(TodoListType.invalidTradeUrl));
      }
      if (steamApiKey > 0) {
        resultList.add(TodoListItem(TodoListType.invalidApiKey));
      }
      if (publicInfo > 0) {
        resultList.add(TodoListItem(TodoListType.invalidPublicInfo));
      }
      if (sendTradeOffer > 0) {
        resultList.add(TodoListItem(TodoListType.waitSendOffer));
      }
      return resultList;
    }
    return [];
  }

  /// 展示待发送报价弹窗
  void showWaitSendTradeOffer(BuildContext context) {
    String title = S.current.tradeOfferWaitSend;
    String content = S.current.tradeOfferWaitSendDescribe;
    if (handlingItem == null) {
      return;
    }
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
        AppDialogAction.cancel(
          title: S.current.cancel,
          onTap: () {
            AppDialog.dismiss(context, DialogPopValueCancel());
          },
        ),
        AppDialogAction.confirm(
          title: S.current.sendTradeOffer,
          onTap: () {
            AppDialog.dismiss(context, DialogPopValueOk());
            final targetRouteName = BuyOrderPage.routeName;
            if (context.router.current.path != targetRouteName) {
              context.router
                  .push(BuyOrderPageRoute(sendAllTradeOffer: true))
                  .then((value) {
                Log.d("结束此次处理流程");
                dealWithTodoList();
              });
            }
          },
        ),
      ],
    ).present(context).then((value) {
      closeDialog(value);
    });
  }

  /// 展示完善Steam信息的弹窗
  void showPerfectSteamMsg(BuildContext context) {
    String title = "";
    String content = "";
    if (handlingItem == null) {
      return;
    } else {
      if (handlingItem!.type == TodoListType.invalidApiKey) {
        title = S.current.steamApiKeyError;
        content = S.current.steamApiKeyErrorDescribe;
      } else if (handlingItem!.type == TodoListType.invalidTradeUrl) {
        title = S.current.steamTradeUrlError;
        content = S.current.steamTradeUrlErrorDescribe;
      } else if (handlingItem!.type == TodoListType.invalidPublicInfo) {
        title = S.current.steamInfoNoPublic;
        content = S.current.steamInfoNoPublicDescribe;
      } else {
        return;
      }
    }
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
        AppDialogAction.cancel(
          title: S.current.commonBtnTitleSure,
          onTap: () {
            AppDialog.dismiss(context, DialogPopValueCancel());
          },
        ),
        AppDialogAction.confirm(
          title: S.current.goToSet,
          onTap: () {
            AppDialog.dismiss(context, DialogPopValueOk());
            final targetRouteName = RouteName.steamSetting;
            if (context.router.current.path != targetRouteName) {
              context.router.pushNamed(targetRouteName).then((value) {
                Log.d("结束此次处理流程");
                dealWithTodoList();
              });
            }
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
    if (value is DialogPopValueCancel) {
      Log.d("执行下一个");
      list.remove(handlingItem);
      handlingItem = null;
      dealWithTodoList();
    } else if (value is DialogPopValueOk) {
      Log.d("进入处理流程");
      list.remove(handlingItem);
      handlingItem = null;
    }
  }
}
