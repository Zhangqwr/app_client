import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routeName.dart';
import 'package:cs2go_app/widgets/qualityColor.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

class ListItem extends StatefulWidget {
  ListItem({Key? key, this.listItem}) : super(key: key);
  final listItem;

  @override
  _ListItemState createState() => _ListItemState();
}

class _ListItemState extends State<ListItem> {
  @override
  Widget build(BuildContext context) {
    // print(widget.listItem);
    // print('21');
    return Container(
      child: AlignedGridView.count(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemCount: widget.listItem.length,
        crossAxisCount: 2,
        crossAxisSpacing: 9,
        itemBuilder: (context, index) {
          var item = widget.listItem[index];
          return Container(
            margin: EdgeInsets.only(top: 10),
            decoration: new BoxDecoration(
              color: Colours.appBar_textColor,
              borderRadius: BorderRadius.all(Radius.circular(8.0)),
            ),
            child: InkWell(
              onTap: () {
                print(widget.listItem[index].createTime);
                // NavigatorUtils.pushNamed(context, RouteName.detail);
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
                            image:
                                new ExactAssetImage(Assets.images.itemBg.path),
                            fit: BoxFit.fill,
                          ),
                        ),
                        height: 110,
                        alignment: Alignment.center,
                        child: Image.network(
                          "https://steamcommunity-a.akamaihd.net/economy/image/" +
                              item.iconUrl,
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
                              item.exterior,
                              style: TextStyle(
                                fontSize: 11,
                                color: Colours.appBar_textColor,
                              ),
                            ),
                          ),
                        ),
                      ),
                      // 类别
                      categoryState(item),
                      // 库存
                      // Positioned(
                      //   top: 7,
                      //   right: 8,
                      //   child: Row(
                      //     children: [
                      //       IconFont(
                      //         IconNames.icon_quantity,
                      //         size: 13,
                      //         color: '#34C759',
                      //       ),
                      //       Padding(
                      //         padding: const EdgeInsets.only(
                      //           left: 3,
                      //           top: 2,
                      //         ),
                      //         child: Text(
                      //           '734',
                      //           style: TextStyle(
                      //             color: Color(0xFF34C759),
                      //             fontSize: 13,
                      //             fontWeight: FontWeight.w500,
                      //           ),
                      //         ),
                      //       )
                      //     ],
                      //   ),
                      // ),
                      // 品质
                      Positioned(
                        top: 0,
                        right: 0,
                        child: IconFont(
                          IconNames.icon_quality,
                          size: 13,
                          color: quantityColor(item),
                        ),
                      )
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 6, left: 8, right: 8),
                    child: Text(
                      item.name,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                      top: 4,
                      left: 8,
                      right: 8,
                      bottom: 8,
                    ),
                    child: Row(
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
                          widget.listItem[index].price.toString(),
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.left,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        // Container(
                        //   margin: EdgeInsets.only(left: 4),
                        //   decoration: new BoxDecoration(
                        //     color: Color(0x3330AF50),
                        //     borderRadius: BorderRadius.circular(2),
                        //   ),
                        //   alignment: Alignment.center,
                        //   child: Padding(
                        //     padding: const EdgeInsets.only(
                        //       left: 5,
                        //       right: 5,
                        //       top: 3,
                        //       bottom: 3,
                        //     ),
                        //     child: Text(
                        //       widget.listItem[index].setPriceTicks,
                        //       style: TextStyle(
                        //         color: Color(0xFF30AF50),
                        //         fontSize: 11,
                        //       ),
                        //     ),
                        //   ),
                        // ),
                      ],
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

  // 判断物品类别
  Widget categoryState(item) {
    var content;
    if (item.quality == 'StatTrak™' || item.quality == '★ StatTrak™') {
      content = Positioned(
        top: 6,
        left: 6,
        child: Container(
          child: Image.asset(
            Assets.images.home.st.path,
            height: 21,
          ),
        ),
      );
    } else if (item.quality == '纪念品') {
      content = Positioned(
        top: 6,
        left: 6,
        child: Container(
          child: Image.asset(
            Assets.images.home.keepsake.path,
            height: 21,
          ),
        ),
      );
    } else {
      content = Text('');
    }
    return content;
  }
}
