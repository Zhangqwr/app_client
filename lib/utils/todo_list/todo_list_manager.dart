import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/order/list/buy_order_page.dart';
import 'package:cs2go_app/pages/order/list/buy_order_waiting_receive_page.dart';
import 'package:cs2go_app/pages/order/list/sell_order_waiting_deliver_page.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/route_name.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/app_update.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/widgets/activity/zero_buy.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/dialog/dialog_pop_value.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

/// 待完成列表类型
enum TodoListType {
  none, // 没有找到对应值
  buyOrderWaitPay, // 购买订单，等待付款
  waitReceiveGood, // 等待收货
  waitSendGood, // 等待发货
  waitSendOffer, // 等待发报价（暂不处理）
  invalidApiKey, // ApiKey 失效
  invalidTradeUrl, // tradeUrl 失效
  invalidPublicInfo, // 公开资料 失效
  steamUnableToTrade, // Steam无法交易
  orderNeedSteamConfirm, // 订单需要令牌确认
  versionUpdate, // 版本更新
  zeroBuyActivity, // 0元购活动
}

extension TodoListTypeExtension on TodoListType {
  // 错误状态码，需要跟CommonFailCode一一对应
  static const statusCodes = {
    TodoListType.none: 0, // 没有找到对应值
    TodoListType.buyOrderWaitPay: 1, // 购买订单，等待付款
    TodoListType.waitReceiveGood: 2, // 等待收货
    TodoListType.waitSendGood: 3, // 等待发货
    TodoListType.waitSendOffer: 4, // 等待发报价
    TodoListType.invalidApiKey: 5, // ApiKey 失效
    TodoListType.invalidTradeUrl: 6, // tradeUrl 失效
    TodoListType.invalidPublicInfo: 7, // 公开资料 失效
    TodoListType.steamUnableToTrade: 8, // Steam无法交易
    TodoListType.orderNeedSteamConfirm: 9, // 订单需要令牌确认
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
  static final TodoListManager _instance = TodoListManager._internal();

  static TodoListManager get instance => _instance;

  ///工厂构造函数
  factory TodoListManager() {
    return _instance;
  }

  ///构造函数私有化，防止被误创建
  TodoListManager._internal();

  // 当前使用的Context
  late BuildContext currentContext;

  // 全部待处理内容
  List<TodoListItem> list = <TodoListItem>[];

  // 正在加载数据
  bool loadingData = false;

  // 正在处理的Item
  TodoListItem? handlingItem;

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
        switch (handlingItem!.type) {
          case TodoListType.none:
            // TODO: Handle this case.
            break;
          case TodoListType.waitReceiveGood:
            showWaitReceiveGoodMsg(currentContext);
            break;
          case TodoListType.waitSendGood:
            showWaitSendGoodMsg(currentContext);
            break;
          case TodoListType.waitSendOffer:
            showWaitSendTradeOffer(currentContext);
            break;
          case TodoListType.invalidApiKey:
            showPerfectSteamMsg(currentContext);
            break;
          case TodoListType.invalidTradeUrl:
            showPerfectSteamMsg(currentContext);
            break;
          case TodoListType.invalidPublicInfo:
            showPerfectSteamMsg(currentContext);
            break;
          case TodoListType.steamUnableToTrade:
            showSteamUnableToTradeMsg(currentContext);
            break;
          case TodoListType.buyOrderWaitPay:
            showWaitPayOffer(currentContext);
            break;
          case TodoListType.orderNeedSteamConfirm:
            showOrderNeedSteamConfirmMsg(currentContext);
            break;
          case TodoListType.versionUpdate:
            showVersionUpdateMsg(currentContext);
            break;
          case TodoListType.zeroBuyActivity:
            showZeroBuyDialog(currentContext);
            break;
        }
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
  Future<List<TodoListItem>> loadData(bool firstLaunch) async {
    try {
      final api = BaseNetWork.instance.openapi.getMeApi();
      Response<PackToDoList> resp = await api.todoList(
          loc: kIsWeb
              ? "web"
              : firstLaunch == true
                  ? "startup"
                  : "front");
      if (resp.statusCode == 200 && resp.data!.code == 0) {
        final result = resp.data!.data!;
        List<TodoListItem> resultList = [];

        // 1、版本更新
        final upGrade = result.upgrade ?? 0;
        if (upGrade == 1 || upGrade == 2) {
          upGradeType = upGrade;
          verNote = result.verNote ?? '';
          resultList.add(TodoListItem(TodoListType.versionUpdate));
        }

        // 2、填写或者更正交易链接
        final steamTradeUrl = result.steamTradeUrl ?? 0;
        if (steamTradeUrl > 0) {
          resultList.add(TodoListItem(TodoListType.invalidTradeUrl));
        }
        // 3、填写或者更正key
        final steamApiKey = result.steamApiKey ?? 0;
        if (steamApiKey > 0) {
          resultList.add(TodoListItem(TodoListType.invalidApiKey));
        }
        // 4、公开资料
        final publicInfo = result.publicInfo ?? 0;
        if (publicInfo > 0) {
          resultList.add(TodoListItem(TodoListType.invalidPublicInfo));
        }
        // 5、待支付数量
        final payBill = result.payBill ?? 0;
        if (payBill > 0) {
          resultList.add(TodoListItem(TodoListType.buyOrderWaitPay));
        }
        // 6、待发货数量
        final sendOrder = result.sendOrder ?? 0;
        if (sendOrder > 0) {
          resultList.add(TodoListItem(TodoListType.waitSendGood));
        }
        // 7、待收货数量
        final receiveOrder = result.recvOrder ?? 0;
        if (receiveOrder > 0) {
          resultList.add(TodoListItem(TodoListType.waitReceiveGood));
        }
        // 8、需要令牌确认
        final guard = result.guard ?? 0;
        if (guard > 0) {
          resultList.add(TodoListItem(TodoListType.orderNeedSteamConfirm));
        }
        // 9、Steam无法交易
        final trade = result.trade ?? 0;
        if (trade > 0) {
          resultList.add(TodoListItem(TodoListType.steamUnableToTrade));
        }
        // 10、0元购活动
        if (result.buyExperience != null) {
          buyExperience = result.buyExperience;
          resultList.add(TodoListItem(TodoListType.zeroBuyActivity));
        }

        return resultList;
      }
      return [];
    } catch (_) {
      return [];
    }
  }

  /// 展示待收货弹窗
  void showWaitReceiveGoodMsg(BuildContext context) {
    String title = S.current.mineMenuItemTitleWaitReceive;
    String content = S.current.needBuyOrderHandle;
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
          title: S.current.commonBtnTitleSure,
          onTap: () {
            AppDialog.dismiss(context, DialogPopValueCancel());
          },
        ),
        AppDialogAction.confirm(
          title: S.current.goToLook,
          onTap: () {
            AppDialog.dismiss(context, DialogPopValueOk());
            final targetRouteName = BuyOrderWaitingReceivePage.routeName;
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

  /// 展示待发货弹窗
  void showWaitSendGoodMsg(BuildContext context) {
    String title = S.current.mineMenuItemTitleWaitSend;
    String content = S.current.needSellOrderHandle;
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
          title: S.current.commonBtnTitleSure,
          onTap: () {
            AppDialog.dismiss(context, DialogPopValueCancel());
          },
        ),
        AppDialogAction.confirm(
          title: S.current.goToLook,
          onTap: () {
            AppDialog.dismiss(context, DialogPopValueOk());
            final targetRouteName = SellOrderWaitingDeliverPage.routeName;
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

  /// 展示待付款弹窗
  void showWaitPayOffer(BuildContext context) {
    String title = S.current.buyOrderWaitPay;
    String content = S.current.buyOrderWaitPayDesc;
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
          title: S.current.goToLook,
          onTap: () {
            AppDialog.dismiss(context, DialogPopValueOk());
            final targetRouteName = BuyOrderPage.routeName;
            if (context.router.current.path != targetRouteName) {
              context.router
                  .push(BuyOrderPageRoute(sendAllTradeOffer: false))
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

            /// 公开资料直接跳转到steam页面
            if (handlingItem!.type == TodoListType.invalidPublicInfo &&
                kIsWeb) {
              NavigatorUtils.openSteamInventoryPublicTab(context);
              dealWithTodoList();
              return;
            }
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

  /// 展示Steam无法交易的弹窗
  void showSteamUnableToTradeMsg(BuildContext context) {
    String url = "https://help.steampowered.com/faqs/view/71D3-35C2-AD96-AA3A";
    String title = S.current.steamAccountNotTrade;
    String content = S.current.steamAccountNotTradeDesc;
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
          title: S.current.commonBtnTitleSure,
          onTap: () {
            AppDialog.dismiss(context, DialogPopValueCancel());
          },
        ),
        AppDialogAction.confirm(
          title: S.current.goToLook,
          onTap: () {
            AppDialog.dismiss(context, DialogPopValueOk());
            context.router
                .push(BrowserPageRoute(
              url: url,
              useDocumentTitle: true,
              useNavigationBar: true,
            ))
                .then((value) {
              Log.d("结束此次处理流程");
              dealWithTodoList();
            });
          },
        ),
      ],
    ).present(context).then((value) {
      closeDialog(value);
    });
  }

  /// 展示版本更新弹窗
  void showVersionUpdateMsg(BuildContext context) {
    // 1代表强制更新
    bool forceUpdate = upGradeType == 1;
    String title = S.current.versionUpdate;
    // 换行标识符会被转义
    String content = verNote.replaceAll("\\n", "\n");
    if (handlingItem == null) {
      return;
    }
    AppDialog<DialogPopValue?>(
      title: title,
      barrierDismissible: !forceUpdate,
      contentWidgets: [
        Container(
          width: double.infinity,
          child: Text(
            content,
            textAlign: TextAlign.left,
          ),
        )
      ],
      actions: [
        // 不强制更新时，添加忽略按钮
        if (!forceUpdate)
          AppDialogAction.cancel(
            title: S.current.ignore,
            onTap: () {
              AppDialog.dismiss(context, DialogPopValueCancel());
            },
          ),
        AppDialogAction.confirm(
          title: S.current.updateNow,
          onTap: () {
            appUpdate();
            if (!forceUpdate) {
              AppDialog.dismiss(context, DialogPopValueCancel());
            }
          },
        ),
      ],
    ).present(context).then((value) {
      closeDialog(value);
    });
  }

  /// 展示0元购活动弹窗
  void showZeroBuyDialog(BuildContext context) {
    if (buyExperience != null) {
      ZeroBuy<DialogPopValue?>(buyExperience!, context)
          .present(context)
          .then((value) {
        // 调用关闭流程，继续处理
        closeDialog(value);
        if (value is DialogPopValueOk) {
          // 跳转到对应的页面
          NavigatorUtils.push(
            context,
            AccessoryCategoryDetailPageRoute(
              marketHashName: buyExperience?.marketHashName ?? '',
              zeroBuyActivity: true,
              activityCode: buyExperience?.activityCode,
            ),
          ).then((value) {
            Log.d("结束此次处理流程");
            dealWithTodoList();
          });
        } else {
          // 普通关闭
        }
      });
    } else {
      // 数据有误，模拟关闭，继续下一个
      closeDialog(DialogPopValueCancel());
    }
  }

  /// 展示需要Steam令牌确认的弹窗
  void showOrderNeedSteamConfirmMsg(BuildContext context) {
    String title = S.current.waitingYouConfirmToken;
    String content = S.current.needGuardConfirmDesc;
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
        AppDialogAction.confirm(
          title: S.current.commonBtnTitleSure,
          onTap: () {
            AppDialog.dismiss(context, DialogPopValueCancel());
          },
        ),
        // AppDialogAction.confirm(
        //   title: S.current.goToLook,
        //   onTap: () {
        //     AppDialog.dismiss(context, DialogPopValueCancel());
        //   },
        // ),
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
