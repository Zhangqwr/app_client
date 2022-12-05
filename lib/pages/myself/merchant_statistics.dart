import 'dart:ui';

import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/extensions/asset_gen_image.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/routes/routes_wallet.dart';
import 'package:cs2go_app/utils/tool/event_tracker_page_name.dart';
import 'package:cs2go_app/widgets/custom_back_btn.dart';
import 'package:cs2go_app/widgets/custom_tab_bar/custom_tab_bar.dart';
import 'package:cs2go_app/widgets/custom_tab_bar/custom_tab_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

/*
* 商家中心页面
*/

class MerchantPage extends StatefulWidget {
  @override
  _MerchantPageState createState() => _MerchantPageState();
}

class _MerchantPageState extends State<MerchantPage>
    with SingleTickerProviderStateMixin {
  final _tabContentList = [
    {'name': '昨日'},
    {'name': '今日'},
    {'name': '本周'},
    {'name': '本月'},
    {'name': '累计'},
  ];

  // 用于主菜单
  late CustomTabController _tabController;

  @override
  void initState() {
    super.initState();
    initTabController();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void initTabController() {
    // 处理默认选中的逻辑
    int initialIndex = 0;
    _tabController = CustomTabController(
      initialIndex: initialIndex,
      vsync: this,
      length: _tabContentList.length,
    );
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
                  title: Text(
                      S.of(context).mineMenuItemTitleMerchantSet.toString(),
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
          margin: EdgeInsets.only(left: 18, right: 18, top: 10, bottom: 10),
          child: incomePrice(),
        ),

        /// 选项卡
        Container(
          width: double.infinity,
          margin: EdgeInsets.only(left: 18, right: 18),
          child: Material(
            color: AppColors.colorFFF,
            borderRadius: new BorderRadius.only(
              topLeft: Radius.circular(8),
              topRight: Radius.circular(8),
            ),
            child: CustomTabBar(
              onTap: (tab) {},
              controller: _tabController,
              tabs: _tabContentList.map((e) => Tab(text: e['name'])).toList(),
            ),
          ),
        ),

        /// 昨日、本日、本周、本月、累计
        /// 选项卡内容
        Container(
          height: 270,
          decoration: new BoxDecoration(
            color: AppColors.colorFFF,
            //设置四周圆角 角度
            borderRadius: new BorderRadius.only(
              bottomLeft: Radius.circular(8),
              bottomRight: Radius.circular(8),
            ),
          ),
          padding: EdgeInsets.only(top: 10),
          margin: EdgeInsets.only(left: 18, right: 18),
          child: _body(),
        ),

        /// 充值余额
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () {
              NavigatorUtils.pushNamed(context, WalletRouteNames.myWallet);
            },
            child: Container(
              padding:
                  EdgeInsets.only(left: 18, right: 18, top: 22, bottom: 22),
              margin: EdgeInsets.only(left: 18, right: 18, top: 14),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: Color.fromRGBO(255, 255, 255, 1),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '充值余额',
                    style: TextStyle(
                      color: AppColors.color333,
                      fontSize: 18,
                      fontWeight: FontWeight.w400,
                      decoration: TextDecoration.none,
                    ),
                  ),
                  IconFont(
                    IconNames.icon_details,
                    size: 12,
                    color: '#666666',
                  )
                ],
              ),
            ),
          ),
        ),

        /// 店铺设置
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () {
              NavigatorUtils.push(
                  context, ShopSettingPageRoute(fromPage: PageNameEnum.mySelf));
            },
            child: Container(
              padding:
                  EdgeInsets.only(left: 18, right: 18, top: 22, bottom: 22),
              margin: EdgeInsets.only(left: 18, right: 18, top: 14),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: Color.fromRGBO(255, 255, 255, 1),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '店铺设置',
                    style: TextStyle(
                      color: AppColors.color333,
                      fontSize: 18,
                      fontWeight: FontWeight.w400,
                      decoration: TextDecoration.none,
                    ),
                  ),
                  IconFont(
                    IconNames.icon_details,
                    size: 12,
                    color: '#666666',
                  )
                ],
              ),
            ),
          ),
        ),
      ]),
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
          padding: EdgeInsets.only(top: 32, bottom: 32),
          child: Column(
            children: [
              Text(
                "今日出售",
                style: TextStyle(
                    color: AppColors.color666,
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    decoration: TextDecoration.none),
              ),
              Text(
                "1526,23.92",
                style: TextStyle(
                    color: AppColors.color333,
                    fontSize: 31,
                    fontWeight: FontWeight.w400,
                    decoration: TextDecoration.none),
              ),
              Gaps.vGap12,
              Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () {
                    NavigatorUtils.pushNamed(context, WalletRouteNames.flowLog);
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("共22笔",
                          style: TextStyle(
                              color: AppColors.color666,
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              decoration: TextDecoration.none)),
                      Padding(
                        padding: const EdgeInsets.only(left: 3.0),
                        child: IconFont(IconNames.icon_particulars_app,
                            size: 12, color: '#666666'),
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  /// TabBarView
  Widget _body() {
    return TabBarView(
      controller: _tabController,
      children: [
        _tabContent(),
        _tabContent(),
        _tabContent(),
        _tabContent(),
        _tabContent(),
      ],
    );
  }

  Widget _tabContent() {
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.only(left: 18.0, right: 18.0, top: 12.0),
          padding: const EdgeInsets.only(
              left: 15.0, right: 15.0, top: 12.0, bottom: 12.0),
          color: const Color(0xFFF6F7FA),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "收入",
                style: TextStyle(
                    color: AppColors.color333,
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    decoration: TextDecoration.none),
              ),
              Text(
                "1526,23.92",
                style: TextStyle(
                    color: AppColors.color333,
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    decoration: TextDecoration.none),
              ),
            ],
          ),
        ),
        Container(
          margin: const EdgeInsets.only(left: 18.0, right: 18.0, top: 12.0),
          padding: const EdgeInsets.only(
              left: 15.0, right: 15.0, top: 12.0, bottom: 12.0),
          color: const Color(0xFFF6F7FA),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "支出",
                style: TextStyle(
                    color: AppColors.color333,
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    decoration: TextDecoration.none),
              ),
              Text(
                "1526,23.92",
                style: TextStyle(
                    color: AppColors.color333,
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    decoration: TextDecoration.none),
              ),
            ],
          ),
        ),
        Container(
          margin: const EdgeInsets.only(left: 18.0, right: 18.0, top: 12.0),
          padding: const EdgeInsets.only(
              left: 15.0, right: 15.0, top: 12.0, bottom: 12.0),
          color: const Color(0xFFF6F7FA),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "充值",
                style: TextStyle(
                    color: AppColors.color333,
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    decoration: TextDecoration.none),
              ),
              Text(
                "1526,23.92",
                style: TextStyle(
                    color: AppColors.color333,
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    decoration: TextDecoration.none),
              ),
            ],
          ),
        ),
        Container(
          margin: const EdgeInsets.only(left: 18.0, right: 18.0, top: 12.0),
          padding: const EdgeInsets.only(
              left: 15.0, right: 15.0, top: 12.0, bottom: 12.0),
          color: const Color(0xFFF6F7FA),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "提现",
                style: TextStyle(
                    color: AppColors.color333,
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    decoration: TextDecoration.none),
              ),
              Text(
                "1526,23.92",
                style: TextStyle(
                    color: AppColors.color333,
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    decoration: TextDecoration.none),
              ),
            ],
          ),
        )
      ],
    );
  }
}
