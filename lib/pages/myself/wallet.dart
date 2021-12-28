import 'package:app_client/models/view_model/user_model.dart';
import 'package:app_client/routes/navigator_util.dart';
import 'package:app_client/routes/routeName.dart';
import 'package:app_client/widgets/toast.dart';
import 'package:flutter/material.dart';
import 'package:app_client/constants/colors.dart';
import 'package:logger/logger.dart';
import 'package:provider/provider.dart';


class WalletPage extends StatefulWidget {
  WalletPage({Key? key, this.params}) : super(key: key);
  final params;

  @override
  _WalletPageState createState() => _WalletPageState();
}

class _WalletPageState extends State<WalletPage> {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  static Logger logger = Logger();


  @override
  Widget build(BuildContext context) {
    var model = Provider.of<UserModel>(context);
    return Scaffold(
      // backgroundColor: AppColors.appBackground,
      key: scaffoldKey,
      appBar: AppBar(
        title: Text("我的钱包"),
        centerTitle: true,
        backgroundColor: AppColors.appBackground,
        //   actionsIconTheme: IconThemeData(color: Colors.blue,opacity: 0.6),
        actions:[
          IconButton(
            onPressed: () {
              NavigatorUtils.pushNamed(context, RouteName.mySettings);
            },
            icon: const Icon(Icons.recommend),
          ),
        ]
      ),
      body: SafeArea(
        child: Container(
        child: Flex(
          direction: Axis.horizontal,
          children:[
            MaterialButton(
                onPressed: () {
                  toastInfo('不可提现余额');
                },
                child:Column(
                    children: <Widget>[
                      // _user!.balance!+_user!.nonCashBalance!+_user!.freezeBalance!
                      Text( model.user!.balance!.toString() ),
                      Text("不可提现余额"),
                    ]
                )
            ),
            MaterialButton(
                onPressed: () {
                  toastInfo('可提现余额');
                },
                child:Column(
                    children: <Widget>[
                      Text( model.user!.nonCashBalance!.toString() ),
                      Text("可提现余额"),
                    ]
                )
            ),
            MaterialButton(
                onPressed: () {
                  toastInfo('冻结，请稍后');
                },
                child:Column(
                    children: <Widget>[
                      Text( model.user!.freezeBalance!.toString() ),
                      Text("冻结余额"),
                    ]
                )
            ),
          ]

        ),
        ),
      ),
    );
  }

}
