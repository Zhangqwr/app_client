import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/app_main/account/components/basic_button/basic_button.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/route_name.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/payment_utils.dart';
import 'package:cs2go_app/widgets/convenient_button.dart';
import 'package:cs2go_app/widgets/custom_back_btn.dart';
import 'package:cs2go_app/widgets/my_tab_indicator.dart';
import 'package:cs2go_app/widgets/note.dart';
import 'package:cs2go_app/widgets/pay_select.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';

/// 我的钱包页面
class WalletPage extends StatefulWidget {
  const WalletPage({Key? key}) : super(key: key);

  @override
  _WalletPageState createState() => _WalletPageState();
}

class _WalletPageState extends State<WalletPage> with TickerProviderStateMixin {
  late final TabController _tabController =
      TabController(length: 2, vsync: this);
  late final _rechargeController = TextEditingController(text: _suggestCounts[0].toString());
  final List<int> _suggestCounts = [10, 20, 30, 50, 100, 200];
  int selectedIndex = 0;

  bool isProcessing = false; // 处理中

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<bool> recharge(int amount) async {
    final api = BaseNetWork.instance.openapi.getAccountApi();
    try {
      Response<PackBool> resp = await api.recharge(
          accountRecharge: AccountRecharge((b) => b
            ..payType = 0
            ..amount = amount));
      if (resp.statusCode == 200 && resp.data!.code == 0) {
        return true;
      }
    } catch (e) {
      Log.d(e);
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    var media = MediaQuery.of(context);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
          leading: const CustomBackButton(),
          title: Text(S.of(context).mineMenuItemTitleWallet),
          centerTitle: true,
          backgroundColor: AppColors.appBackground,
          //   actionsIconTheme: IconThemeData(color: Colors.blue,opacity: 0.6),
          actions: [
            GestureDetector(
              onTap: () {
                NavigatorUtils.pushNamed(context, RouteName.flowLog);
              },
              child: Container(
                padding: const EdgeInsets.only(right: 16),
                child: Center(
                    child: Text(
                  S.of(context).walletOrderDetail,
                  style: const TextStyle(
                      fontSize: 14,
                      color: AppColors.color000,
                      fontWeight: fontWeightMedium),
                )),
              ),
            )
          ]),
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
                buildWithdrawWidget(context),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget buildBaseInfoWidget(BuildContext context) {
    var model = Provider.of<UserModel>(context);
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: Assets.images.walletHeader,
          fit: BoxFit.cover,
        ),
      ),
      alignment: Alignment.center,
      padding: const EdgeInsets.only(top: 50, bottom: 50, left: 20, right: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ConvenientButton(
            children: [
              Text(model.balance.insertSymbolAtStart(),
                  style: const TextStyle(color: Colors.white, fontSize: 15)),
              Text(S.of(context).walletOrderNoWithdrawalBalance,
                  style: const TextStyle(color: Colors.white, fontSize: 15)),
            ],
            onTap: () {
              toastInfo('不可提现余额');
            },
          ),
          ConvenientButton(
            children: [
              Text(model.cashBalance.insertSymbolAtStart(),
                  style: const TextStyle(color: Colors.white, fontSize: 15)),
              Text(S.of(context).walletOrderWithdrawalBalance,
                  style: const TextStyle(color: Colors.white, fontSize: 15)),
            ],
            onTap: () {
              toastInfo('可提现余额');
            },
          ),
          ConvenientButton(
            children: [
              Text(model.freezeBalance.insertSymbolAtStart(),
                  style: const TextStyle(color: Colors.white, fontSize: 15)),
              Text(S.of(context).walletOrderFrozenBalance,
                  style: const TextStyle(color: Colors.white, fontSize: 15)),
            ],
            onTap: () {
              toastInfo('冻结余额');
            },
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
        (media.size.width - (columns - 1) * spacing - 2 * spacing) / columns;
    double ration = 0.7;
    return Padding(
      padding: EdgeInsets.all(spacing),
      child: ListView(
        children: [
          Wrap(
            alignment: WrapAlignment.spaceEvenly,
            spacing: spacing,
            runSpacing: spacing,
            children: _suggestCounts.asMap().entries
                .map((e) => GestureDetector(
                onTap: () {
                  _rechargeController.text = e.value.toString();
                  setState(() {
                    selectedIndex = e.key;
                  });
                },
                child:Container(
                      width: width,
                      height: width * ration,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          color: AppColors.greyBlock,
                          borderRadius: const BorderRadius.all(Radius.circular(8.0)),
                          border: Border.all(
                            color: selectedIndex==e.key?AppColors.primaryYellow:AppColors.greyBlock,
                            width: 2,
                          )),
                      child: Text("${e.value}".insertSymbolAtStart(),style: TextStyle(color:selectedIndex==e.key?AppColors.primaryYellow:Colors.black),),
                    )))
                .toList(),
          ),
          TextField(
            controller: _rechargeController,
            keyboardType: const TextInputType.numberWithOptions(
                signed: false, decimal: false),
            decoration: InputDecoration(
              hintText: S.of(context).walletOrderInputMoney,
              hintMaxLines: 1,
              prefixText: defaultUserModel.currencySymbol,
            ),
          ),
          Container(
            margin:
                const EdgeInsets.only(top: 50, bottom: 50, left: 20, right: 20),
            child: BasicButton(
              color: isProcessing
                  ? AppColors.disabledBtn
                  : AppColors.primaryYellow, //
              onPressed: () async {
                /// TODO: 条件校验
                openPaySelectView(context: context, amount: _rechargeController.text, businessType: 1, onPay: (String payType) async {
                  switch(payType){
                    case "callBalancePay":
                      bool? ret = await recharge(int.parse(_rechargeController.text));
                      if (ret) {
                        Provider.of<UserModel>(context, listen: false)
                            .refreshUserInfo();
                        Navigator.pop(context);
                        setState(() {});
                      } else {
                        toastInfo('充值失败');
                      }
                      break;
                    case "callAlipay":
                      break;
                    case "callApplePay":
                      break;
                    case "callWechatPay":
                      break;
                    default:
                      toastInfo('充值失败');
                      break;
                  }

                });
              },
              title: S.of(context).commonBtnTitleSure,
            ),
          ),
          TextButton(
            style: ButtonStyle(
                textStyle: MaterialStateProperty.all(const TextStyle(
                  decoration: TextDecoration.underline,
                )),
                foregroundColor: MaterialStateProperty.all(Colors.black)),
            onPressed: () {
              NavigatorUtils.pushNamed(context, RouteName.chargeLog);
            },
            child: Text(S.of(context).walletOrderLookRechargeList),
          ),
          const Note(
            title: '充值需知：',
            items: [
              '1.充值余额为不可提现余额，只能用于饰品购买和求购，不可用于提现。',
              '2.充值额度为10~xxxxxx。',
              '3.充值退款将收取充值金额的1%作为退款服务费。'
            ],
          )
        ],
      ),
    );
  }

  Widget buildWithdrawWidget(BuildContext context) {
    var model = Provider.of<UserModel>(context);
    return Padding(
      padding: const EdgeInsets.all(Dimens.gap15),
      child: ListView(
        children: [
          Row(
            children: [
              const Text('提现金额'),
              const SizedBox(
                width: Dimens.gap15,
              ),
              Flexible(
                flex: 1,
                child: TextField(
                  decoration: InputDecoration(
                      hintText:
                          '最多可提' + model.cashBalance.insertSymbolAtStart()),
                ),
              )
            ],
          ),
          Row(
            children: [
              const Text('收款账号'),
              const SizedBox(
                width: Dimens.gap15,
              ),
              Flexible(
                flex: 1,
                child: TextField(
                  controller:
                      TextEditingController(text: model.user!.cashAccount),
                  decoration: const InputDecoration(hintText: '请输入本人支付宝账号'),
                ),
              )
            ],
          ),
          Row(
            children: [
              const Text('服务费'),
              const SizedBox(
                width: Dimens.gap15,
              ),
              Flexible(
                flex: 1,
                child: Text("0".insertSymbolAtStart(),
                    style: const TextStyle(color: AppColors.primaryYellow)),
              )
            ],
          ),
          Container(
            margin:
                const EdgeInsets.only(top: 50, bottom: 50, left: 20, right: 20),
            child: BasicButton(
              color: isProcessing
                  ? AppColors.disabledBtn
                  : AppColors.primaryYellow, //
              onPressed: () async {
                /// TODO: 条件校验

                showMaterialModalBottomSheet(
                  context: context,
                  elevation: 400,
                  expand: false,
                  // backgroundColor: Colors.transparent,
                  builder: (context) => SizedBox(
                    height: 400,
                    child: PaySelection(
                      amount: "100",
                      channels:[],
                      onPay: (String payType) async {
                        bool? ret = await recharge(100);
                        if (ret) {
                          // 购买成功
                          // UserModel _u = UserModel();
                          Provider.of<UserModel>(context, listen: false)
                              .refreshUserInfo();
                          Navigator.pop(context);
                          setState(() {});
                        } else {
                          // 购买失败
                          toastInfo('取现失败');
                        }
                      },
                    ),
                  ),
                );
              },
              title: S.of(context).commonBtnTitleConfirm,
            ),
          ),
          TextButton(
            onPressed: () {},
            child: const Text('查看提现记录'),
          ),
          const Note(
            title: '提现须知',
            items: [
              '1.提现限额 10~xxxx，单日最多提现 x 次',
              '2.提现手续费 1%，最低2元，向上取整',
              '3.支付宝提现将在2小时内到账',
              '4. 注意：支付宝收款账号必须与实名信息匹配，否则提现失败',
            ],
          )
        ],
      ),
    );
  }
}
