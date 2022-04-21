import 'dart:async';

import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/accessory_image_ratio.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/events/want_terminal_event.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/search/components/search_widget.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/date.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/ornaments_display.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/utils/tool/event_tracker_page_name.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_simple_cover.dart';
import 'package:cs2go_app/widgets/custom_refresh_list_widget.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:openapi/openapi.dart';

class WantLaunchModel extends ViewStateRefreshListModel<Wanted> {
  @override

  /// 搜索关键字
  // ignore: override_on_non_overriding_member
  String? keyword;

  @override
  Future<List<Wanted>> loadData({int pageNum = 1}) async {
    final api = BaseNetWork.instance.openapi.getWantedApi();
    Response<PageWanted> resp =
        await api.wantedMine(status: 1, keyword: keyword, page: pageNum);
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      return resp.data!.items.asList();
    }
    return [];
  }
}

// ignore: body_might_complete_normally_nullable
Future<List<WantedSummary>?> summaryStatistics() async {
  final api = BaseNetWork.instance.openapi.getWantedApi();
  try {
    final Response<PackListAppModelsSchemasWantedWantedSummary> res =
        await api.myWantedSummary();
    if (res.statusCode == 200 && res.data!.code == 0) {
      final data = res.data!.data!.toList();
      return data;
    }
  } catch (e) {
    Log.d(e.toString());
  }
}

/// 正在求购页面
class WantLaunchPage extends StatefulWidget {
  const WantLaunchPage({Key? key}) : super(key: key);

  @override
  _WantLaunchPageState createState() => _WantLaunchPageState();
}

class _WantLaunchPageState extends State<WantLaunchPage>
    with SingleTickerProviderStateMixin {
  /// 搜索控制器
  final TextEditingController _searchController = TextEditingController();

  WantLaunchModel model = WantLaunchModel();

  // 用于页面数据异步初始化
  late Future<List<WantedSummary>?> _calculation;

  StreamSubscription<WantTerminalEvent>? _wantTerminalSubscription;

  @override
  void initState() {
    super.initState();

    EventTrackerWant.enterWantingPage();

    _calculation = summaryStatistics();

    _wantTerminalSubscription = eventBusUtil.on<WantTerminalEvent>((event) {
      setState(() {
        _calculation = summaryStatistics();
      });
      model.refresh();
    });
  }

  @override
  void dispose() {
    _wantTerminalSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        /// 搜索入口
        Container(
          color: AppColors.colorFFF,
          child: SearchWidget(
            controller: _searchController,
            onEditingClick: (value) {
              NavigatorUtils.push<String>(
                      context, SearchIndexPageRoute(getKeyWorkResult: true))
                  .then((value) {
                if (value == null) {
                  return;
                }
                _searchController.text = value;
                model.keyword = _searchController.text;
                model.refresh();
              });
            },
          ),
        ),
        Container(
          height: 30,
          width: double.infinity,
          alignment: Alignment.center,
          color: AppColors.fromHex('#14191E'),
          child: FutureBuilder<List<WantedSummary>?>(
            future: _calculation,
            builder: (BuildContext context,
                AsyncSnapshot<List<WantedSummary>?> snapshot) {
              if (snapshot.data == null) {
                return Text(
                  " ${S.current.currentWanting + ' - ' + S.current.wantFrozenAmount + ' -'} ",
                  style: const TextStyle(
                    color: AppColors.colorFFF,
                    fontSize: 12,
                  ),
                );
              }
              if (snapshot.connectionState == ConnectionState.none ||
                  snapshot.connectionState == ConnectionState.waiting) {
                return const Center();
              } else {
                if (snapshot.hasError) {
                  return Center(
                    child: Text(S.of(context).pageInitError),
                  );
                } else {
                  // 这里是一个数组
                  final statistics = snapshot.data!.where(
                      (element) => element.status == 1 || element.status == 3);
                  return Text.rich(
                    TextSpan(
                      style: const TextStyle(
                        color: AppColors.colorFFF,
                        fontSize: 12,
                      ),
                      children: [
                        TextSpan(
                          text: S.current.currentWanting,
                        ),
                        TextSpan(
                          text:
                              " ${statistics.isEmpty ? '0' : statistics.first.count} ",
                          style:
                              const TextStyle(color: AppColors.primaryYellow),
                        ),
                        TextSpan(
                          text: S.current.wantFrozenAmount,
                        ),
                        TextSpan(
                          text:
                              "${statistics.isEmpty ? '0' : statistics.first.amount} "
                                  .insertSymbolAtStart(),
                          style:
                              const TextStyle(color: AppColors.primaryYellow),
                        ),
                      ],
                    ),
                  );
                }
              }
            },
          ),
        ),
        Expanded(
          child: Scaffold(
            body: ProviderWidget<WantLaunchModel>(
              builder: buildBody,
              model: model,
              onModelReady: (model) => model.initData(),
              autoDispose: true,
              child: buildBody(context, model, null),
            ),
          ),
        )
      ],
    );
  }

  Widget buildBody(BuildContext context, WantLaunchModel model, Widget? child) {
    return CustomRefreshListWidget(
      productRealWidget: () {
        return ListView.separated(
          itemCount: model.list.length,
          separatorBuilder: (context, index) => const Divider(
            height: 6,
            thickness: 6,
            color: Colors.transparent,
          ),
          itemBuilder: (context, index) {
            Wanted item = model.list[index];
            return buildNode(context, item);
          },
        );
      },
      itemCount: model.list.length,
      stateModel: model,
      controller: model.refreshController,
      onRefresh: () {
        model.refresh();
        _calculation = summaryStatistics();
      },
      onLoading: model.loadMore,
    );
  }
}

Widget buildNode(BuildContext context, Wanted item) {
  return InkWell(
    onTap: () {
      NavigatorUtils.push(
        context,
        WantDetailRoute(
          item: item,
          pageFrom: PageNameEnum.wantingTabPage,
        ),
      );
    },
    child: Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(
          vertical: 12, horizontal: Dimens.screenPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  item.createTime.formattedByYYYYMMDDHHMM,
                  style: const TextStyle(
                    color: AppColors.color666,
                    fontSize: 12,
                  ),
                ),
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: Text(
                        S.current.wanting,
                        style: const TextStyle(
                          color: AppColors.color333,
                          fontSize: 12.0,
                        ),
                      ),
                    ),
                    Text.rich(
                      TextSpan(
                        style: const TextStyle(
                          fontSize: 12.0,
                          color: AppColors.color333,
                        ),
                        children: [
                          TextSpan(
                            text: "${item.finishNum}",
                            style: const TextStyle(
                              color: AppColors.primaryYellow,
                            ),
                          ),
                          TextSpan(text: "/${item.totalNum}"),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Divider(height: 1, thickness: 1, color: AppColors.listingSplit),
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Row(
              children: [
                SizedBox(
                  height: AccessoryImageDimens.h98.h,
                  child: AccessorySimpleCover(
                    url: SteamUtils.buildImage(
                      withToken: item.itemIcon.toString(),
                    ),
                    rarityColor: showRarityStrColor(item.item?.rarityColor),
                    borderRadius: const BorderRadius.all(Radius.circular(6)),
                    aspectRatio: AccessoryImageDimens.ratio152_98,
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 7.0),
                    child: SizedBox(
                      height: 55,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            child: Text(
                              '${item.itemName}',
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 14.0,
                                color: AppColors.color000,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 3),
                            child: RichText(
                              text: TextSpan(
                                text: item.unitPrice
                                        ?.toStringAsFixed(2)
                                        .insertSymbolAtStart() ??
                                    '-',
                                style: const TextStyle(
                                  color: AppColors.primaryYellow,
                                  fontSize: 13.0,
                                ),
                                children: <TextSpan>[
                                  TextSpan(
                                    text:
                                        '（${S.current.currentHighest}：${item.item!.localMaxWantedPrice.toStringAsFixed(2).insertSymbolAtStart()}）',
                                    style: const TextStyle(
                                      color: AppColors.grayText,
                                      fontSize: 13.0,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
