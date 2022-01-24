import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/pages/market/model/goods_filter_section_item.dart';
import 'package:cs2go_app/provider/market_filter_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

// 点击单个item时的回调（外部控制对应的操作）
typedef void OnClickFilterResultClick(GoodsFilterSectionItem model);

/// 展示筛选结果的组件
class FilterResult extends StatefulWidget {
  final MarketFilterModel filterModel;
  final GestureTapCallback onResetMethod;
  final OnClickFilterResultClick onClickFilterResultClick;

  const FilterResult(
      {Key? key,
      required this.filterModel,
      required this.onResetMethod,
      required this.onClickFilterResultClick})
      : super(key: key);

  @override
  _FilterResultState createState() => _FilterResultState();
}

class _FilterResultState extends State<FilterResult> {
  @override
  Widget build(BuildContext context) {
    if (widget.filterModel.selectedItems.length > 0) {
      return Container(
        height: 45,
        child: Stack(
          children: [
            _initFilterTabItem(widget.filterModel),
            // Positioned(
            //   width: 20,
            //   right: 50,
            //   top: 0,
            //   bottom: 0,
            //   child: Container(
            //     decoration: BoxDecoration(
            //       gradient: LinearGradient(
            //         begin: Alignment.centerLeft,
            //         end: Alignment.centerRight,
            //         colors: [
            //           Color(0xB3FFFFFF),
            //           Colors.white,
            //         ],
            //       ),
            //     ),
            //   ),
            // ),
            Positioned(
              right: 0,
              top: 0,
              bottom: 0,
              width: 50,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  widget.onResetMethod();
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      '重置',
                      style: TextStyle(
                          color: Colours.ADColor("#737478"), fontSize: 11),
                    ),
                    SizedBox(
                      width: 16,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    } else {
      return Container();
    }
  }

  /// 初始化筛选器的每一个tabBar的每一个item ,主要用于[_initTabBar]
  Widget _initFilterTabItem(MarketFilterModel model) {
    return Container(
        margin: EdgeInsets.only(right: 50),
        child: MasonryGridView.count(
          padding: EdgeInsets.fromLTRB(16, 0, 20, 0),
          itemCount: model.selectedItems.length,
          scrollDirection: Axis.horizontal,
          crossAxisCount: 1,
          mainAxisSpacing: 5,
          crossAxisSpacing: 2,
          //交叉轴间距
          itemBuilder: (context, index) {
            final itemModel = model.selectedItems[index];
            return GestureDetector(
              onTap: () {
                if (shouldShowDelete(itemModel)) {
                  widget.onClickFilterResultClick(itemModel);
                }
              },
              child: Container(
                  margin: EdgeInsets.symmetric(vertical: 10),
                  padding: EdgeInsets.symmetric(horizontal: 6),
                  alignment: Alignment.center,
                  height: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(2),
                    border: Border.all(
                      color: Colours.ADColor("#757575"),
                      width: 0.5,
                      style: BorderStyle.solid,
                    ),
                  ),
                  child: Row(
                    children: [
                      Text(
                        '${showTitle(itemModel)}',
                        style: TextStyle(color: Colours.ADColor("#14181C")),
                      ),
                      if (shouldShowDelete(itemModel)) Gaps.hGap5,
                      if (shouldShowDelete(itemModel))
                        IconFont(
                          IconNames.icon_close,
                          size: 9,
                        )
                    ],
                  )),
            );
          },
        ));
  }

  /// 是否应该展示删除按钮
  bool shouldShowDelete(GoodsFilterSectionItem itemModel) {
    if (itemModel.singleSelect != null && itemModel.singleSelect == true) {
      return false;
    }
    return true;
  }

  String showTitle(GoodsFilterSectionItem itemModel) {
    if (itemModel.privacy_name != null && itemModel.privacy_name!.length > 0) {
      // (示例：全部+匕首)
      return itemModel.title + itemModel.privacy_name!;
    }
    return itemModel.title;
  }
}
