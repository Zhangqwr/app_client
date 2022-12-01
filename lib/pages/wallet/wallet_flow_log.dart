import 'dart:ui';

import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/constants/financial_flow_type.dart';
import 'package:cs2go_app/extensions/asset_gen_image.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/utils/utils.dart';
import 'package:cs2go_app/widgets/custom_back_btn.dart';
import 'package:cs2go_app/widgets/custom_refresh_list_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';

import 'models/wallet_flow_log_model.dart';

/*
* 流水明细
*/

class WalletFlowLogData extends ViewStateRefreshListModel<AccountingFlow> {
  @override
  int get pageSize => 30;

  /// 页面数据(分组之后的)
  List<WalletFlowLogModel> listProcessed = [];

  onCompleted(List<AccountingFlow> data) {
    List<WalletFlowLogModel> listArr = [];
    WalletFlowLogModel? lastedSectionModel;

    for (int i = 0; i < this.list.length; i++) {
      final item = this.list[i];
      final itemDay = item.createTime.formattedByYYYYMMDD;

      if (lastedSectionModel != null) {
        final lastedSectionDay =
            lastedSectionModel.createTime.formattedByYYYYMMDD;
        if (itemDay == lastedSectionDay) {
          lastedSectionModel.childrenList.add(item);
          continue;
        } else {
          lastedSectionModel = null;
        }
      }
      if (lastedSectionModel == null) {
        lastedSectionModel = WalletFlowLogModel(item);
        listArr.add(lastedSectionModel);
      }
    }

    listProcessed = listArr;
  }

  Future<List<AccountingFlow>> loadData({int pageNum = 1}) async {
    final api = BaseNetWork.instance.openapi.getAccountApi();
    final resp = await api.accountingFlow(page: pageNum, size: pageSize);
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      final result = resp.data!.items.asList();
      return result;
    }
    return [];
  }
}

/// 流水明细页面
class WalletFlowLogPage extends StatefulWidget {
  const WalletFlowLogPage({Key? key}) : super(key: key);

  @override
  _WalletFlowPageState createState() => _WalletFlowPageState();
}

class _WalletFlowPageState extends State<WalletFlowLogPage> {
  WalletFlowLogData model = WalletFlowLogData();

  UserModel? user;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    setState(() {
      user = context.read<UserModel>();
    });
    return Scaffold(
      body: Stack(
        children: <Widget>[
          SizedBox(
            width: 750.w,
            child: Image(
              fit: BoxFit.fitWidth,
              image: Assets.images.my.merchantPic.toImageProvider,
            ),
          ),
          Column(
            children: [
              /// appBar
              AppBar(
                leading: const CustomBackButton(lightColor: true),
                systemOverlayStyle: SystemUiOverlayStyle.light,
                backgroundColor: Colors.transparent,
                elevation: 0,
                title: Text(S.current.flowDetails,
                    style: TextStyle(color: AppColors.colorFFF)),
              ),
              // 账号余额、冻结余额
              Container(
                margin: EdgeInsets.only(
                    left: Dimens.screenPadding,
                    right: Dimens.screenPadding,
                    top: 10),
                child: incomePrice(),
              ),
              SizedBox(
                height: 14,
              ),
              Expanded(
                child: ProviderWidget<WalletFlowLogData>(
                  builder: buildWalletFlowLog,
                  model: model,
                  onModelReady: (model) => model.initData(),
                  autoDispose: true,
                  child: buildWalletFlowLog(context, model, null),
                ),
              )
            ],
          )
        ],
      ),
    );
  }

  /// 流水列表
  Widget buildWalletFlowLog(
      BuildContext context, WalletFlowLogData model, Widget? child) {
    return CustomRefreshListWidget(
      productRealWidget: () {
        return ListView.separated(
          padding: EdgeInsets.only(
              top: 0, bottom: MediaQuery.of(context).padding.bottom),
          itemCount: model.listProcessed.length,
          separatorBuilder: (context, index) => const Divider(
            height: 14,
            thickness: 0,
            color: Colors.transparent,
          ),
          itemBuilder: (context, index) {
            WalletFlowLogModel item = model.listProcessed[index];
            return buildItem(context, item);
          },
        );
      },
      itemCount: model.listProcessed.length,
      stateModel: model,
      controller: model.refreshController,
      onRefresh: model.refresh,
      onLoading: model.loadMore,
      emptyShowImg: Assets.images.placeholder.placeholderEmptyRecord,
      emptyShowStr: S.current.placeholderNoDataMsg,
    );
  }

  Widget buildItem(BuildContext context, WalletFlowLogModel item) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: Dimens.screenPadding),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: AppColors.colorFFF,
      ),
      child: Column(
        children: [
          /// 流水头部日期
          Padding(
              padding: const EdgeInsets.only(top: 15.0, bottom: 15.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: Text(
                      '-',
                      style: TextStyle(
                          color: AppColors.color000,
                          fontSize: 18,
                          fontWeight: FontWeight.w400,
                          decoration: TextDecoration.none),
                    ),
                  ),
                  Text(
                    simpleDate(item.createTime),
                    style: TextStyle(
                        color: AppColors.color000,
                        fontSize: 18,
                        fontWeight: FontWeight.w400,
                        decoration: TextDecoration.none),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 8.0),
                    child: Text(
                      '-',
                      style: TextStyle(
                          color: AppColors.color000,
                          fontSize: 18,
                          fontWeight: FontWeight.w400,
                          decoration: TextDecoration.none),
                    ),
                  ),
                ],
              )),
          const Divider(
            height: 1,
            thickness: 0,
            color: AppColors.loginInputBorderColor,
          ),

          /// 流水子列表
          Container(
            // color: Colors.blue,
            margin: const EdgeInsets.only(left: 18.0, right: 18.0),
            child: ListView.separated(
              shrinkWrap: true,
              physics: new NeverScrollableScrollPhysics(),
              itemCount: item.childrenList.length,
              padding: EdgeInsets.only(top: 0, bottom: 5),
              separatorBuilder: (context, index) => const Divider(
                height: 1,
                thickness: 0,
                color: AppColors.loginInputBorderColor,
              ),
              itemBuilder: (context, int index) {
                return flowSubMenu(context, item.childrenList[index]);
              },
            ),
          )
        ],
      ),
    );
  }

  /// 流水子列表
  Widget flowSubMenu(BuildContext context, AccountingFlow item) {
    return Padding(
      padding: const EdgeInsets.only(top: 18.0, bottom: 18.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              /// 退款、购买文案
              Text(
                getFinancialFlowType(item.type, item.amount),
                style: TextStyle(
                    color: AppColors.color000,
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    decoration: TextDecoration.none),
              ),

              /// 右侧金额
              Text(
                item.amount < 0
                    ? "- " +
                        (0 - item.amount)
                            .toStringAsFixed(2)
                            .insertSymbolAtStart()
                    : "+ " +
                        (item.amount).toStringAsFixed(2).insertSymbolAtStart(),
                style: TextStyle(
                    color: AppColors.color000,
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                    decoration: TextDecoration.none),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(top: 6.0),

            /// 当前余额
            child: Text(
              ((item.balance ?? 0) + (item.cashBalance ?? 0))
                  .toStringAsFixed(2)
                  .insertSymbolAtStart(),
              style: TextStyle(
                  color: AppColors.color666,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  decoration: TextDecoration.none),
            ),
          ),

          /// 付款时间
          Padding(
            padding: const EdgeInsets.only(top: 6.0),
            child: Text(
              item.createTime.formattedDotByYYYYMDDHHMMSS,
              style: TextStyle(
                color: AppColors.color666,
                fontSize: 14,
                fontWeight: FontWeight.w400,
                decoration: TextDecoration.none,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 今日售出统计 (透明高斯模糊)
  Widget incomePrice() {
    return ClipRect(
      child: BackdropFilter(
        //背景过滤器
        filter: ImageFilter.blur(sigmaX: 9.0, sigmaY: 9.0), //设置图片模糊度
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: Color.fromRGBO(255, 255, 255, 0.86),
          ),
          padding: EdgeInsets.only(left: 15, right: 15, top: 20, bottom: 25),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  /// 账号余额
                  Flexible(
                    child: Text(
                      user!.allBalance.insertSymbolAtStart(),
                      style: TextStyle(
                          color: AppColors.color333,
                          fontSize: 26,
                          fontWeight: FontWeight.w500,
                          decoration: TextDecoration.none),
                    ),
                  ),

                  /// 冻结余额
                  Flexible(
                    child: Text(
                      user!.freezeBalance.insertSymbolAtStart(),
                      style: TextStyle(
                          color: AppColors.color333,
                          fontSize: 26,
                          fontWeight: FontWeight.w500,
                          decoration: TextDecoration.none),
                    ),
                  )
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(top: 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      S.current.accountBalanceSymbol,
                      style: TextStyle(
                          color: AppColors.color666,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          decoration: TextDecoration.none),
                    ),
                    Text(
                      S.current.accountFrozenSymbol,
                      style: TextStyle(
                          color: AppColors.color666,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          decoration: TextDecoration.none),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  String simpleDate(DateTime time) {
    return time.pastTimeRangeShow ?? '';
  }
}
