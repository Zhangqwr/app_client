import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/business_type.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/events/shop_state_change_event.dart';
import 'package:cs2go_app/extensions/build_context.dart';
import 'package:cs2go_app/extensions/object.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/shop/widgets/custom_cupertino_switch.dart';
import 'package:cs2go_app/routes/route_name.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:cs2go_app/utils/requirement_checker/requirement_checker.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/widgets/custom_gesture_detector.dart';
import 'package:cs2go_app/widgets/dialog/dialog_pop_value.dart';
import 'package:cs2go_app/widgets/toast.dart';
// import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

// 店铺设置的开关Item
class OpenCloseSetting extends StatefulWidget {
  const OpenCloseSetting({Key? key, required this.initInfo}) : super(key: key);

  final Seller initInfo;

  @override
  _OpenCloseSettingState createState() => _OpenCloseSettingState();
}

class _OpenCloseSettingState extends State<OpenCloseSetting> {
  bool _value = true;

  @override
  void initState() {
    super.initState();
    _value = widget.initInfo.state == 0;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.only(
        left: Dimens.screenPadding,
      ),
      height: 44,
      child: Row(
        children: [
          RichText(
            softWrap: false,
            overflow: TextOverflow.ellipsis,
            text: TextSpan(
              text: S.of(context).storeStatus,
              style:
                  TextStyle(color: AppColors.color333, fontSize: 26.customFit),
              children: [
                _value
                    ? TextSpan(
                        text: '（${S.of(context).onLine}）',
                        style: TextStyle(color: AppColors.okGreen))
                    : TextSpan(
                        text: '（${S.of(context).offLine}）',
                        style: TextStyle(color: AppColors.alarmRed)),
              ],
            ),
          ),
          const Spacer(),
          CustomGestureDetector(
            onTap: () {
              _onSwitchClick(!_value);
            },
            child: Container(
              padding: EdgeInsets.symmetric(
                  vertical: 10, horizontal: Dimens.screenPadding),
              child: CustomCupertinoSwitch(
                height: 18,
                value: _value,
                activeColor: AppColors.okGreen,
                trackColor: AppColors.alarmRed,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// value 是变化后的值。
  /// 当前为true，点击后value为false
  _onSwitchClick(bool value) async {
    try {
      context.showLoading();
      final response = await BaseNetWork.instance.openapi
          .getAccountApi()
          .modifySeller(sellerParams: SellerParams((s) {
        s.flag = value ? 0 : 1;
      }));

      context.hideLoading();
      if (response.data!.code != 0) {
        final checker = RequirementChecker.only(items: [
          RequirementItem.shop,
          RequirementItem.steamTradeAble,
          RequirementItem.partnerSteamTradeAble,
          RequirementItem.steamCookie,
          RequirementItem.steamGuard,
        ])
          ..concat([
            SteamCompositeChecker(),
          ]);
        final anyChecker = await checker.check(response: response);
        if (anyChecker != null) {
          final ret =
              await anyChecker.process(context, BusinessTypeEnum.shopSetting);
          if (anyChecker is SteamCookieChecker && ret is DialogPopValueOk) {
            context.router.pushNamed(RouteName.steamUpdateCookie);
          }
          return;
        }

        toastInfo(response.data!.msg ?? S.current.unknownError);
        return;
      }

      EventTrackerSetting.clickShopConfigChangeBtn(value);
      _updateSwitchAppearance(value);
      eventBusUtil.emit(ShopStateChangeEvent(isOnline: value));
      // 更新店铺设置 icon
      defaultUserModel.updateStateOfTheStore(value ? 0 : 2);
    } catch (e) {
      toastInfo(e.asErrorString());
      context.hideLoading();
    }
  }

  _updateSwitchAppearance(bool value) {
    setState(() {
      _value = value;
    });
  }
}
