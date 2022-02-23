import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/pages/levelDetails/widgets/tickList.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:cs2go_app/widgets/yellowButton.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';

import '../../../models/view_model/user_model.dart';

class wantToBuy extends StatefulWidget {
  wantToBuy({Key? key, required this.itemId}) : super(key: key);

  final int itemId;

  @override
  _wantToBuyState createState() => _wantToBuyState();
}

Future<PageWanted?> fetchwantToBuyList(itemId) async {
  final api = getOpenapi().getWantedApi();
  Response<PageWanted> resp = await api.openWanted(itemId: itemId);
  if (resp.statusCode == 200 && resp.data!.code == 0) {
    return resp.data;
  }
  return null;
}

class _wantToBuyState extends State<wantToBuy> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: FutureBuilder(
        future: fetchwantToBuyList(widget.itemId),
        builder: (BuildContext context, AsyncSnapshot<PageWanted?> snapshot) {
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

  Widget buildBody(BuildContext context, PageWanted? summery) {
    UserModel model = Provider.of<UserModel>(context);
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
                        child: NetImage(
                          height: 60,
                          url: SteamUtils.buildImage(
                            withToken: summery.items[i].itemIcon.toString(),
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
                                '￥' + summery.items[i].amount.toString(),
                                style: TextStyle(
                                  color: Color(0xFFFFBB34),
                                  fontSize: 17,
                                ),
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                  Row(
                    children: [
                      Text(
                        'x ${summery.items[i].remainNum.toString()}',
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(left: 15),
                        child: YellowButtonWidget(
                          text: '供应',
                          width: 50,
                          height: 30,
                          onPressed: model.isMe(summery.items[i].accountId)
                              ? null
                              : () {
                                  showModalBottomSheet(
                                    context: context,
                                    backgroundColor: Colors.white,
                                    isScrollControlled: true,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.only(
                                        topLeft: Radius.circular(10.0),
                                        topRight: Radius.circular(10.0),
                                      ),
                                    ),
                                    builder: (BuildContext context) {
                                      return SizedBox(
                                        height: 700,
                                        child: Container(
                                          margin: EdgeInsets.all(15),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                '求购供应',
                                                style: TextStyle(
                                                  color: Colours
                                                      .titleFontWeightBold,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 17,
                                                ),
                                              ),
                                              Container(
                                                margin:
                                                    EdgeInsets.only(top: 10),
                                                child: Row(
                                                  children: [
                                                    // 物品图
                                                    Container(
                                                      decoration:
                                                          new BoxDecoration(
                                                        borderRadius:
                                                            new BorderRadius
                                                                    .all(
                                                                Radius.circular(
                                                                    6)),
                                                        image:
                                                            new DecorationImage(
                                                          image:
                                                              new ExactAssetImage(
                                                                  Assets
                                                                      .images
                                                                      .itemBg
                                                                      .path),
                                                          fit: BoxFit.fill,
                                                        ),
                                                      ),
                                                      height: 88,
                                                      width: 133,
                                                      alignment:
                                                          Alignment.center,
                                                      child: NetImage(
                                                        height: 60,
                                                        url: SteamUtils
                                                            .buildImage(
                                                          withToken: summery
                                                              .items[i].itemIcon
                                                              .toString(),
                                                        ),
                                                      ),
                                                    ),
                                                    Expanded(
                                                      child: Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                    .only(
                                                                left: 11.0),
                                                        child: Container(
                                                          height: 83,
                                                          child: Column(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Container(
                                                                child: Text(
                                                                  summery
                                                                      .items[i]
                                                                      .itemName
                                                                      .toString(),
                                                                  maxLines: 100,
                                                                  style:
                                                                      TextStyle(
                                                                    fontSize:
                                                                        16.0,
                                                                    color: Colours
                                                                        .titleFontWeightBold,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500,
                                                                  ),
                                                                ),
                                                              ),
                                                              Padding(
                                                                padding:
                                                                    const EdgeInsets
                                                                            .only(
                                                                        bottom:
                                                                            3),
                                                                child: Row(
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .spaceBetween,
                                                                  children: [
                                                                    Text(
                                                                        '￥' +
                                                                            summery.items[i].amount
                                                                                .toString(),
                                                                        style: TextStyle(
                                                                            color:
                                                                                Colours.inputIconColor,
                                                                            fontSize: 16.0)),
                                                                    Text(
                                                                        '求购数量 ${summery.items[i].remainNum.toString()} 件'),
                                                                  ],
                                                                ),
                                                              )
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              Container(
                                                height: 530,
                                                child: Tick_listItem(
                                                  id: summery.items[i].id,
                                                  itemName: summery
                                                      .items[i].itemName
                                                      .toString(),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      );
                                    },
                                  );
                                },
                        ),
                      ),
                    ],
                  )
                ],
              ),
              // 分割线
              Divider(height: 26, thickness: 0.4),
            ],
          ),
        ),
      );
    }
  }
}
