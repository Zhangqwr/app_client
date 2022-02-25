import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routeName.dart';
import 'package:cs2go_app/widgets/convenient_button.dart';
import 'package:cs2go_app/widgets/note.dart';
import 'package:cs2go_app/widgets/pay_select.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';

class WalletPage extends StatefulWidget {
  WalletPage({Key? key, this.params}) : super(key: key);
  final params;

  @override
  _WalletPageState createState() => _WalletPageState();
}

class _WalletPageState extends State<WalletPage> with TickerProviderStateMixin {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  static Logger logger = Logger();
  late TabController _tabController = TabController(length: 2, vsync: this);
  final List<double> _suggestCounts = [10, 20, 30, 50, 100, 200];

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<bool> recharge(int amount) async {
    final api = getOpenapi().getAccountApi();
    try {
      Response<PackBool> resp = await api.recharge(
          accountRecharge: AccountRecharge((b) => b
            ..payType = 0
            ..amount = amount));
      if (resp.statusCode == 200 && resp.data!.code == 0) {
        return true;
      }
    } catch (e) {
      print(e);
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      key: scaffoldKey,
      appBar: AppBar(
          title: Text("我的钱包"),
          centerTitle: true,
          backgroundColor: AppColors.appBackground,
          //   actionsIconTheme: IconThemeData(color: Colors.blue,opacity: 0.6),
          actions: [
            Center(
              child:
                  SelectableText("明细", textAlign: TextAlign.center, onTap: () {
                toastInfo("11");
              }, style: TextStyle(color: AppColors.linkText)),
            )
          ]),
      body: Column(
        children: [
          SizedBox(
            height: Dimens.gap_dp15,
          ),
          buildBaseInfoWidget(context),
          TabBar(
            controller: _tabController,
            tabs: [
              Tab(
                text: '充值',
              ),
              Tab(
                text: '提现',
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
      color: Colors.black,
      alignment: Alignment.center,
      padding: EdgeInsets.only(bottom: 50, left: 20, right: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ConvenientButton(
            children: [
              Text(model.balance,
                  style: TextStyle(color: Colors.white, fontSize: 15)),
              Text("不可提现余额",
                  style: TextStyle(color: Colors.white, fontSize: 15)),
            ],
            onTap: () {
              toastInfo('不可提现余额');
            },
          ),
          ConvenientButton(
            children: [
              Text(model.cashBalance,
                  style: TextStyle(color: Colors.white, fontSize: 15)),
              Text("可提现余额",
                  style: TextStyle(color: Colors.white, fontSize: 15)),
            ],
            onTap: () {
              toastInfo('可提现余额');
            },
          ),
          ConvenientButton(
            children: [
              Text(model.freezeBalance,
                  style: TextStyle(color: Colors.white, fontSize: 15)),
              Text("冻结余额", style: TextStyle(color: Colors.white, fontSize: 15)),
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
    var spacing = Dimens.gap_dp15;
    double width =
        (media.size.width - (columns - 1) * spacing - 2 * Dimens.gap_dp15) /
            columns;
    double ration = 0.7;
    return Padding(
      padding: EdgeInsets.all(Dimens.gap_dp15),
      child: ListView(
        children: [
          Text('选择充值额度'),
          Wrap(
            alignment: WrapAlignment.spaceEvenly,
            spacing: Dimens.gap_dp15,
            runSpacing: Dimens.gap_dp15,
            children: _suggestCounts
                .map((e) => Container(
                      width: width,
                      height: width * ration,
                      color: Colors.blueGrey,
                      alignment: Alignment.center,
                      child: Text("￥" + "$e"),
                    ))
                .toList(),
          ),
          TextField(
            keyboardType:
                TextInputType.numberWithOptions(signed: false, decimal: false),
            decoration: InputDecoration(hintText: '请输入充值金额', hintMaxLines: 1),
          ),
          ElevatedButton(
            onPressed: () {
              showMaterialModalBottomSheet(
                context: context,
                elevation: 400,
                expand: false,
                // backgroundColor: Colors.transparent,
                builder: (context) => Container(
                  height: 400,
                  child: PaySelection(
                    amount: "100",
                    OnPay: (String payType) async {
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
                        toastInfo('充值失败');
                      }
                    },
                  ),
                ),
              );
            },
            child: Text('确认'),
          ),
          TextButton(
            onPressed: () {
              NavigatorUtils.pushNamed(context, RouteName.chargeLog);
            },
            child: Text('查看充值记录'),
          ),
          Note(
            title: '充值须知',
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
      padding: EdgeInsets.all(Dimens.gap_dp15),
      child: ListView(
        children: [
          Row(
            children: [
              Text('提现金额'),
              SizedBox(
                width: Dimens.gap_dp15,
              ),
              Flexible(
                flex: 1,
                child: TextField(
                  decoration:
                      InputDecoration(hintText: '最多提现￥' + model.cashBalance),
                ),
              )
            ],
          ),
          Row(
            children: [
              Text('收款账户'),
              SizedBox(
                width: Dimens.gap_dp15,
              ),
              Flexible(
                flex: 1,
                child: TextField(
                  controller:
                      TextEditingController(text: model.user!.cashAccount),
                  decoration: InputDecoration(hintText: '请输入本人支付宝账号'),
                ),
              )
            ],
          ),
          Text("服务费：0.0"),
          ElevatedButton(
            onPressed: () {},
            child: Text('确认'),
          ),
          TextButton(
            onPressed: () {},
            child: Text('查看提现记录'),
          ),
          Note(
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
