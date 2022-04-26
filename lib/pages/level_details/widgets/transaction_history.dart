import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/accessory_image_ratio.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/level_details/accessory_detail_page.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/utils/date.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_image.dart';
import 'package:cs2go_app/widgets/custom_refresh_list_widget.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';

import '../../../models/view_model/user_model.dart';

class TransactionHistoryModel extends ViewStateRefreshListModel<Order> {
  String? marketHashName;

  TransactionHistoryModel({this.marketHashName});

  @override
  Future<List<Order>> loadData({int pageNum = 1}) async {
    final api = BaseNetWork.instance.openapi.getOrderApi();
    Response<PageOrder> resp =
        await api.orderLog(marketHashName: marketHashName, size: 10);
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      return resp.data!.items.toList();
    }
    return [];
  }
}

/// 成交历史子页面
class TransactionHistory extends StatefulWidget {
  const TransactionHistory({Key? key, required this.marketHashName})
      : super(key: key);
  final String? marketHashName;

  @override
  _TransactionHistoryState createState() => _TransactionHistoryState();
}

class _TransactionHistoryState extends State<TransactionHistory> {
  late TransactionHistoryModel _model;

  @override
  void initState() {
    super.initState();
    _model = TransactionHistoryModel(marketHashName: widget.marketHashName);
  }

  @override
  void didUpdateWidget(covariant TransactionHistory oldWidget) {
    super.didUpdateWidget(oldWidget);

    // 监听父组件的数据变化，响应刷新
    if (_model.marketHashName != widget.marketHashName) {
      _model.marketHashName = widget.marketHashName;
      _model.list.clear();
      _model.initData();
    }
  }

  @override
  Widget build(BuildContext context) {
    return ProviderWidget<TransactionHistoryModel>(
      builder: buildBody,
      model: _model,
      onModelReady: (model) => model.initData(),
      autoDispose: true,
      child: buildBody(context, _model, null),
    );
  }

  Widget buildBody(
      BuildContext context, TransactionHistoryModel _model, Widget? child) {
    return CustomRefreshListWidget(
      productRealWidget: () {
        return ListView.separated(
          itemCount: _model.list.length,
          separatorBuilder: (context, index) => const Divider(
            height: 1,
            indent: Dimens.screenPadding,
            endIndent: Dimens.screenPadding,
          ),
          itemBuilder: (context, index) {
            Order item = _model.list[index];
            return buildNode(context, item);
          },
        );
      },
      itemCount: _model.list.length,
      stateModel: _model,
      controller: _model.refreshController,
      onRefresh: _model.refresh,
      onLoading: _model.loadMore,
    );
  }

  Widget buildNode(BuildContext context, Order item) {
    var user = context.read<UserModel>();
    return InkWell(
      onTap: () {
        if (item.itemSnap != null) {
          EventTrackerSelling.clickSellingHistoryItem(item.marketHashName);
          turnToSecondaryDetails(
              context: context,
              appAsset: null,
              steamAppAsset: item.itemSnap!.appAsset,
              fromMarket: true);
        } else {
          toastInfo(S.current.unknownError);
        }
      },
      child: Container(
        color: AppColors.colorFFF,
        padding: const EdgeInsets.symmetric(
            vertical: 13, horizontal: Dimens.screenPadding),
        child: Row(
          children: <Widget>[
            // 封面
            SizedBox(
              height: AccessoryImageDimens.h98.h,
              child: AccessoryImage(
                url: SteamUtils.buildImage(
                  withToken: item.itemSnap!.imgUrl ?? '',
                ),
                borderRadius: const BorderRadius.all(Radius.circular(6)),
                aspectRatio: AccessoryImageDimens.ratio152_98,
              ),
            ),
            Gaps.hGap8,
            // 价格
            Expanded(
                child: Text(
              item.amount
                  .toStringAsFixed(2)
                  .insertSymbolAtStart('', user.currency()),
              style: const TextStyle(
                color: AppColors.primaryYellow,
                fontSize: 14,
              ),
            )),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  (item.type == 3)
                      ? S.current.commonBtnTitleSell
                      : ((item.type == 5)
                          ? S.current.commonBtnTitleSupply
                          : S.current.other),
                  style: const TextStyle(
                    color: AppColors.color333,
                    fontWeight: fontWeightBold,
                    fontSize: 13,
                  ),
                ),
                Gaps.vGap5,
                Text(
                  item.createTime.formattedByYYYYMMDD,
                  style: const TextStyle(
                    color: AppColors.color999,
                    fontSize: 13,
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
