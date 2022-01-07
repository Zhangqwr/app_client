import 'package:app_client/constants/colors.dart';
import 'package:app_client/constants/dimens.dart';
import 'package:app_client/models/view_model/user_model.dart';
import 'package:app_client/routes/navigator_util.dart';
import 'package:app_client/routes/routeName.dart';
import 'package:app_client/widgets/column_button.dart';
import 'package:app_client/widgets/toast.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: AppColors.appBackground,
      key: scaffoldKey,
      appBar: AppBar(
          title: Text("我的钱包"),
          centerTitle: true,
          backgroundColor: AppColors.appBackground,
          //   actionsIconTheme: IconThemeData(color: Colors.blue,opacity: 0.6),
          actions: [
            IconButton(
              onPressed: () {
                NavigatorUtils.pushNamed(context, RouteName.mySettings);
              },
              icon: const Icon(Icons.recommend),
            ),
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
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        ColumnButton(
          children: [
            Text(model.user!.balance!.toString()),
            Text("不可提现余额"),
          ],
          onTap: () {
            toastInfo('不可提现余额');
          },
        ),
        ColumnButton(
          children: [
            Text(model.user!.nonCashBalance!.toString()),
            Text("可提现余额"),
          ],
          onTap: () {
            toastInfo('可提现余额');
          },
        ),
        ColumnButton(
          children: [
            Text(model.user!.freezeBalance!.toString()),
            Text("冻结余额"),
          ],
          onTap: () {
            toastInfo('冻结余额');
          },
        ),
      ],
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
            onPressed: () {},
            child: Text('确认'),
          ),
          TextButton(
            onPressed: () {},
            child: Text('查看充值记录'),
          ),
        ],
      ),
    );
  }

  Widget buildWithdrawWidget(BuildContext context) {
    return ListView(
      children: [],
    );
  }
}
