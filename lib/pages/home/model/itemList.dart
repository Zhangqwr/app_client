import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routeName.dart';
import 'package:cs2go_app/widgets/listItem.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'package:dio/dio.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

// class ItemListModel extends ViewStateRefreshListModel<ItemList> {
//   @override
//   Future<List<ItemList>> loadData({int pageNum = 1}) async {
//     final api = getOpenapi().getMeApi();
//     Response<PageFollowMarket> resp =
//         await api.followMarketList(page: pageNum, size: 20);
//     if (resp.statusCode == 200 && resp.data!.code == 0) {
//       return resp.data!.items.asList();
//     }
//     return [];
//   }
// }

class ItemListPages extends StatefulWidget {
  ItemListPages({Key? key}) : super(key: key);

  @override
  _ItemListState createState() => _ItemListState();
}

class _ItemListState extends State<ItemListPages> {
  // final ItemListModel model = ItemListModel();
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
              ],
            ),
            // 物品列表
            ListItem()
          ],
        ),
      ),
    );
  }
}
