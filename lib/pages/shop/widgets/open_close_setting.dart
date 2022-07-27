import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/events/shop_state_change_event.dart';
import 'package:cs2go_app/extensions/build_context.dart';
import 'package:cs2go_app/extensions/object.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:cs2go_app/utils/requirement_checker/requirement_checker.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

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
      padding: const EdgeInsets.symmetric(
        horizontal: Dimens.screenPadding,
      ),
      height: 44,
      child: Row(
        children: [
          Text(
              '${S.of(context).storeStatus}（${_value ? S.of(context).onLine : S.of(context).offLine}）'),
          const Spacer(),
          CupertinoSwitch(
            value: _value,
            onChanged: _onSwitchClick,
            activeColor: AppColors.okGreen,
            trackColor: AppColors.alarmRed,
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
          RequirementItem.steamTradable,
          RequirementItem.steamCookie,
        ])
          ..concat([
            SteamCompositeChecker(),
          ]);
        final any = await checker.check(response: response);
        if (any != null) {
          any.process(context);
          return;
        }

        toastInfo(response.data!.msg ?? S.current.unknownError);
        return;
      }

      EventTrackerSetting.clickShopConfigChangeBtn(value);
      _updateSwitchAppearance(value);
      eventBusUtil.emit(ShopStateChangeEvent(isOnline: value));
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
