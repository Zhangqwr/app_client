import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Drderby extends StatefulWidget {
  Drderby({Key? key}) : super(key: key);

  @override
  _DrderbyState createState() => _DrderbyState();
}

class _DrderbyState extends State<Drderby> {
  @override
  void initState() {
    // ignore: todo
    // TODO: implement initState
    super.initState();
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
      body: Column(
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
                  height: 95,
                  width: 133,
                  alignment: Alignment.center,
                  child: Image.network(
                    'https://statics01.vs-n.cn/csgo/itemIcons/2021071910111416943776827707392.png',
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
                            'AK-47 | 血腥运动 (久经沙场)',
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
                              text: ' ¥2.10',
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
                              text: ' ¥2.10',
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
                            decoration: InputDecoration(
                              border: InputBorder.none,
                            ),
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                  RegExp("[0-9]")),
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
                          Container(
                            width: 27,
                            height: 27,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: Color(0xFFF3F4F4),
                              borderRadius: BorderRadius.circular(3),
                            ),
                            child: IconFont(
                              IconNames.icon_sanjiaoxing,
                              size: 8,
                            ),
                          ),
                          Container(
                            width: 65,
                            height: 27,
                            margin: const EdgeInsets.only(left: 5, right: 5),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: Color(0xFFF3F4F4),
                              borderRadius: BorderRadius.circular(2),
                            ),
                            child: Expanded(
                              child: Padding(
                                padding: const EdgeInsets.only(left: 5),
                                child: TextField(
                                  style: TextStyle(
                                    color: Colours.titleFontWeightBold,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  textAlign: TextAlign.center,
                                  decoration: InputDecoration(
                                    border: InputBorder.none,
                                  ),
                                  inputFormatters: [
                                    FilteringTextInputFormatter.allow(
                                      RegExp("[0-9]"),
                                    ),
                                    LengthLimitingTextInputFormatter(1),
                                  ],
                                  keyboardType: TextInputType.number,
                                  autofocus: false,
                                ),
                              ),
                            ),
                          ),
                          Container(
                            width: 27,
                            height: 27,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: Color(0xFFF3F4F4),
                              borderRadius: BorderRadius.circular(3),
                            ),
                            child: IconFont(
                              IconNames.icon_sanjiaoxing,
                              size: 8,
                            ),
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
                    height: 50.0,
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
                        fontSize: 16,
                      ),
                    ),
                    onPressed: () {
                      print('支付');
                    },
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
