import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/requirement_checker/requirement_checker.dart';
import 'package:cs2go_app/widgets/my_wrap.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'package:settings_ui/settings_ui.dart';

Future<Seller?> getSellerInfo() async {
  final api = getOpenapi().getMeApi();
  Response<PackSeller> resp = await api.mySeller();
  if (resp.statusCode == 200 && resp.data!.code == 0) {
    return resp.data!.data!;
  }
  return null;
}

class StoreSettingPage extends StatefulWidget {
  const StoreSettingPage({Key? key}) : super(key: key);

  @override
  _StoreSettingPageState createState() => _StoreSettingPageState();
}

class _StoreSettingPageState extends State<StoreSettingPage> {
  bool _storeOpened = false;

  // 修改商家
  modifySeller(bool value) async {
    // 请求接口进行切换
    try {
      final instance = getOpenapi().getAccountApi();
      var rs = await instance.modifySeller(
        sellerParams: SellerParams((b) => b..flag = value ? 0 : 1),
      );
      if (rs.data!.code == 0) {
        setState(() {
          _storeOpened = value;
        });
      } else {}
    } catch (e) {
      Flog(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.appBackground,
        appBar: AppBar(
          title: const Text("店铺设置"),
          centerTitle: true,
          backgroundColor: AppColors.appBackground,
        ),
        body: FutureBuilder(
          future: getSellerInfo(),
          builder: (BuildContext context, AsyncSnapshot<Seller?> snapshot) {
            switch (snapshot.connectionState) {
              //如果_calculation未执行则提示：请点击开始
              case ConnectionState.waiting:
                return Stack(children: [
                  Container(
                    alignment: Alignment.center,
                    color: Colors.black,
                    height: 30,
                    margin: const EdgeInsets.only(bottom: 30),
                    child: const Text(
                      "绑定Steam遇到问题？请前往“帮助中心”“问题反馈”进行反馈",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(top: 30),
                    width: double.infinity,
                    height: double.infinity,
                    child: const Text("正在刷新",
                        style: TextStyle(color: Colors.black),
                        textAlign: TextAlign.center),
                  ) //如果_calculation正在执行则提示：加载中
                ]);

              default: //如果_calculation执行完毕
                if (snapshot.hasError) {
                  return Column(children: [
                    Container(
                      alignment: Alignment.center,
                      color: Colors.black,
                      height: 30,
                      margin: const EdgeInsets.only(bottom: 30),
                      child: const Text(
                        "绑定Steam遇到问题？请前往“帮助中心”“问题反馈”进行反馈",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(
                      // margin: EdgeInsets.only(bottom: 10, left: 10, right: 10),
                      width: double.infinity,
                      height: double.infinity,
                      child: Text("您还没有店铺信息",
                          style: TextStyle(color: Colors.black),
                          textAlign: TextAlign.center),
                    )
                  ]);
                } else {
                  return buildBody(context, snapshot.data);
                }
            }
          },
        ));
  }

  Widget buildBody(BuildContext context, Seller? seller) {
    if (seller == null || seller.state == null) {
      return Stack(children: [
        Container(
          alignment: Alignment.center,
          color: Colors.black,
          height: 30,
          margin: const EdgeInsets.only(bottom: 30),
          child: const Text(
            "绑定Steam遇到问题？请前往“帮助中心”“问题反馈”进行反馈",
            style: TextStyle(
              color: Colors.white,
              fontSize: 10,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        Container(
          margin: const EdgeInsets.only(top: 30),
          width: double.infinity,
          height: double.infinity,
          child: const Text("您还没有店铺信息",
              style: TextStyle(color: Colors.black),
              textAlign: TextAlign.center),
        )
      ]);
    } else {
      _storeOpened = (seller.state == 0);
    }
    return Stack(
      children: [
        Container(
          alignment: Alignment.center,
          color: Colors.black,
          height: 30,
          margin: const EdgeInsets.only(bottom: 30),
          child: const Text(
            "绑定Steam遇到问题？请前往“帮助中心”“问题反馈”进行反馈",
            style: TextStyle(
              color: Colors.white,
              fontSize: 10,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        Expanded(
            child: Container(
                margin: const EdgeInsets.only(bottom: 20),
                child: const Text("test"))),
        MyWrap.mySettingsList(
          [
            SettingsTile(
              trailing: Switch(
                value: _storeOpened,
                activeColor: Colors.green,
                onChanged: (value) async {
                  /// 开启时的提前校验
                  if (_storeOpened == false) {
                    final valid =
                        await RequirementLocalChecker.only(context, items: [
                      RequirementItem.account,
                      RequirementItem.steamApiKey,
                      RequirementItem.steamTradeLink,
                      RequirementItem.steamTradeLink,
                    ]).check();
                    if (!valid) {
                      return;
                    }
                  }
                  modifySeller(value);
                },
              ),
              title: '店铺状态（' + (_storeOpened ? '在线' : '离线') + '）',
              iosChevron: null,
            )
          ],
        )
      ],
    );
  }
}
