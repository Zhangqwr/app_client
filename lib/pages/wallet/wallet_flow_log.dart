import 'dart:ui';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/extensions/asset_gen_image.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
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

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  Widget _buildBodyWidget(
      {required BuildContext context, required List<Widget> children}) {
    return Consumer<UserModel>(
      builder: (context, value, child) {
        return Stack(
          alignment: Alignment.topLeft,
          children: [
            /// appBar 背景图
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
                ...children,
              ],
            )
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.blue,
      child: _buildBodyWidget(context: context, children: [
        Container(
          margin: EdgeInsets.only(left: 18, right: 18, top: 10),
          child: incomePrice(),
        ),
        buildWalletFlowLog(context, model, null),
        // Container(
        //   width: double.infinity,
        //   margin: EdgeInsets.only(left: 18, right: 18, top: 14, bottom: 10),
        //   decoration: BoxDecoration(
        //     borderRadius: BorderRadius.circular(8),
        //     color: AppColors.colorFFF,
        //   ),
        //   child: Column(
        //     children: [
        //       Padding(
        //           padding: const EdgeInsets.only(top: 11.0, bottom: 11.0),
        //           child: Row(
        //             mainAxisAlignment: MainAxisAlignment.center,
        //             children: [
        //               Padding(
        //                 padding: const EdgeInsets.only(right: 8.0),
        //                 child: Text(
        //                   '-',
        //                   style: TextStyle(
        //                       color: AppColors.color000,
        //                       fontSize: 18,
        //                       fontWeight: FontWeight.w400,
        //                       decoration: TextDecoration.none),
        //                 ),
        //               ),
        //               Text(
        //                 '今天',
        //                 style: TextStyle(
        //                     color: AppColors.color000,
        //                     fontSize: 18,
        //                     fontWeight: FontWeight.w400,
        //                     decoration: TextDecoration.none),
        //               ),
        //               Padding(
        //                 padding: const EdgeInsets.only(left: 8.0),
        //                 child: Text(
        //                   '-',
        //                   style: TextStyle(
        //                       color: AppColors.color000,
        //                       fontSize: 18,
        //                       fontWeight: FontWeight.w400,
        //                       decoration: TextDecoration.none),
        //                 ),
        //               ),
        //             ],
        //           )),
        //       const Divider(
        //         height: 1,
        //         thickness: 1,
        //         color: AppColors.listingSplit,
        //       ),
        //       Padding(
        //         padding:
        //             const EdgeInsets.all(18.0),
        //         child: Column(
        //           crossAxisAlignment: CrossAxisAlignment.start,
        //           children: [
        //             Row(
        //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //               children: [
        //                 Text(
        //                   '购买',
        //                   style: TextStyle(
        //                       color: AppColors.color000,
        //                       fontSize: 15,
        //                       fontWeight: FontWeight.w500,
        //                       decoration: TextDecoration.none),
        //                 ),
        //                 Text(
        //                   '+ ¥22.30',
        //                   style: TextStyle(
        //                       color: AppColors.color000,
        //                       fontSize: 20,
        //                       fontWeight: FontWeight.w500,
        //                       decoration: TextDecoration.none),
        //                 ),
        //               ],
        //             ),
        //             Padding(
        //               padding: const EdgeInsets.only(top: 6.0),
        //               child: Text(
        //                 '¥ 1526,23.92',
        //                 style: TextStyle(
        //                     color: AppColors.color666,
        //                     fontSize: 14,
        //                     fontWeight: FontWeight.w400,
        //                     decoration: TextDecoration.none),
        //               ),
        //             ),
        //             Padding(
        //               padding: const EdgeInsets.only(top: 6.0),
        //               child: Text(
        //                 '2022-08-12 10:22:22',
        //                 style: TextStyle(
        //                     color: AppColors.color666,
        //                     fontSize: 14,
        //                     fontWeight: FontWeight.w400,
        //                     decoration: TextDecoration.none),
        //               ),
        //             ),
        //             Padding(
        //               padding: const EdgeInsets.only(top: 18.0),
        //               child: const Divider(
        //                 height: 1,
        //                 thickness: 1,
        //                 color: AppColors.listingSplit,
        //               ),
        //             ),
        //           ],
        //         ),
        //       ),
        //
        //     ],
        //   ),
        // )
      ]),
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
            return Text('data');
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
                  Text(
                    "0.00",
                    style: TextStyle(
                        color: AppColors.color333,
                        fontSize: 31,
                        fontWeight: FontWeight.w500,
                        decoration: TextDecoration.none),
                  ),
                  Text(
                    "0.00",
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
                      "账号余额(泰铢)",
                      style: TextStyle(
                          color: AppColors.color333,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          decoration: TextDecoration.none),
                    ),
                    Text(
                      "求购冻结余额(泰铢)",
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
