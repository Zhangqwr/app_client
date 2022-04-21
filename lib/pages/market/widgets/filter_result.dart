import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/pages/market/model/filter_selected_item.dart';
import 'package:cs2go_app/provider/market_filter_model.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/utils/tool/event_tracker_page_name.dart';
import 'package:cs2go_app/widgets/custom_gesture_detector.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

// 点击单个item时的回调（外部控制对应的操作）
typedef OnClickFilterResultClick = void Function(FilterSelectedItem model);

/// 展示筛选结果的组件
class FilterResult extends StatefulWidget {
  final MarketFilterModel filterModel;
  final GestureTapCallback onResetMethod;
  final OnClickFilterResultClick onClickFilterResultClick;
  final double? menuHeight;
  final PageNameEnum pageName;
  final bool byFilterResult;

  const FilterResult(
      {Key? key,
      required this.filterModel,
      required this.onResetMethod,
      required this.onClickFilterResultClick,
      this.menuHeight,
      required this.pageName,
      required this.byFilterResult})
      : super(key: key);

  @override
  _FilterResultState createState() => _FilterResultState();
}

class _FilterResultState extends State<FilterResult> {
  @override
  Widget build(BuildContext context) {
    return Visibility(
        visible: widget.filterModel.selectedItems.isNotEmpty,
        child: SizedBox(
          height: widget.menuHeight ?? 45,
          child: Row(
            children: [
              _initFilterTabItem(widget.filterModel),
              Container(
                constraints: const BoxConstraints(minWidth: 50),
                child: CustomGestureDetector(
                  onTap: () {
                    EventTrackerCommonFilter.clickFilterPanelReset(
                        widget.pageName,
                        widget.filterModel.selectedItems.length,
                        widget.byFilterResult);
                    widget.filterModel.resetAllSelected();
                    widget.onResetMethod();
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      const SizedBox(
                        width: 16,
                      ),
                      Text(
                        S.of(context).commonBtnTitleReset,
                        style: const TextStyle(
                            color: AppColors.color333, fontSize: 11),
                      ),
                      const SizedBox(
                        width: 16,
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
        ));
  }

  /// 初始化筛选器的每一个tabBar的每一个item ,主要用于[_initTabBar]
  Widget _initFilterTabItem(MarketFilterModel model) {
    return Expanded(
      child: MasonryGridView.count(
        padding: const EdgeInsets.fromLTRB(16, 0, 20, 0),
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
                widget.filterModel.cancelSelectedItem(itemModel);
                widget.onClickFilterResultClick(itemModel);
              }
            },
            child: Container(
                margin: const EdgeInsets.symmetric(vertical: 10),
                padding: const EdgeInsets.symmetric(horizontal: 6),
                alignment: Alignment.center,
                height: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.colorE7,
                  borderRadius: BorderRadius.circular(2),
                ),
                child: Row(
                  children: [
                    Text(
                      showTitle(itemModel),
                      style: const TextStyle(
                          color: AppColors.color333, fontSize: 10),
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
      ),
    );
  }

  /// 是否应该展示删除按钮
  bool shouldShowDelete(FilterSelectedItem itemModel) {
    final commonData = itemModel.commonData;
    if (itemModel.isSpecialData == false && commonData != null) {
      if (commonData.singleSelect == true &&
          commonData.forbidManualCancel == true) {
        return false;
      }
    }

    return true;
  }

  String showTitle(FilterSelectedItem itemModel) {
    final commonData = itemModel.commonData;
    final specialData = itemModel.specialData;
    if (itemModel.isSpecialData == false) {
      if (commonData != null) {
        if (commonData.privacyName != null &&
            commonData.privacyName!.isNotEmpty) {
          // (示例：全部+匕首)
          return commonData.title + commonData.privacyName!;
        }
        return commonData.title;
      }
    } else {
      if (specialData != null) {
        return specialData.title ?? '';
      }
    }
    return '';
  }
}
