import 'package:flutter/material.dart';
import 'package:cs2go_app/constants/colors.dart';

class ItemList extends StatefulWidget {
  ItemList({Key? key}) : super(key: key);

  @override
  _ItemListState createState() => _ItemListState();
}

class _ItemListState extends State<ItemList> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            Row(
              children: [
                Text(
                  '精选饰品',
                  style: TextStyle(
                    color: Colours.titleFontWeightBold,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                Expanded(
                  child: Text(''), // 中间用Expanded控件
                ),
                Text(
                  '更多',
                  style: TextStyle(
                    color: Colours.titleTitleBold,
                    fontSize: 12,
                  ),
                ),
                // Icon(
                //   Icons.arrow_right,
                //   color: Colours.titleTitleBold,
                // ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
