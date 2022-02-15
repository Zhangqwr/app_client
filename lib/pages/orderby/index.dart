import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/widgets/numberController.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:openapi/openapi.dart';

class Drderby extends StatefulWidget {
  final int itemId;

  Drderby({Key? key, required this.itemId}) : super(key: key);

  @override
  _DrderbyState createState() => _DrderbyState();
}

class _DrderbyState extends State<Drderby> {
  SteamItem? detailItem;

  final _text = TextEditingController();

  @override
  void initState() {
    super.initState();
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
                child: Image.network(
                  detailItem!.iconUrlLarge.toString(),
                  height: 87,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 11.0),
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
                          numText: '1',
                          addValueChanged: (num) {
                            print(num);
                          },
                          removeValueChanged: (num) {
                            print(num);
                          },
                          updateValueChanged: (num) {},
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
                child: MaterialButton(
                  color: Color(0xFFFFBB34),
                  disabledElevation: 0,
                  elevation: 0,
                  height: 40.0,
                  minWidth: double.infinity,
                  highlightElevation: 0,
                  splashColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  textColor: Colours.titleFontWeightBold,
                  shape: RoundedRectangleBorder(
                    // 圆角矩形
                    borderRadius: BorderRadius.all(Radius.circular(5)),
                  ),
                  child: Text(
                    '支付',
                    style: TextStyle(
                      fontSize: 14,
                    ),
                  ),
                  onPressed: () {
                    if (_text.text.isEmpty) {
                      toastInfo('请输入求购单价');
                    } else {
                      print('支付');
                    }
                  },
                ),
              ),
            ],
          ),
        )
      ],
    );
  }
}
