import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/accessory.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

class buildItemSell extends StatefulWidget {
  buildItemSell({Key? key, required this.marketHashName}) : super(key: key);

  final String marketHashName;

  @override
  _buildItemSellState createState() => _buildItemSellState();
}

class _buildItemSellState extends State<buildItemSell> {
  List<Market>? list;

  final api = getOpenapi().getMarketApi();

  // 物品出售列表
  fetchSellList() async {
    final api = getOpenapi().getMarketApi();
    Response<PageMarket> resp =
        await api.marketItemList(marketHashName: widget.marketHashName);
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      final data = resp.data!.items;
      setState(() {
        list = data.asList();
      });
    }
  }

  @override
  void initState() {
    super.initState();
    fetchSellList();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (list!.length > 0) {
      return ListView.builder(
        scrollDirection: Axis.vertical,
        padding: EdgeInsets.all(10.0),
        reverse: false,
        primary: true,
        shrinkWrap: true,
        itemCount: list!.length,
        cacheExtent: 30.0,
        physics: new ClampingScrollPhysics(),
        itemBuilder: (context, i) => new Container(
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
                            image:
                                new ExactAssetImage(Assets.images.itemBg.path),
                            fit: BoxFit.fill,
                          ),
                        ),
                        height: 74,
                        width: 103,
                        alignment: Alignment.center,
                        child: Image.network(
                          SteamUtils.buildImage(
                              withToken: list![i].iconUrl.toString()),
                          height: 60,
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
                                '￥' + list![i].price.toString(),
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
                                      image: NetworkImage(
                                        list![i].userAvatar.toString(),
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(left: 8.0),
                                  child: Text(list![i].userName.toString()),
                                )
                              ],
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                  MaterialButton(
                    color: Color(0xFFFFBB34),
                    disabledElevation: 0,
                    elevation: 0,
                    height: 30.0,
                    minWidth: 50,
                    highlightElevation: 0,
                    splashColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    textColor: Colours.titleFontWeightBold,
                    child: Text(
                      '购买',
                      style: TextStyle(
                        fontSize: 13,
                      ),
                    ),
                    onPressed: () {
                      // NavigatorUtils.pushNamed(context, RouteName.orderby);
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
                      value: list![i].exteriorValue != null
                          ? list![i].exteriorValue!.toDouble()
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
    } else {
      return Text('');
    }
  }
}
