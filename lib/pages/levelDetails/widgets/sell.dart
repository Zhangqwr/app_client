import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_abrasion.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:cs2go_app/widgets/pay_select.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:cs2go_app/widgets/yellowButton.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';

Future<bool> buyMarket(String strPayType, int market_id) async {
  final api = getOpenapi().getMarketApi();
  int payType = 0;
  if (strPayType == "wechat") {
    payType = 1;
  }
  if (strPayType == "alipay") {
    payType = 2;
  }
  final MarketBuyIn marketBuyIn = MarketBuyIn(
    (b) => b
      ..payType = payType
      ..marketId = market_id,
  );
  try {
    Response<PackBool> resp = await api.buy(marketBuyIn: marketBuyIn);
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      return true;
    }
  } catch (e) {
    print(e);
  }

  return false;
}

class buildItemSell extends StatefulWidget {
  buildItemSell({Key? key, required this.marketHashName}) : super(key: key);

  final String marketHashName;

  @override
  _buildItemSellState createState() => _buildItemSellState();
}

Future<PageMarket?> fetchSellList(marketHashName) async {
  final api = getOpenapi().getMarketApi();
  Response<PageMarket> resp =
      await api.marketItemList(marketHashName: marketHashName);
  if (resp.statusCode == 200 && resp.data!.code == 0) {
    return resp.data;
  }
  return null;
}

class _buildItemSellState extends State<buildItemSell> {
  static Logger logger = Logger();

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: FutureBuilder(
        future: fetchSellList(widget.marketHashName),
        builder: (BuildContext context, AsyncSnapshot<PageMarket?> snapshot) {
          if (snapshot.connectionState == ConnectionState.none ||
              snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: CircularProgressIndicator(
                color: AppColors.primaryYellow,
              ),
            );
          } else {
            if (snapshot.hasError) {
              return Center(
                child: Text('页面初始化错误'),
              );
            } else {
              return buildBody(context, snapshot.data);
            }
          }
        },
      ),
    );
  }

  ImageProvider avatar_url(String url) {
    if (url.isEmpty) {
      return AssetImage(Assets.images.home.headPic.path);
    }
    return NetworkImage(url);
  }

  Widget buildBody(BuildContext context, PageMarket? summery) {
    if (summery!.items.length <= 0) {
      return Center(
        child: Text('暂无数据'),
      );
    } else {
      return ListView.builder(
        scrollDirection: Axis.vertical,
        padding: EdgeInsets.all(10.0),
        reverse: false,
        primary: true,
        shrinkWrap: true,
        itemCount: summery.items.length,
        cacheExtent: 30.0,
        physics: new ClampingScrollPhysics(),
        itemBuilder: (context, i) {
          final item = summery.items[i];
          return Container(
            child: InkWell(
              onTap: () {
                NavigatorUtils.push(
                  context,
                  SecondaryDetailsRoute(goodsId: item.id),
                );
              },
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Row(
                        children: [
                          Container(
                            decoration: new BoxDecoration(
                              borderRadius:
                                  new BorderRadius.all(Radius.circular(6)),
                              image: new DecorationImage(
                                image: new ExactAssetImage(
                                    Assets.images.itemBg.path),
                                fit: BoxFit.fill,
                              ),
                            ),
                            height: 74,
                            width: 103,
                            alignment: Alignment.center,
                            child: NetImage(
                              height: 60,
                              url: SteamUtils.buildImage(
                                withToken: item.iconUrl.toString(),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 15),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 6),
                                  child: Text(
                                    '￥' + item.price.toString(),
                                    style: TextStyle(
                                      color: Color(0xFFFFBB34),
                                      fontSize: 17,
                                    ),
                                  ),
                                ),
                                Row(
                                  children: [
                                    Container(
                                      width: 24,
                                      height: 24,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.all(
                                          Radius.circular(150),
                                        ),
                                        image: DecorationImage(
                                          // FileImage 本地图片   、NetworkImage 网络  、AssetImage资源
                                          image: avatar_url(
                                            item.userAvatar.toString(),
                                          ),
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(left: 8.0),
                                      child: Text(item.userName.toString()),
                                    )
                                  ],
                                )
                              ],
                            ),
                          )
                        ],
                      ),
                      YellowButtonWidget(
                        text: '购买',
                        width: 50,
                        height: 30,
                        onPressed: () {
                          // NavigatorUtils.pushNamed(context, RouteName.orderby);
                          showMaterialModalBottomSheet(
                            context: context,
                            elevation: 400,
                            expand: false,
                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(6.0)),
                            ),
                            // backgroundColor: Colors.transparent,
                            builder: (context) => Container(
                              height: 450,
                              child: PaySelection(
                                amount: item.price.toString(),
                                OnPay: (String payType) async {
                                  logger.i("pay: ${payType}");
                                  var ret = await buyMarket(payType, item.id);
                                  if (ret) {
                                    // 购买成功
                                    Navigator.pop(context);
                                  } else {
                                    // 购买失败
                                    toastInfo('购买失败');
                                  }
                                },
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),

                  /// 磨损、印花
                  Row(
                    children: [
                      Flexible(
                        flex: 1,
                        child: AccessoryAbrasion(
                          value: item.exteriorValue != null
                              ? item.exteriorValue!.toDouble()
                              : 0,
                          enableText: true,
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 6),
                              child: Column(
                                children: [
                                  Image.asset(
                                    Assets.images.printing.path,
                                    height: 18,
                                  ),
                                  Text(
                                    '100%',
                                    style: TextStyle(
                                      color: Color(0xFF666666),
                                      fontSize: 10,
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                  // 分割线
                  Divider(height: 26, thickness: 0.4),
                ],
              ),
            ),
          );
        },
      );
    }
  }

  // 物品状态
  Widget myOperatingState(accountId, item) {
    var _userModel = Provider.of<UserModel>(context);
    if (accountId.toString() != _userModel.user!.id.toString()) {
      return YellowButtonWidget(
        text: '购买',
        width: 50,
        height: 30,
        onPressed: () {
          showMaterialModalBottomSheet(
            context: context,
            elevation: 400,
            expand: false,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(6.0)),
            ),
            // backgroundColor: Colors.transparent,
            builder: (context) => Container(
              height: 450,
              child: PaySelection(
                amount: item.price.toString(),
                OnPay: (String payType) async {
                  logger.i("pay: ${payType}");
                  var ret = await buyMarket(payType, item.id);
                  if (ret) {
                    // 购买成功
                    Navigator.pop(context);
                  } else {
                    // 购买失败
                    toastInfo('购买失败');
                  }
                },
              ),
            ),
          );
        },
      );
    } else {
      return YellowButtonWidget(
        text: '改价',
        width: 50,
        height: 30,
        onPressed: () {
          toastInfo('改价...');
        },
      );
    }
  }
}
