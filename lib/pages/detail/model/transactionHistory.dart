import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:flutter/material.dart';

class transactionHistory extends StatefulWidget {
  transactionHistory({Key? key}) : super(key: key);

  @override
  _transactionHistoryState createState() => _transactionHistoryState();
}

class _transactionHistoryState extends State<transactionHistory> {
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
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 5),
                      child: Text(
                        '出售',
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    Text(
                      '2021-02-23',
                      style: TextStyle(
                        color: Color(0xFF999999),
                        fontSize: 13,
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
