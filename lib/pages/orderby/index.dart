import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:cs2go_app/widgets/numberController.dart';
import 'package:cs2go_app/widgets/pay_select.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:cs2go_app/widgets/yellowButton.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:openapi/openapi.dart';

class Orderby extends StatefulWidget {
  final int? itemId;

  Orderby({Key? key, required this.itemId}) : super(key: key);

  @override
  _OrderbyState createState() => _OrderbyState();
}

class _OrderbyState extends State<Orderby> {
  SteamItem? detailItem;

  final _text = TextEditingController();
  StateSetter? _stateSetter;

  int _quantity = 1;

  Future<Wanted?> publishWanted(
      int pay_type, int quantity, int item_id, String unitPrice) async {
    final api = getOpenapi().getWantedApi();
    try {
      Response<PackWanted> resp = await api.publishWanted(
          wantedPublishParams: WantedPublishParams((b) => b
            ..payType = 0
            ..itemId = item_id
            ..quantity = quantity
            ..unitPrice = unitPrice));
      if (resp.statusCode == 200 && resp.data!.code == 0) {
        return resp.data!.data;
      }
    } catch (e) {
      print(e);
    }
    return null;
  }

  @override
  void initState() {
    super.initState();
    _text.addListener(() {
      if (_stateSetter != null) {
        _stateSetter!(() {});
      }
    });
  }

  final api = getOpenapi().getMarketApi();

  fetchDetailData() async {
    final Response<PackSteamItem> res =
        await api.marketItemDetail(itemId: widget.itemId);
    if (res.statusCode == 200 && res.data!.code == 0) {
      final data = res.data!.data!;
      setState(() {
        detailItem = data;
      });
    }
  }

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _initPageData() async {
    // 物品详情
    final api = getOpenapi().getMarketApi();
    final Response<PackSteamItem> res =
        await api.marketItemDetail(itemId: widget.itemId);
    if (res.statusCode == 200 && res.data!.code == 0) {
      final data = res.data!.data!;
      detailItem = data;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colours.appBar_textColor,
      appBar: AppBar(
        backgroundColor: Colours.appBar_textColor,
        elevation: 0,
        title: Text('发起求购'),
        centerTitle: true,
      ),
      body: FutureBuilder(
        future: _initPageData(),
        builder: (BuildContext context, AsyncSnapshot<dynamic> snapshot) {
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
              return buildBody();
            }
          }
        },
      ),
    );
  }

  Widget buildBody() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(15.0),
          child: Row(
            children: [
              // 物品图
              Container(
                decoration: new BoxDecoration(
                  borderRadius: new BorderRadius.all(Radius.circular(6)),
                  image: new DecorationImage(
                    image: new ExactAssetImage(Assets.images.itemBg.path),
                    fit: BoxFit.fill,
                  ),
                ),
                height: 88,
                width: 133,
                alignment: Alignment.center,
                child: NetImage(
                  height: 87,
                  url: SteamUtils.buildImage(
                    withToken: detailItem!.iconUrl.toString(),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 11.0, right: 2),
                child: Container(
                  height: 88,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 210,
                        child: Text(
                          detailItem!.name.toString(),
                          maxLines: 100,
                          style: TextStyle(
                            fontSize: 16.0,
                            color: Colours.titleFontWeightBold,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
        // 最低售价 、 求购最高
        Container(
          margin: EdgeInsets.only(left: 15, right: 15, bottom: 10),
          padding: EdgeInsets.only(top: 5, bottom: 5),
          decoration: BoxDecoration(
            color: Color(0xFFF3F4F4),
            borderRadius: BorderRadius.circular(3),
          ),
          child: Flex(
            direction: Axis.horizontal,
            children: [
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    RichText(
                      text: TextSpan(
                        text: '最低售价',
                        style: TextStyle(
                          color: Colours.color_graytext,
                          fontSize: 14.0,
                        ),
                        children: <TextSpan>[
                          TextSpan(
                            text: ' ¥${detailItem!.minSellPrice.toString()}',
                            style: TextStyle(
                              color: Colours.inputIconColor,
                              fontSize: 16.0,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: 1,
                height: 15,
                child: DecoratedBox(
                  decoration: BoxDecoration(color: Color(0xFFE0E2E3)),
                ),
              ),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    RichText(
                      text: TextSpan(
                        text: '求购最高',
                        style: TextStyle(
                          color: Colours.color_graytext,
                          fontSize: 14.0,
                        ),
                        children: <TextSpan>[
                          TextSpan(
                            text: ' ¥${detailItem!.maxWantedPrice.toString()}',
                            style: TextStyle(
                              color: Colours.inputIconColor,
                              fontSize: 16.0,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        // 分割线
        Divider(height: 17, thickness: 7, color: Color(0xFFF6F8F8)),
        Container(
          margin: const EdgeInsets.only(left: 15, right: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('求购单价'),
              Container(
                height: 28,
                margin: const EdgeInsets.only(top: 10),
                child: Row(
                  children: [
                    Text(
                      '￥',
                      style: TextStyle(
                        color: Colours.titleFontWeightBold,
                        fontWeight: FontWeight.w600,
                        fontSize: 20,
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 5),
                        child: TextField(
                          controller: _text,
                          decoration: InputDecoration(
                            border: InputBorder.none,
                          ),
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(
                                RegExp('[0-9.,]+'))
                          ],
                          keyboardType: TextInputType.number,
                          autofocus: false,
                        ),
                      ),
                    )
                  ],
                ),
              ),
              // 分割线
              Divider(height: 26, thickness: 0.7),
              Container(
                height: 28,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '求购数量',
                      style: TextStyle(
                        color: Color(0xFF666666),
                        fontSize: 15,
                      ),
                    ),
                    Row(
                      children: [
                        NumberControllerWidget(
                          numText: 1,
                          addValueChanged: (num) {
                            _quantity = num;
                          },
                          removeValueChanged: (num) {
                            _quantity = num;
                          },
                          updateValueChanged: (num) {
                            _quantity = num;
                          },
                        )
                      ],
                    )
                  ],
                ),
              ),
              // 分割线
              Divider(height: 26, thickness: 0.7),
              Container(
                  margin: const EdgeInsets.only(top: 10),
                  child: StatefulBuilder(
                    builder: (BuildContext context, StateSetter stateSetter) {
                      _stateSetter = stateSetter;
                      return YellowButtonWidget(
                        text: '支付',
                        width: double.infinity,
                        onPressed: _text.text.isEmpty
                            ? null
                            : () {
                                showMaterialModalBottomSheet(
                                  context: context,
                                  elevation: 400,
                                  expand: false,
                                  // backgroundColor: Colors.transparent,
                                  builder: (context) => Container(
                                    height: 450,
                                    child: PaySelection(
                                      amount: "100",
                                      OnPay: (String payType) async {
                                        print(_quantity);
                                        print(detailItem!.id);
                                        print(_text.text);
                                        return;
                                        var ret = await publishWanted(
                                            0,
                                            _quantity,
                                            detailItem!.id,
                                            _text.text);
                                        if (ret != null && ret.status == 1) {
                                          // 购买成功
                                          Navigator.pop(context);
                                        }
                                        if (ret != null && ret.status == 0) {
                                          // 购买失败
                                          toastInfo('拉起微信付款');
                                        }
                                      },
                                    ),
                                  ),
                                );
                              },
                      );
                    },
                  )),
            ],
          ),
        )
      ],
    );
  }
}
