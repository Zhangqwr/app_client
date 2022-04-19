import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/config_store.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/app_main/account/components/basic_button/basic_button.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/route_name.dart';
import 'package:cs2go_app/utils/extension_context_loading.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/widgets/button/button.dart';
import 'package:cs2go_app/widgets/custom_back_btn.dart';
import 'package:cs2go_app/widgets/my_tab_indicator.dart';
import 'package:cs2go_app/widgets/note.dart';
import 'package:cs2go_app/widgets/pay_select.dart';
import 'package:cs2go_app/widgets/text_field/price_text_field.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
  final List<double> _suggestCounts = ConfigStore.instance.rechargeShortcuts;
  final TextEditingController _rechargeController = TextEditingController();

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
      height: 90,
      child: Row(
        children: [
          Flexible(
            fit: FlexFit.tight,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(model.balance.insertSymbolAtStart(),
                    style: const TextStyle(color: Colors.white, fontSize: 15)),
                Text(S.of(context).walletOrderNoWithdrawalBalance,
                    style: const TextStyle(color: Colors.white, fontSize: 15)),
              ],
            ),
          ),
          Flexible(
            fit: FlexFit.tight,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(model.cashBalance.insertSymbolAtStart(),
                    style: const TextStyle(color: Colors.white, fontSize: 15)),
                Text(S.of(context).walletOrderWithdrawalBalance,
                    style: const TextStyle(color: Colors.white, fontSize: 15)),
              ],
            ),
          ),
          Flexible(
            fit: FlexFit.tight,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(model.freezeBalance.insertSymbolAtStart(),
                    style: const TextStyle(color: Colors.white, fontSize: 15)),
                Text(S.of(context).walletOrderFrozenBalance,
                    style: const TextStyle(color: Colors.white, fontSize: 15)),
              ],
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
        horizontal: Dimens.gap15,
        vertical: Dimens.gap15,
      ),
      children: [
        Wrap(
          alignment: WrapAlignment.spaceEvenly,
          spacing: spacing,
          runSpacing: spacing,
          children: _suggestCounts
              .map(
                (e) => Container(
                  width: width,
                  height: width * ration,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                    color: AppColors.textFieldBackground,
                    borderRadius: BorderRadius.all(Radius.circular(5)),
                  ),
                  child: GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    child: Text(e.toStringAsFixed(0).insertSymbolAtStart()),
                    onTap: () {
                      _rechargeController.text = e.toStringAsFixed(0);
                    },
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
                defaultUserModel.currencySymbol,
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 15,
                ),
              ),
              Gaps.hGap5,
              Expanded(
                child: PriceTextField(
                  min:
                      ConfigStore.instance.rechargeMinAmount.toStringAsFixed(0),
                  max:
                      ConfigStore.instance.rechargeMaxAmount.toStringAsFixed(0),
                  enableCurrency: false,
                  editingController: _rechargeController,
                  builder: (
                    BuildContext context,
                    TextEditingController? editingController,
                    TextInputType keyboardType,
                    List<TextInputFormatter> inputFormatters,
                    FocusNode focusNode,
                  ) {
                    return TextField(
                      controller: editingController,
                      inputFormatters: inputFormatters,
                      focusNode: focusNode,
                      keyboardType: const TextInputType.numberWithOptions(
                          signed: false, decimal: false),
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 15,
                      ),
                      decoration: InputDecoration(
                        hintText: S.of(context).walletOrderInputMoney,
                        hintMaxLines: 1,
                        border: InputBorder.none,
                      ),
                    );
                  },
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
            onPressed: () {
              showMaterialModalBottomSheet(
                context: context,
                elevation: 400,
                expand: false,
                // backgroundColor: Colors.transparent,
                builder: (context) => SizedBox(
                  height: 400,
                  child: PaySelection(
                    amount: _rechargeController.text,
                    onPay: (String payType) async {
                      context.showLoading();
                      bool? ret =
                          await recharge(_rechargeController.text.toIntOr(0));
                      context.hideLoading();
                      if (ret) {
                        // 购买成功
                        // UserModel _u = UserModel();
                        context.read<UserModel>().refreshUserInfo();
                        Navigator.pop(context);
                        toastInfo(S.current.success);
                        setState(() {});
                      } else {
                        // 购买失败
                        toastInfo(S.current.fail);
                      }
                    },
                  ),
                ),
              );
            }),
        TextButton(
          style: ButtonStyle(
              textStyle: MaterialStateProperty.all(const TextStyle(
                decoration: TextDecoration.underline,
                fontSize: 13,
                color: Colors.black,
              )),
              foregroundColor: MaterialStateProperty.all(Colors.black)),
          onPressed: () {
            NavigatorUtils.pushNamed(context, RouteName.chargeLog);
          },
          child: Text(S.of(context).walletOrderLookRechargeList),
        ),
        Gaps.vGap32,
        Note(
          title: '充值需知：',
          titleStyle: const TextStyle(
            fontSize: 14,
            color: Colors.black,
          ),
          items: [
            '1.充值余额为不可提现余额，只能用于饰品购买和求购，不可用于提现。',
            '2.充值额度为${ConfigStore.instance.rechargeMinAmount}~${ConfigStore.instance.rechargeMaxAmount}。',
            '3.充值退款将收取充值金额的1%作为退款服务费。'
          ],
          itemStyle: const TextStyle(
            color: Colors.black,
            fontSize: 13,
          ),
        )
      ],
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
              const Text(
                '提现金额',
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.color333,
                ),
              ),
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
              const Text(
                '收款账号',
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.color333,
                ),
              ),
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
            constraints: BoxConstraints(),
            margin:
                const EdgeInsets.only(top: 50, bottom: 50, left: 20, right: 20),
            child: BasicButton(
              color: AppColors.primaryYellow, //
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
