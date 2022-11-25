import 'dart:ui';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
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

/*
* 流水明细
*/

class WalletFlowLogModel extends ViewStateRefreshListModel<AccountingFlow> {
  @override
  Future<List<AccountingFlow>> loadData({int pageNum = 1}) async {
    final api = BaseNetWork.instance.openapi.getAccountApi();
    final resp = await api.accountingFlow(page: pageNum, size: pageSize);
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      return resp.data!.items.asList();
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
  WalletFlowLogModel model = WalletFlowLogModel();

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
    return new Scaffold(
      body: new Stack(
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
              Container(
                margin: EdgeInsets.only(left: 18, right: 18, top: 10),
                child: incomePrice(),
              ),
              Expanded(
                child: Scaffold(
                  body: ProviderWidget<WalletFlowLogModel>(
                    builder: buildWalletFlowLog,
                    model: model,
                    onModelReady: (model) => model.initData(),
                    autoDispose: true,
                    child: buildWalletFlowLog(context, model, null),
                  ),
                ),
              )
            ],
          )
        ],
      ),
    );
  }

  Widget buildWalletFlowLog(
      BuildContext context, WalletFlowLogModel model, Widget? child) {
    return CustomRefreshListWidget(
      productRealWidget: () {
        return ListView.separated(
          padding: EdgeInsets.only(
              top: 6, bottom: MediaQuery.of(context).padding.bottom),
          itemCount: model.list.length,
          separatorBuilder: (context, index) => const Divider(
            height: 6,
            thickness: 6,
            color: Colors.transparent,
          ),
          itemBuilder: (context, index) {
            AccountingFlow item = model.list[index];
            return buildItem(context, item);
          },
        );
      },
      itemCount: model.list.length,
      stateModel: model,
      controller: model.refreshController,
      onRefresh: model.refresh,
      onLoading: model.loadMore,
      emptyShowImg: Assets.images.placeholder.placeholderEmptyRecord,
      emptyShowStr: S.current.placeholderNoDataMsg,
    );
  }

  Widget buildItem(BuildContext context, AccountingFlow item) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(left: 18, right: 18, top: 14, bottom: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: AppColors.colorFFF,
      ),
      child: Column(
        children: [
          Padding(
              padding: const EdgeInsets.only(top: 11.0, bottom: 11.0),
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
                    '今天',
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
            thickness: 1,
            color: AppColors.listingSplit,
          ),
          Padding(
            padding: const EdgeInsets.all(18.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      getFinancialFlowType(item.type, item.amount),
                      style: TextStyle(
                          color: AppColors.color000,
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          decoration: TextDecoration.none),
                    ),
                    Text(
                      item.amount < 0
                          ? "- " +
                              (0 - item.amount)
                                  .toStringAsFixed(2)
                                  .insertSymbolAtStart()
                          : "+ " +
                              (item.amount)
                                  .toStringAsFixed(2)
                                  .insertSymbolAtStart(),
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
          padding: EdgeInsets.only(left: 18, right: 18, top: 23, bottom: 29),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  /// 账号余额
                  Text(
                    user!.allBalance.insertSymbolAtStart(),
                    style: TextStyle(
                        color: AppColors.color333,
                        fontSize: 31,
                        fontWeight: FontWeight.w500,
                        decoration: TextDecoration.none),
                  ),
                  /// 冻结余额
                  Text(
                    user!.freezeBalance.insertSymbolAtStart(),
                    style: TextStyle(
                        color: AppColors.color333,
                        fontSize: 31,
                        fontWeight: FontWeight.w500,
                        decoration: TextDecoration.none),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(top: 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "账号余额",
                      style: TextStyle(
                          color: AppColors.color333,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          decoration: TextDecoration.none),
                    ),
                    Text(
                      "冻结余额",
                      style: TextStyle(
                          color: AppColors.color333,
                          fontSize: 14,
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
}
