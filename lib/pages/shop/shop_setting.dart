import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/extensions/object.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/shop/widgets/open_close_setting.dart';
import 'package:cs2go_app/pages/stocks/mixins/appbar_builder.dart';
import 'package:cs2go_app/utils/placeholder_utils.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/utils/tool/event_tracker_page_name.dart';
import 'package:cs2go_app/widgets/custom_marquee.dart';
import 'package:cs2go_app/widgets/state_future_builder.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

/// 店铺设置页面
class ShopSettingPage extends StatefulWidget with AppbarBuilder {
  const ShopSettingPage({Key? key, this.fromPage}) : super(key: key);

  final PageNameEnum? fromPage;

  @override
  State<ShopSettingPage> createState() => _ShopSettingPageState();
}

class _ShopSettingPageState extends State<ShopSettingPage> {
  Future<Seller?>? _future;

  @override
  void initState() {
    super.initState();
    _future = _getSellerInfo();
    _traceByFuture();
  }

  /// 事件跟踪
  _traceByFuture() {
    _future?.then((value) {
      if (value == null) {
        return;
      }
      EventTrackerSetting.enterShopSettingPage(
          from: widget.fromPage, status: value.state);
    });
  }

  Future<Seller> _getSellerInfo() async {
    try {
      Response<PackSeller> resp =
          await BaseNetWork.instance.openapi.getMeApi().mySeller();
      if (resp.statusCode == 200 && resp.data!.code == 0) {
        final result = resp.data!.data!;
        return result;
      }
      throw resp.data!.msg!;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: widget.buildAppbar(context, S.current.mineMenuItemTitleShopSet),
      backgroundColor: AppColors.appBackground,
      body: StateFutureBuilder<Seller?>(
        future: _future,
        builder: (BuildContext context, Seller? data) {
          return ListView(
            children: [
              OpenCloseSetting(
                initInfo: data!,
              ),
              Gaps.vGap5,
              Container(
                color: Colors.white,
                padding: EdgeInsets.all(Dimens.screenPadding),
                child: Text(
                  S.current.shopOffLineShowMsg,
                  style: TextStyle(
                      color: AppColors.color666, fontSize: 24.customFit),
                ),
              )
            ],
          );
        },
        errorWidgetBuilder: (BuildContext context, Object error) {
          return showPlaceholderError(
            context: context,
            showText: error.asErrorString(),
            onTap: () {
              setState(() {
                _future = _getSellerInfo();
              });
            },
          );
        },
      ),
    );
  }
}
