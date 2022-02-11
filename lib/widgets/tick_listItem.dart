import 'package:built_collection/src/list.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/widgets/accessory.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:openapi/openapi.dart';

class Tick_listItem extends StatefulWidget {
  Tick_listItem({Key? key, required this.itemName}) : super(key: key);
  final String itemName;

  @override
  _Tick_listItemState createState() => _Tick_listItemState();
}

Future<BuiltList<SteamInventory>?> fetchGetSteamInventoryList() async {
  final api = getOpenapi().getSteamInventoryApi();
  Response<PageSteamInventory> resp = await api.getSteamInventory();
  if (resp.statusCode == 200 && resp.data!.code == 0) {
    return resp.data!.items;
  }
  return null;
}

class _Tick_listItemState extends State<Tick_listItem> {
  // 子类高亮索引
  int childIndex = 0;
  int totalInventory = 0;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 8.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '我的库存',
                style: TextStyle(
                  color: Colours.titleFontWeightBold,
                  fontWeight: FontWeight.w500,
                  fontSize: 17,
                ),
              ),
              Text(
                '（0/${totalInventory}）',
                style: TextStyle(
                  color: Colours.ADColor("#666666"),
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
        Container(
          height: 460,
          child: Scaffold(
            body: FutureBuilder(
              future: fetchGetSteamInventoryList(),
              builder: (BuildContext context,
                  AsyncSnapshot<BuiltList<SteamInventory>?> snapshot) {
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
                    totalInventory = snapshot.data!.length;
                    return buildBody(context, snapshot.data);
                  }
                }
              },
            ),
          ),
        ),
        MaterialButton(
          color: Color(0xFFFFBB34),
          disabledElevation: 0,
          elevation: 0,
          height: 40.0,
          minWidth: double.infinity,
          highlightElevation: 0,
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          textColor: Colours.titleFontWeightBold,
          onPressed: () {},
          child: Text(
            '供应',
            style: TextStyle(
              fontSize: 14,
            ),
          ),
        ),
      ],
    );
  }

  Widget buildBody(BuildContext context, data) {
    return ListView(
      children: [
        AlignedGridView.count(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: data.length,
          crossAxisCount: 2,
          crossAxisSpacing: 9,
          itemBuilder: (context, index) {
            return Container(
              margin: EdgeInsets.only(bottom: 10),
              decoration: new BoxDecoration(
                border: Border.all(
                  color: childIndex == index
                      ? Color(0xFFFFBB34)
                      : Colors.transparent,
                  width: 1,
                ),
                boxShadow: [BoxShadow(color: Color(0x1A000000), blurRadius: 2)],
                color: Colours.appBar_textColor,
                borderRadius: BorderRadius.all(Radius.circular(9.0)),
              ),
              child: InkWell(
                onTap: () {
                  setState(() {
                    childIndex = index;
                  });
                },
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Stack(
                      alignment: Alignment.center,
                      children: <Widget>[
                        Container(
                          decoration: new BoxDecoration(
                            borderRadius: new BorderRadius.only(
                              topLeft: Radius.circular(8),
                              topRight: Radius.circular(8),
                            ),
                            image: new DecorationImage(
                              image: new ExactAssetImage(
                                  Assets.images.itemBg.path),
                              fit: BoxFit.fill,
                            ),
                          ),
                          height: 110,
                          alignment: Alignment.center,
                          child: Image.network(
                            data[index].iconUrlLarge,
                            height: 100,
                          ),
                        ),
                        // 外观
                        Positioned(
                          left: 4,
                          bottom: 5,
                          child: Container(
                            decoration: new BoxDecoration(
                              color: Colours.qualityColor,
                              borderRadius:
                                  BorderRadius.all(Radius.circular(8.0)),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.only(
                                  left: 5, right: 5, top: 1, bottom: 2),
                              child: Text(
                                data[index]['exterior'],
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Colours.appBar_textColor,
                                ),
                              ),
                            ),
                          ),
                        ),
                        // 类别
                        Positioned(
                          top: 6,
                          left: 6,
                          child: Container(
                            child: Image.asset(
                              Assets.images.home.keepsake.path,
                              height: 21,
                            ),
                          ),
                        ),
                        // 品质
                        Positioned(
                          top: 0,
                          right: 0,
                          child: IconFont(
                            IconNames.icon_quality,
                            size: 13,
                            color: '#EA4A4B',
                          ),
                        )
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.only(left: 7, right: 7, top: 5),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            margin: EdgeInsets.only(top: 4),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 4),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Flexible(
                                        flex: 1,
                                        child: AccessoryAbrasion(
                                          value: 0.3,
                                          enableText: true,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.only(top: 6, bottom: 5),
                            child: Text(
                              data[index]['name'],
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                          Container(
                            padding:
                                EdgeInsets.only(top: 1, bottom: 7, right: 5),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      '￥',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: Colours.titleFontWeightBold,
                                      ),
                                    ),
                                    Text(
                                      data[index]['priceSteam'],
                                      overflow: TextOverflow.ellipsis,
                                      textAlign: TextAlign.left,
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                                childIndex == index
                                    ? IconFont(
                                        IconNames.icon_select,
                                        size: 10,
                                        color: '#FFBB34',
                                      )
                                    : Text('')
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
