import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:flutter/material.dart';

class wantToBuy extends StatefulWidget {
  wantToBuy({Key? key}) : super(key: key);

  @override
  _wantToBuyState createState() => _wantToBuyState();
}

class _wantToBuyState extends State<wantToBuy> {
  final List list = [
    {
      'img':
          'https://statics01.vs-n.cn/csgo/itemIcons/2021071910111416943776827707392.png',
      'price': '10.99',
    },
    {
      'img':
          'https://statics01.vs-n.cn/csgo/itemIcons/2021071910111416943776827707392.png',
      'price': '10.99',
    }
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      scrollDirection: Axis.vertical,
      padding: EdgeInsets.all(10.0),
      reverse: false,
      primary: true,
      shrinkWrap: true,
      itemCount: list.length,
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
                        borderRadius: new BorderRadius.all(Radius.circular(6)),
                        image: new DecorationImage(
                          image: new ExactAssetImage(Assets.images.itemBg.path),
                          fit: BoxFit.fill,
                        ),
                      ),
                      height: 74,
                      width: 103,
                      alignment: Alignment.center,
                      child: Image.network(
                        list[i]['img'],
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
                              '￥' + list[i]['price'],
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
                      'x 2',
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(left: 15),
                      padding: const EdgeInsets.only(
                          left: 13, right: 13, top: 5, bottom: 5),
                      decoration: new BoxDecoration(
                        color: Color(0xFFFFBB34),
                        borderRadius: BorderRadius.all(Radius.circular(3.0)),
                      ),
                      child: Text(
                        '供应',
                        style: TextStyle(
                          fontSize: 13,
                        ),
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
