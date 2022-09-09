import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/business_type.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/extensions/asset_gen_image.dart';
import 'package:cs2go_app/extensions/build_context.dart';
import 'package:cs2go_app/extensions/object.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/config_store.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/browser/invisible_paysolution_webview_page.dart';
import 'package:cs2go_app/pages/stocks/mixins/appbar_builder.dart';
import 'package:cs2go_app/pages/wallet/withdraw_form.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/route_name.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/payment_channel.dart';
import 'package:cs2go_app/utils/payment_utils.dart';
import 'package:cs2go_app/utils/tool/event_tracker_wallet.dart';
import 'package:cs2go_app/widgets/button/button.dart';
import 'package:cs2go_app/widgets/custom_gesture_detector.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/dialog/dialog_pop_value.dart';
import 'package:cs2go_app/widgets/my_tab_indicator.dart';
import 'package:cs2go_app/widgets/note.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:decimal/decimal.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

/// 我的钱包页面
class WalletPage extends StatefulWidget with AppbarBuilder {
  const WalletPage({Key? key}) : super(key: key);

  @override
  _WalletPageState createState() => _WalletPageState();
}

class _WalletPageState extends State<WalletPage> with TickerProviderStateMixin {
  late final TabController _tabController =
      TabController(length: 2, vsync: this);

  /// 充值输入框控制器
  final TextEditingController _rechargeController = TextEditingController();

  /// 选中的充值档位
  int selectedRechargeGear = -1;
  UserModel? user;

  @override
  void initState() {
    super.initState();

    /// 上报充值、提现切换（布局改变时要及时更换）
    eventTrackerTabChange();
    _tabController.addListener(() {
      final value = _tabController.index == _tabController.animation!.value;
      // 防止点击造成两次回调
      if (value == true) {
        eventTrackerTabChange();
      }
    });
  }

  /// 上报充值、提现切换（布局改变时要及时更换）
  void eventTrackerTabChange() async {
    if (_tabController.index == 0) {
      // 充值页面展示
      EventTrackerWallet.showRechargePage();
    } else if (_tabController.index == 1) {
      // 提现页面展示
      EventTrackerWallet.showWithdrawPage();
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  bool rechargeEnabled() {
    bool rs = false;
    if (_rechargeController.text.isEmpty) {
      return rs;
    } else {
      try {
        Decimal money = Decimal.parse(_rechargeController.text);
        rs = money.compareTo(Decimal.parse(
                        ConfigStore.instance.rechargeMinAmountString)) <
                    0 ||
                money.compareTo(Decimal.parse(
                        ConfigStore.instance.rechargeMaxAmountString)) >
                    0
            ? false
            : true;
      } catch (e) {
        return false;
      }
    }
    return rs;
  }

  Future<String> recharge(
      String amount, int payType, int paymentChannelId) async {
    final api = BaseNetWork.instance.openapi.getAccountApi();
    try {
      Response<PackStr> resp = await api.recharge(
          accountRecharge: AccountRecharge((b) => b
            ..paymentChannelId = paymentChannelId
            ..payType = payType
            ..amount = amount));
      if (resp.statusCode == 200 && resp.data!.code == 0) {
        return resp.data!.data!;
      }
    } catch (e) {
      Log.d(e);
    }
    return "failed";
  }

  @override
  Widget build(BuildContext context) {
    setState(() {
      user = context.read<UserModel>();
    });
    var media = MediaQuery.of(context);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: widget.buildAppbar(
        context,
        S.of(context).mineMenuItemTitleWallet,
        actions: [
          widget.buildAppbarTextAction(
            title: S.of(context).walletOrderDetail,
            action: () {
              NavigatorUtils.pushNamed(context, RouteName.flowLog);
            },
          )
        ],
      ),
      body: Column(
        children: [
          buildBaseInfoWidget(context),
          TabBar(
            indicator: MyUnderlineTabIndicator(
                borderSide: const BorderSide(
                    width: 2.0, color: AppColors.primaryYellow),
                insets: const EdgeInsets.only(bottom: 0),
                width: media.size.width / 4,
                start: media.size.width / 8),
            indicatorColor: AppColors.primaryYellow,
            labelColor: AppColors.primaryYellow,
            unselectedLabelColor: AppColors.linkText,
            controller: _tabController,
            tabs: [
              Tab(
                text: S.of(context).walletOrderRecharge,
              ),
              Tab(
                text: S.of(context).walletOrderWithdrawal,
              ),
            ],
          ),
          Flexible(
            flex: 1,
            child: TabBarView(
              controller: _tabController,
              children: [
                buildChargeWidget(context),
                buildWithdrawWidget(context, user!),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget buildBaseInfoWidget(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: Assets.images.walletHeader.toImageProvider,
          fit: BoxFit.cover,
        ),
      ),
      height: 90,
      child: Row(
        children: [
          Flexible(
            fit: FlexFit.tight,
            child: CustomGestureDetector(
              onTap: () {
                showBalanceDescMsg(context, S.current.balanceNoWithdrawal,
                    S.current.balanceNoWithdrawalDesc);
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(user!.balance.insertSymbolAtStart(),
                      style:
                          const TextStyle(color: Colors.white, fontSize: 17)),
                  Container(
                      width: double.infinity,
                      child: Text(S.current.balanceNoWithdrawal,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              color: Colors.white.withOpacity(0.8),
                              fontSize: 13))),
                ],
              ),
            ),
          ),
          Flexible(
            fit: FlexFit.tight,
            child: CustomGestureDetector(
              onTap: () {
                showBalanceDescMsg(context, S.current.balanceWithdrawal,
                    S.current.balanceWithdrawalDesc);
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(user!.cashBalance.insertSymbolAtStart(),
                      style:
                          const TextStyle(color: Colors.white, fontSize: 17)),
                  Container(
                      width: double.infinity,
                      child: Text(S.of(context).balanceWithdrawal,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              color: Colors.white.withOpacity(0.8),
                              fontSize: 13))),
                ],
              ),
            ),
          ),
          Flexible(
            fit: FlexFit.tight,
            child: CustomGestureDetector(
              onTap: () {
                showBalanceDescMsg(context, S.current.balanceFrozen,
                    S.current.balanceFrozenDesc);
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(user!.freezeBalance.insertSymbolAtStart(),
                      style:
                          const TextStyle(color: Colors.white, fontSize: 17)),
                  Container(
                      width: double.infinity,
                      child: Text(S.of(context).balanceFrozen,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              color: Colors.white.withOpacity(0.8),
                              fontSize: 13))),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildChargeWidget(BuildContext context) {
    var media = MediaQuery.of(context);
    var columns = 3;
    var spacing = Dimens.gap10;
    double width =
        (media.size.width - (columns - 1) * spacing - 2 * Dimens.gap15) /
            columns;
    double ration = 0.68;
    return ListView(
      padding: const EdgeInsets.symmetric(
        horizontal: Dimens.screenPadding,
        vertical: Dimens.screenPadding,
      ),
      children: [
        Wrap(
          alignment: WrapAlignment.start,
          spacing: spacing,
          runSpacing: spacing,
          children: ConfigStore.instance.rechargeShortcuts
              .asMap()
              .entries
              .map(
                (e) => GestureDetector(
                  onTap: () {
                    _rechargeController.text = e.value.toStringAsFixed(0);
                    setState(() {
                      selectedRechargeGear = e.key;
                    });
                  },
                  child: Container(
                    width: width,
                    height: width * ration,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.greyBlock,
                      borderRadius:
                          const BorderRadius.all(Radius.circular(8.0)),
                      border: Border.all(
                        color: selectedRechargeGear == e.key
                            ? AppColors.primaryYellow
                            : AppColors.textFieldBackground,
                        width: 2,
                      ),
                    ),
                    child: Text(
                        e.value.toStringAsFixed(0).insertSymbolAtStart(),
                        style: TextStyle(
                            color: selectedRechargeGear == e.key
                                ? AppColors.primaryYellow
                                : Colors.black)),
                  ),
                ),
              )
              .toList(),
        ),
        Gaps.vGap10,
        SizedBox(
          height: 40,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                user!.currency().toCurrencySymbol(),
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 15,
                ),
              ),
              Gaps.hGap5,
              Expanded(
                child: TextField(
                  controller: _rechargeController,
                  inputFormatters: [LengthLimitingTextInputFormatter(5)],
                  onChanged: (value) {
                    setState(() {
                      selectedRechargeGear = -1;
                    });
                  },
                  keyboardType: const TextInputType.numberWithOptions(
                    signed: false,
                    decimal: true,
                  ),
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 15,
                  ),
                  decoration: InputDecoration(
                    hintText: S.of(context).walletOrderInputMoney +
                        "（${ConfigStore.instance.rechargeMinAmountString}~${ConfigStore.instance.rechargeMaxAmountString.insertSymbolAtEnd()}）",
                    hintMaxLines: 1,
                    border: InputBorder.none,
                  ),
                ),
              ),
            ],
          ),
        ),
        Container(
          height: 1,
          color: AppColors.textFieldBackground,
        ),
        Gaps.vGap32,
        AppButton.positive(
          height: 42,
          alignment: Alignment.center,
          text: S.current.commonBtnTitleSure,
          enabled: rechargeEnabled(),
          onPressed: () {
            /// TODO: 条件校验
            if (!rechargeEnabled()) {
              return;
            }
            EventTrackerWallet.startRecharge();
            openPaySelectView(
                context: context,
                amount: _rechargeController.text,
                businessType: BusinessTypeEnum.recharge,
                payChannels: [
                  PayChannel.paySolution,
                  PayChannel.paySolutionTrueMoney,
                ],
                onPay: (int payType, String payFunction, int paymentChannelId,
                    String currency) async {
                  EventTrackerWallet.confirmRecharge();
                  switch (payFunction) {
                    case "callAlipay":
                      context.showLoading();
                      String? ret = await recharge(
                          _rechargeController.text, payType, paymentChannelId);
                      context.hideLoading();
                      if (ret.isNotEmpty) {
                        // 打开浏览器
                        await launch(
                          ret,
                          forceSafariVC: false,
                          forceWebView: false,
                        );
                        Navigator.pop(context);
                        setState(() {});
                      } else {
                        toastInfo(S.current.success);
                      }
                      break;
                    case "callApplePay":
                      break;
                    case "callWechatPay":
                      break;
                    case "callServerPaySolution":
                      context.showLoading();

                      /// 获取支付网址
                      String? ret = await recharge(
                          _rechargeController.text, payType, paymentChannelId);
                      if (ret.isEmpty || ret == "failed") {
                        context.hideLoading();
                        return;
                      }

                      /// 获取支付二维码
                      String? qr;
                      try {
                        final resp = await BaseNetWork.instance.openapi
                            .getAccountApi()
                            .rechargeQR(
                              accountRecharge: AccountRecharge((b) => b
                                ..paymentChannelId = paymentChannelId
                                ..payType = payType
                                ..amount = _rechargeController.text),
                            );

                        context.hideLoading();
                        if (resp.data?.code != 0) {
                          toastInfo(resp.data?.msg ?? S.current.unknownError);
                          return;
                        }
                        qr = resp.data?.data;
                      } catch (e) {
                        context.hideLoading();
                        toastInfo(e.asErrorString());
                      }
                      if (qr == null) {
                        return;
                      }

                      NavigatorUtils.push(
                          context,
                          PromptPayPageRoute(
                            qrcode: qr,
                            url: ret,
                            currency: currency,
                            businessType: BusinessTypeEnum.recharge.typeCode,
                          )).then((data) async {
                        /// 刷新
                        await user?.refreshUserInfo();
                        setState(() {
                          user = context.read<UserModel>();
                        });
                      });
                      break;
                    case "callPaySolution":
                      context.showLoading();
                      String? ret = await recharge(
                          _rechargeController.text, payType, paymentChannelId);
                      context.hideLoading();
                      if (ret.isNotEmpty && ret != "failed") {
                        if (kIsWeb) {
                          NavigatorUtils.push(
                              context, BrowserPageRoute(url: ret));
                          return;
                        }
                        // 打开webview
                        Navigator.push(
                            context,
                            PageRouteBuilder(
                              opaque: false,
                              pageBuilder: (_, __, ___) =>
                                  InvisiblePaySolutionWebViewPage(ret),
                            )).then((data) async {
                          if (data == "failed") {
                            toastInfo(S.current.fail);
                            return;
                          }

                          String qrCode =
                              (data as String?)!.replaceAll("\"", "");

                          /// 打开二维码页面
                          Navigator.pop(context);
                          NavigatorUtils.push(
                                  context,
                                  PromptPayPageRoute(
                                      qrcode: qrCode,
                                      url: ret,
                                      currency: currency,
                                      businessType:
                                          BusinessTypeEnum.recharge.typeCode))
                              .then((data) async {
                            /// 刷新
                            await user?.refreshUserInfo();
                            setState(() {
                              user = context.read<UserModel>();
                            });
                          });
                        });
                      } else {
                        toastInfo(S.current.fail);
                      }
                      break;
                    case "callPaySolutionTrueMoney":
                      context.showLoading();
                      // 2.发起
                      String? ret = await recharge(
                          _rechargeController.text, payType, paymentChannelId);
                      context.hideLoading();
                      if (ret.isNotEmpty && ret != "failed") {
                        if (kIsWeb) {
                          NavigatorUtils.push(
                              context, BrowserPageRoute(url: ret));
                          return;
                        }
                        NavigatorUtils.push(
                                context,
                                TrueMoneyPageRoute(
                                    money: _rechargeController.text,
                                    currency: currency,
                                    businessType:
                                        BusinessTypeEnum.recharge.typeCode))
                            .then((data) async {
                          /// 刷新
                          await user?.refreshUserInfo();
                          setState(() {
                            user = context.read<UserModel>();
                          });
                        });
                      } else {
                        toastInfo(S.current.fail);
                      }
                      break;
                    default:
                      toastInfo(S.current.fail);
                      break;
                  }
                });
          },
        ),
        // 查看充值记录按钮
        TextButton(
          style: ButtonStyle(
            textStyle: MaterialStateProperty.all(
              const TextStyle(
                decoration: TextDecoration.underline,
                fontSize: 13,
                color: Colors.black,
              ),
            ),
            foregroundColor: MaterialStateProperty.all(Colors.black),
          ),
          onPressed: () {
            NavigatorUtils.pushNamed(context, RouteName.chargeLog);
          },
          child: Text(S.of(context).walletOrderLookRechargeList),
        ),
        Gaps.vGap32,
        Note(
          title: S.current.rechargeNote,
          titleStyle: const TextStyle(
            fontSize: 14,
            color: Colors.black,
          ),
          items: [
            S.current.rechargeNote1,
            S.current.rechargeNote2(
              ConfigStore.instance.rechargeMinAmountString,
              ConfigStore.instance.rechargeMaxAmountString.insertSymbolAtEnd(),
            ),
            S.current.rechargeNote3,
          ],
          itemStyle: const TextStyle(
            color: Colors.black,
            fontSize: 13,
          ),
        )
      ],
    );
  }

  Widget buildWithdrawWidget(BuildContext context, UserModel user) {
    return ListView(
      padding: const EdgeInsets.all(Dimens.gap15),
      children: [
        WithdrawForm(
          onChanged: (double amount, UserModel newUser) {
            setState(() {
              user = newUser;
            });
          },
          user: user,
        ),
        // 查看提现记录按钮
        TextButton(
          style: ButtonStyle(
            textStyle: MaterialStateProperty.all(
              const TextStyle(
                decoration: TextDecoration.underline,
                fontSize: 13,
                color: Colors.black,
              ),
            ),
            foregroundColor: MaterialStateProperty.all(Colors.black),
          ),
          onPressed: () {
            NavigatorUtils.pushNamed(context, RouteName.withdrawLog);
          },
          child: Text(
            S.current.showWithdrawLog,
            style: const TextStyle(color: AppColors.color333),
          ),
        ),
        // 提现须知
        Note(
          title: S.current.withdrawNote,
          titleStyle: const TextStyle(
            fontSize: 14,
            color: Colors.black,
          ),
          items: [
            S.current.withdrawNote1(
                "฿" + ConfigStore.instance.withdrawMinAmount.toString(),
                "฿" + ConfigStore.instance.withdrawMaxAmount.toString(),
                ConfigStore.instance.withdrawRate * 100,
                "฿" + ConfigStore.instance.withdrawRateMinFee.toString()),
            S.current.withdrawNote2(3, 5),
            S.current.withdrawNote3 + S.current.contactCustomerService
          ],
          itemStyle: const TextStyle(
            color: Colors.black,
            fontSize: 13,
          ),
        )
      ],
    );
  }

  /// 展示各种余额介绍弹窗
  void showBalanceDescMsg(BuildContext context, String title, String content) {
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
            AppDialog.dismiss(context, DialogPopValueOk());
          },
        ),
      ],
    ).present(context).then((value) {});
  }
}
