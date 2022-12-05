import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/market/model/filter_selected_item.dart';
import 'package:cs2go_app/pages/market/widgets/filter_result.dart';
import 'package:cs2go_app/pages/market/widgets/market_filter.dart';
import 'package:cs2go_app/provider/market_filter_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers_login.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/utils/tool/event_tracker_page_name.dart';
import 'package:flutter/material.dart';

/// 给需要筛选器的页面提供基础能力
mixin CommonFilterMixin<T extends StatefulWidget> on State<T> {
  /// 展示筛选器视图
  void showMarketFilterView({required MarketFilterModel filterModel}) {
    if (!UserModel.isLogin()) {
      NavigatorUtils.pushNamed(context, LoginRouteNames.login);
      return;
    }
    EventTrackerCommonFilter.openFilterPanel(currentPageName());
    // 高度为屏幕的百分比
    final maxHeight = MediaQuery.of(context).size.height * 0.8;
    showModalBottomSheet<void>(
        isScrollControlled: true,
        // isDismissible: false, // 能否点击消失
        // enableDrag: false, // 能否拖拽消失
        constraints: BoxConstraints(maxHeight: maxHeight),
        context: context,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(10),
            topRight: Radius.circular(10),
          ),
        ),
        builder: (BuildContext context) {
          return MarketFilterWidget(
              filterModel: filterModel,
              pageName: currentPageName(),
              onTap: () {
                setState(() {
                  reloadDataWithFilterChanged();
                });
              });
        });
  }

  // 展示筛选结果项
  Widget showFilterResult(
      {required MarketFilterModel filterModel, double? menuHeight}) {
    return FilterResult(
      filterModel: filterModel,
      menuHeight: menuHeight,
      pageName: currentPageName(),
      byFilterResult: true,
      onResetMethod: () {
        setState(() {
          reloadDataWithFilterChanged();
        });
      },
      onClickFilterResultClick: (FilterSelectedItem itemModel) {
        setState(() {
          reloadDataWithFilterChanged();
        });
      },
    );
  }

  // 筛选项更新触发列表刷新
  void reloadDataWithFilterChanged();

  // 当前筛选器对应的页面
  PageNameEnum currentPageName();
}
