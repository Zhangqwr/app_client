import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/extensions/object.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/browser/steam_info_page_result.dart';
import 'package:cs2go_app/pages/browser/steam_tradeoffer_page.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/widgets/button/button.dart';
import 'package:cs2go_app/widgets/steam_info/header.dart';
import 'package:cs2go_app/widgets/steam_info/header_text.dart';
import 'package:cs2go_app/widgets/steam_info/loading.dart';
import 'package:cs2go_app/widgets/steam_info/notion.dart';
import 'package:cs2go_app/widgets/steam_info/section.dart';
import 'package:cs2go_app/widgets/steam_info/value.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

typedef SteamInfoPickerStateCallback = Function(
    SteamInfoPickerTaskState state, bool visible);

enum SteamInfoPickerTaskState { idle, busy, finished }

class SteamInfoPickerTask<T> {
  T? value;
  SteamInfoPickerTaskState state;
  SteamInfoPickerTask({required this.state, this.value});
}

enum SteamInfoPickerItem { tradeOffer, apiKey, inventory }

/// Steam信息收集
class SteamInfoPicker extends StatefulWidget {
  const SteamInfoPicker({
    Key? key,
    this.autoMakeShopOnline = true,
    this.onStateChange,
  }) : super(key: key);

  /// 在所有信息设置完成后，是否触发自动上线店铺。默认true
  final bool autoMakeShopOnline;

  /// 状态改变通知
  final SteamInfoPickerStateCallback? onStateChange;

  @override
  State<SteamInfoPicker> createState() => _SteamInfoPickerState();
}

class _SteamInfoPickerState extends State<SteamInfoPicker> {
  late final _tradeOfferTask = SteamInfoPickerTask<String>(
    state: defaultUserModel.steamTradeUrlIsEffective
        ? SteamInfoPickerTaskState.finished
        : SteamInfoPickerTaskState.idle,
  );
  late final _apiKeyTask = SteamInfoPickerTask<String>(
    state: defaultUserModel.steamApiKeyIsEffective
        ? SteamInfoPickerTaskState.finished
        : SteamInfoPickerTaskState.idle,
  );
  late final _inventoryTask = SteamInfoPickerTask<bool>(
    state: defaultUserModel.steamInventoryVisibilityIsEffective
        ? SteamInfoPickerTaskState.finished
        : SteamInfoPickerTaskState.idle,
  );

  _setTradeOfferVisible() async {
    _callbackState(SteamInfoPickerTaskState.busy, true);

    final result = await context.router.push(
      SteamUpdateTradeOfferPageRoute(
          steamId: context.read<UserModel>().user!.steamId),
    );
    if (result is SteamInfoPageSuccessResult<String>) {
      _tradeOfferTask.value = result.info;
      setState(() {});
    }

    _callbackState(
      _isAllTaskFinished()
          ? SteamInfoPickerTaskState.finished
          : SteamInfoPickerTaskState.idle,
      true,
    );
  }

  // flutter packages pub run build_runner build  Bad state: No element
  _setTradeOfferInvisible({bool notify = true}) async {
    if (notify) {
      _callbackState(SteamInfoPickerTaskState.busy, false);
    }
    _tradeOfferTask.state = SteamInfoPickerTaskState.busy;
    setState(() {});

    final result = await NavigatorUtils.pushTransparentPage(
      context: context,
      page: SteamUpdateTradeOfferPage(
        steamId: context.read<UserModel>().user!.steamId,
        visible: false,
      ),
    );

    _tradeOfferTask.state = result is SteamInfoPageSuccessResult<String>
        ? SteamInfoPickerTaskState.finished
        : SteamInfoPickerTaskState.idle;
    if (result is SteamInfoPageFailResult) {
      toastInfo(result.reason.asErrorString());
    } else if (result is SteamInfoPageSuccessResult<String>) {
      _tradeOfferTask.value = result.info;
    }
    if (notify) {
      _callbackState(
        _isAllTaskFinished()
            ? SteamInfoPickerTaskState.finished
            : SteamInfoPickerTaskState.idle,
        false,
      );
    }
    setState(() {});
  }

  Widget _getTradeOfferTrailingWidget() {
    switch (_tradeOfferTask.state) {
      case SteamInfoPickerTaskState.idle:
        return _buildActionButton(_setTradeOfferInvisible);
      case SteamInfoPickerTaskState.busy:
        return const Loading();
      case SteamInfoPickerTaskState.finished:
        return IconFont(
          IconNames.icon_complete,
          color: AppColors.okGreenStr,
          size: 25.customFit,
        );
    }
  }

  _setApiKeyVisible() {}
  _setApiKeyInvisible() {}
  Widget _getApiKeyTrailingWidget() {
    switch (_apiKeyTask.state) {
      case SteamInfoPickerTaskState.idle:
        return _buildActionButton(_setApiKeyInvisible);
      case SteamInfoPickerTaskState.busy:
        return const Loading();
      case SteamInfoPickerTaskState.finished:
        return IconFont(
          IconNames.icon_complete,
          color: AppColors.okGreenStr,
          size: 25.customFit,
        );
    }
  }

  _setInventoryVisible() {}
  _setInventoryInvisible() {}
  Widget _getInventoryTrailingWidget() {
    switch (_inventoryTask.state) {
      case SteamInfoPickerTaskState.idle:
        return Text(
          S.current.unpublished,
          style: TextStyle(color: AppColors.okGreen, fontSize: 24.customFit),
        );
      case SteamInfoPickerTaskState.busy:
        return const Loading();
      case SteamInfoPickerTaskState.finished:
        return Text(
          S.current.published,
          style: TextStyle(color: AppColors.okGreen, fontSize: 24.customFit),
        );
    }
  }

  Widget _buildActionButton(VoidCallback callback) {
    return AppButton.border(
      onPressed: callback,
      text: S.current.obtain,
      padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 14),
      textStyle: const TextStyle(
        fontSize: 11,
        color: AppColors.primaryAuxiliaryYellow,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  _setAll() async {
    await _setTradeOfferInvisible(notify: false);
    await _setApiKeyInvisible();
    await _setInventoryInvisible();
  }

  _checkIfNeedsUpdateUserInfo() async {
    if (_isAllTaskFinished()) {
      await defaultUserModel.refreshUserInfo();
    }
  }

  bool _isAllTaskFinished() {
    return [_tradeOfferTask, _apiKeyTask, _inventoryTask]
        .where((element) => element.state != SteamInfoPickerTaskState.finished)
        .isEmpty;
  }

  bool get _isWorking => [_tradeOfferTask, _apiKeyTask, _inventoryTask]
      .where((element) => element.state == SteamInfoPickerTaskState.busy)
      .isNotEmpty;

  _callbackState(SteamInfoPickerTaskState state, bool visible) {
    if (widget.onStateChange != null) {
      widget.onStateChange!(state, visible);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        left: Dimens.screenPadding,
        right: Dimens.screenPadding,
      ),
      child: Column(
        children: [
          /// steam交易链接
          Section(
            header: Header(
              leading: HeaderText(S.current.tradeUrlSteam + "："),
              afterLeading: InkWell(
                onTap: _setTradeOfferVisible,
                child: HeaderText(
                  '${S.current.goToGet}>>',
                  color: AppColors.primaryAuxiliaryYellow,
                  bold: true,
                  underline: true,
                ),
              ),
              trailing: _getTradeOfferTrailingWidget(),
            ),
            body: Value(
              _tradeOfferTask.value ??
                  defaultUserModel.user?.steamTradeUrl ??
                  '',
            ),
            margin: EdgeInsets.only(top: 36.customFit),
          ),

          /// api key
          Section(
            header: Header(
              leading: const HeaderText("Steam API KEY："),
              afterLeading: InkWell(
                onTap: _setApiKeyVisible,
                child: HeaderText(
                  '${S.current.goToGet}>>',
                  color: AppColors.primaryAuxiliaryYellow,
                  bold: true,
                  underline: true,
                ),
              ),
              trailing: _getApiKeyTrailingWidget(),
            ),
            body: Value(
              _apiKeyTask.value ?? defaultUserModel.user?.steamApiKey ?? '',
              security: true,
            ),
            footer: Notion(S.current.getApiKeyReasonTips),
            margin: EdgeInsets.only(top: 36.customFit),
          ),

          /// 库存
          Section(
            header: Header(
              leading: HeaderText(S.current.inventoryDisclosureSteam + "："),
              afterLeading: InkWell(
                onTap: _setInventoryVisible,
                child: HeaderText(
                  '${S.current.goToPublic}>>',
                  color: AppColors.primaryAuxiliaryYellow,
                  bold: true,
                  underline: true,
                ),
              ),
              trailing: _getInventoryTrailingWidget(),
            ),
            margin: EdgeInsets.only(top: 36.customFit),
          ),

          /// 说明
          Section(
            header: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Notion(
                  S.current.getSteamInfoRemindFirst,
                ),
                Notion(S.current.getSteamInfoRemindSecond),
                Notion(
                  S.current.getSteamInfoRemindHighlight,
                  color: AppColors.alarmRed,
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
