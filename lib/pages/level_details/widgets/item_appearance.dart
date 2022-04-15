import 'package:cs2go_app/extensions/string.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

class ItemAppearance extends StatefulWidget {
  const ItemAppearance(
      {Key? key,
      required this.marketHashName,
      required this.appearanceList,
      required this.callBack})
      : super(key: key);

  final List<LowPriceOut> appearanceList;
  final String marketHashName;
  final Function callBack;

  @override
  _ItemAppearanceState createState() => _ItemAppearanceState();
}

class _ItemAppearanceState extends State<ItemAppearance> {
  // 子类高亮索引
  String? childIndexMarketHashName;

  @override
  void initState() {
    super.initState();
    childIndexMarketHashName = widget.marketHashName;
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text('data'),
        buildBody()
      ],
    );
    // return buildBody();
  }

  Widget buildBody() {
    return Container(
      height: 50,
      margin: const EdgeInsets.only(left: 15),
      child: ListView.builder(
        //解决无限高度问题
        shrinkWrap: true,
        //禁用滑动事件
        // physics: NeverScrollableScrollPhysics(),
        scrollDirection: Axis.horizontal,
        itemCount: widget.appearanceList.length,
        itemBuilder: (context, index) {
          final item = widget.appearanceList[index];
          return Container(
            decoration: BoxDecoration(
              color: widget.marketHashName == item.marketHashName
                  ? const Color(0xFFFFE9DB)
                  : const Color(0xFFF3F4F4),
              borderRadius: const BorderRadius.all(Radius.circular(3.0)),
            ),
            margin: const EdgeInsets.only(right: 10.0),
            padding: const EdgeInsets.only(left: 12.0, right: 12.0),
            child: InkWell(
              onTap: () {
                widget.callBack(item.marketHashName);
                childIndexMarketHashName = item.marketHashName;
                switchStatusColor(item.marketHashName);
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    item.exterior != null ? item.exterior! : '-',
                    style: TextStyle(
                      fontSize: 12,
                      color: switchStatusColor(item.marketHashName)
                          ? const Color(0xFFFF6B10)
                          : const Color(0xFF999999),
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  Text(
                    widget.appearanceList[index].lowPrice != null &&
                            item.lowPrice != null
                        ? item.lowPrice!.insertSymbolAtStart()
                        : '--',
                    style: TextStyle(
                      fontSize: 10,
                      color: switchStatusColor(item.marketHashName)
                          ? const Color(0xFFFF6B10)
                          : const Color(0xFF999999),
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  bool switchStatusColor(String? marketHashName) {
    if (marketHashName != null) {
      if (childIndexMarketHashName == marketHashName) {
        return true;
      } else {
        return false;
      }
    } else {
      return false;
    }
  }
}
