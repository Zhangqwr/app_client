import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/extensions/build_context.dart';
import 'package:cs2go_app/extensions/object.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/browser/steam_info_page_result.dart';
import 'package:cs2go_app/pages/shop/widgets/custom_cupertino_switch.dart';
import 'package:cs2go_app/pages/stocks/mixins/appbar_builder.dart';
import 'package:cs2go_app/routes/route_name.dart';
import 'package:cs2go_app/utils/requirement_checker/requirement_checker.dart';
import 'package:cs2go_app/widgets/custom_gesture_detector.dart';
import 'package:cs2go_app/widgets/dialog/dialog_pop_value.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AutoReceiveSetting extends StatefulWidget with AppbarBuilder {
  const AutoReceiveSetting({Key? key}) : super(key: key);

  @override
  State<AutoReceiveSetting> createState() => _AutoReceiveSettingState();
}

class _AutoReceiveSettingState extends State<AutoReceiveSetting> {
  _onSwitchClick(bool value) async {
    context.showLoading();
    try {
      final resp = await BaseNetWork.instance.openapi
          .getAccountApi()
          .autoReceive(autoReceive: value);
      context.hideLoading();
      if (resp.data?.code == 0) {
        context.read<UserModel>().refreshUserInfo();
      } else {
        final checker = RequirementChecker.only(items: [
          RequirementItem.steamCookie,
        ]);
        final anyChecker = await checker.check(response: resp);
        if (anyChecker != null) {
          final ret = await anyChecker.process(context, null);
          if (anyChecker is SteamCookieChecker && ret is DialogPopValueOk) {
            final updated =
                await context.router.pushNamed(RouteName.steamUpdateCookie);
            if (updated is SteamInfoPageSuccessResult) {
              _onSwitchClick(value);
            }
          }
        }
      }
    } catch (e) {
      context.hideLoading();
      toastInfo(e.asErrorString());
    }
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: widget.buildAppbar(context, S.current.autoReceiveGoods),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            color: Colors.white,
            padding: const EdgeInsets.only(
              left: Dimens.screenPadding,
            ),
            height: 44,
            child: Row(
              children: [
                Text(S.current.autoReceiveGoods),
                const Spacer(),
                CustomGestureDetector(
                  onTap: () {
                    _onSwitchClick(
                        !context.read<UserModel>().user!.isAutoReceive);
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(
                        vertical: 10, horizontal: Dimens.screenPadding),
                    child: Consumer<UserModel>(
                      builder: (context, model, widget) {
                        return CustomCupertinoSwitch(
                          height: 18,
                          value: model.user!.isAutoReceive,
                          activeColor: AppColors.okGreen,
                          trackColor: AppColors.alarmRed,
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
          Gaps.vGap10,
          Container(
            padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            color: Colors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  S.current.autoReceiveGoodsDescription,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: AppColors.color333,
                  ),
                ),
                Gaps.vGap6,
                Text(
                  S.current.autoReceiveGoodsTips,
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.color666,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
