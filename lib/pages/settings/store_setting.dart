import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routeName.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/widgets/my_wrap.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:logger/logger.dart';
import 'package:openapi/openapi.dart';
import 'package:settings_ui/settings_ui.dart';


Future<Seller?> getSellerInfo() async {
  final api = getOpenapi().getMeApi();
  Response<PackSeller> resp = await api.mySeller();
  if (resp.statusCode ==200 && resp.data!.code == 0){
    return resp.data!.data!;
  }
  return null;
}

class StoreSettingPage extends StatefulWidget {
  StoreSettingPage({Key? key, this.params}) : super(key: key);
  final params;


  @override
  _StoreSettingPageState createState() => _StoreSettingPageState();
}

class _StoreSettingPageState extends State<StoreSettingPage> {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  static Logger logger = Logger();
  bool _storeOpened = false;

  // 修改商家
  modifySeller(value) async {
    // 请求接口进行切换
    try {
      final instance = getOpenapi().getAccountApi();
      var rs = await instance.modifySeller(
        sellerParams: SellerParams((b) => b
          ..flag = value?1:2
        ),
      );
      if (rs.data!.code == 0) {
        _storeOpened = value;
      }else{
      }

    } catch (e) {
      logger.e("api modifySeller: error ", e);
    }
  }


  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: AppColors.appBackground,
      key: scaffoldKey,
      appBar: AppBar(
        title: Text("店铺设置"),
        centerTitle: true,
        backgroundColor: AppColors.appBackground,
      ),
      body: FutureBuilder(
              future: getSellerInfo(),
              builder: (BuildContext context, AsyncSnapshot<Seller?> snapshot) {
                switch (snapshot.connectionState) { //如果_calculation未执行则提示：请点击开始
                  case ConnectionState.waiting: return Container(
                    margin: EdgeInsets.only(top: 20),
                    width: double.infinity,
                    height:double.infinity,
                    child: Text("正在刷新",style:TextStyle(color: Colors.black),textAlign: TextAlign.center),
                  );  //如果_calculation正在执行则提示：加载中
                  default:    //如果_calculation执行完毕
                    if (snapshot.hasError)    //若_calculation执行出现异常
                      return Container(
                        // margin: EdgeInsets.only(bottom: 10, left: 10, right: 10),
                        width: double.infinity,
                        height:double.infinity,
                        child: Text("您还没有店铺信息",style:TextStyle(color: Colors.black),textAlign: TextAlign.center),
                      );
                    else    //若_calculation执行正常完成
                      return buildBody(context, snapshot.data);
                }

              },
      )
    );
  }
  Widget buildBody(BuildContext context, Seller? seller) {
    if(seller == null || seller.state == null){
      return Container(
        margin: EdgeInsets.only(top: 20),
        width: double.infinity,
        height:double.infinity,
        child: Text("您还没有店铺信息",style:TextStyle(color: Colors.black),textAlign: TextAlign.center),
      );
    }else{
      _storeOpened = (seller.state == 1);
    }
    return MyWrap.mySettingsList(
      [
        SettingsTile(
          trailing: Switch(
            value: _storeOpened,
            activeColor: Colors.green,
            onChanged: (value) {
              modifySeller(value);
            },
          ),
          title: '店铺状态（'+(_storeOpened?'在线':'离线')+'）',
          iosChevron:null,
        )
      ],
    );
  }

}
