import 'dart:math';

import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/mixins/game_select_state_mixin.dart';
import 'package:cs2go_app/pages/order/list/widgets/order_list_item.dart';
import 'package:cs2go_app/pages/order/order_extension.dart';
import 'package:cs2go_app/pages/search/components/search_widget.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/tool/event_tracker_page_name.dart';
import 'package:cs2go_app/widgets/refresher.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

import '../model/order_list_model.dart';

/// 订单列表组件
class OrderList extends StatefulWidget {
  const OrderList(
      {Key? key,
      this.enableSearchBar = true,
      required this.model,
      required this.pageFrom})
      : super(key: key);

  /// 是否支持搜索。默认true
  final bool enableSearchBar;

  /// 使用的模型对象。⚠️传入的模型对象请在状态对象中定义
  final OrderListModel model;

  final PageNameEnum pageFrom;

  @override
  _OrderListState createState() => _OrderListState();
}

class _OrderListState extends State<OrderList>
    with AutomaticKeepAliveClientMixin, GameSelectStateMixin {
  /// 搜索控制器
  late final TextEditingController _searchController = TextEditingController();

  _onSearchKeywordChanged(String? value) {
    if (value == widget.model.keyword) {
      return;
    }
    _searchController.text = value ?? '';
    widget.model.keyword = value;
    widget.model.refresh();
  }

  @override
  reloadDataByGameSelected() {
    _searchController.text = "";
    widget.model.keyword = "";
    widget.model.refreshController.requestRefresh();
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  void didUpdateWidget(covariant OrderList oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget != widget) {}
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final safeArea = MediaQuery.of(context).padding;
    return Column(
      children: [
        /// 搜索
        if (widget.enableSearchBar)
          Container(
            color: Colors.white,
            child: SearchWidget(
              controller: _searchController,
              onEditingClick: (value) {
                NavigatorUtils.push<String>(
                        context, SearchIndexPageRoute(getKeyWorkResult: true))
                    .then(_onSearchKeywordChanged);
              },
              onValueChangedCallBack: _onSearchKeywordChanged,
            ),
          ),
        Expanded(
          child: Refresher<Order, OrderListModel>(
            builder: (BuildContext context, OrderListModel model) {
              return ListView.separated(
                padding: EdgeInsets.only(
                  top: Dimens.gap6,
                  bottom: max(
                    safeArea.bottom,
                    Dimens.gap15,
                  ),
                ),
                itemCount: model.list.length,
                separatorBuilder: (BuildContext context, int index) {
                  return Gaps.vGap6;
                },
                itemBuilder: (context, index) {
                  final Order item = model.list[index];
                  return GestureDetector(
                    onTap: () {
                      /// 可以在报价中心呈现的，去报价中心
                      if (item.isPresentInTradeOfferCenter) {
                        NavigatorUtils.push(context,
                            const TransactionQuotationAssistantPageRoute());
                        return;
                      }
                      NavigatorUtils.push(
                          context,
                          OrderDetailPageRoute(
                              orderId: item.orderId,
                              pageFrom: widget.pageFrom));
                    },
                    child: OrderListItem(
                      data: item,
                    ),
                  );
                },
              );
            },
            model: widget.model,
          ),
        ),
      ],
    );
  }

  @override
  bool get wantKeepAlive => true;
}
