import 'dart:async';

import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/browser/steam_apikey_update_page.dart';
import 'package:cs2go_app/pages/browser/steam_info_page_result.dart';
import 'package:cs2go_app/pages/browser/steam_inventory_update_page.dart';
import 'package:cs2go_app/pages/browser/steam_tradeoffer_update_page.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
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

/// Steam信息收集
class SteamInfoPicker extends StatefulWidget {
  const SteamInfoPicker({
    Key? key,
    this.autoMakeShopOnline = true,
    this.onStateChange,
    this.setAllToggle,
  }) : super(key: key);

  /// 在所有信息设置完成后，是否触发自动上线店铺。默认true
  final bool autoMakeShopOnline;

  /// 以不可见状态更新数据的状态改变通知
  final SteamInfoPickerStateCallback? onStateChange;

  final Stream<bool>? setAllToggle;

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

  StreamSubscription<bool>? _setAllSubscription;

  _setTradeOfferUrl({bool notify = true, bool visible = false}) async {
    if (notify) {
      _callbackState(SteamInfoPickerTaskState.busy, visible);
    }

    _tradeOfferTask.state = SteamInfoPickerTaskState.busy;
    setState(() {});

    final result = await NavigatorUtils.pushTransparentPage(
      context: context,
      page: SteamTradeOfferUpdatePage(
        steamId: context.read<UserModel>().user!.steamId,
        visible: visible,
      ),
    );

    _tradeOfferTask.state = result is SteamInfoPageSuccessResult<String> ||
            defaultUserModel.steamTradeUrlIsEffective
        ? SteamInfoPickerTaskState.finished
        : SteamInfoPickerTaskState.idle;
    if (result is SteamInfoPageFailResult) {
      toastInfo(S.current.failedToGetPleaseTryAgain);
    } else if (result is SteamInfoPageSuccessResult<String>) {
      _tradeOfferTask.value = result.info;
    }
    setState(() {});

    await _checkIfNeedsUpdateUserInfo();
    if (notify) {
      _callbackState(
        _isAllTaskFinished
            ? SteamInfoPickerTaskState.finished
            : SteamInfoPickerTaskState.idle,
        false,
      );
    }
  }

  _setApiKey({bool notify = true, bool visible = false}) async {
    if (notify) {
      _callbackState(SteamInfoPickerTaskState.busy, visible);
    }

    _apiKeyTask.state = SteamInfoPickerTaskState.busy;
    setState(() {});

    final result = await NavigatorUtils.pushTransparentPage(
      context: context,
      page: SteamApiKeyUpdatePage(
        steamId: context.read<UserModel>().user!.steamId,
        visible: visible,
      ),
    );

    _apiKeyTask.state = result is SteamInfoPageSuccessResult<String> ||
            defaultUserModel.steamApiKeyIsEffective
        ? SteamInfoPickerTaskState.finished
        : SteamInfoPickerTaskState.idle;
    if (result is SteamInfoPageFailResult) {
      toastInfo(S.current.failedToGetPleaseTryAgain);
    } else if (result is SteamInfoPageSuccessResult<String>) {
      _apiKeyTask.value = result.info;
    }
    setState(() {});

    await _checkIfNeedsUpdateUserInfo();
    if (notify) {
      _callbackState(
        _isAllTaskFinished
            ? SteamInfoPickerTaskState.finished
            : SteamInfoPickerTaskState.idle,
        false,
      );
    }
  }

  _setInventory({bool notify = true, bool visible = false}) async {
    if (notify) {
      _callbackState(SteamInfoPickerTaskState.busy, visible);
    }
    _inventoryTask.state = SteamInfoPickerTaskState.busy;
    setState(() {});

    final result = await NavigatorUtils.pushTransparentPage(
      context: context,
      page: SteamInventoryUpdatePage(
        steamId: context.read<UserModel>().user!.steamId,
        visible: visible,
      ),
    );
    _inventoryTask.state = result is SteamInfoPageSuccessResult<bool> ||
            defaultUserModel.steamInventoryVisibilityIsEffective
        ? SteamInfoPickerTaskState.finished
        : SteamInfoPickerTaskState.idle;
    if (result is SteamInfoPageFailResult) {
      toastInfo(S.current.inventoryNotDisclosedManualSetting);
    } else if (result is SteamInfoPageSuccessResult<bool>) {
      _inventoryTask.value = result.info;
    }
    setState(() {});

    await _checkIfNeedsUpdateUserInfo();
    if (notify) {
      _callbackState(
        _isAllTaskFinished
            ? SteamInfoPickerTaskState.finished
            : SteamInfoPickerTaskState.idle,
        false,
      );
    }
  }

  _setAll() async {
    if (_isWorking) {
      return;
    }

    _callbackState(SteamInfoPickerTaskState.busy, false);
    await _setTradeOfferUrl(notify: false, visible: false);
    await _setApiKey(notify: false, visible: false);
    await _setInventory(notify: false, visible: false);
    _callbackState(
      _isAllTaskFinished
          ? SteamInfoPickerTaskState.finished
          : SteamInfoPickerTaskState.idle,
      false,
    );
  }

  _checkIfInventoryPublic() {
    if (defaultUserModel.steamInventoryVisibilityIsEffective) {
      return;
    }
    _setInventory(notify: true, visible: false);
  }

  _checkIfNeedsUpdateUserInfo() async {
    if (_isAllTaskFinished) {
      await defaultUserModel.refreshUserInfo();
    }
  }

  bool get _isAllTaskFinished => [_tradeOfferTask, _apiKeyTask, _inventoryTask]
      .where((element) => element.state != SteamInfoPickerTaskState.finished)
      .isEmpty;

  bool get _isWorking => [_tradeOfferTask, _apiKeyTask, _inventoryTask]
      .where((element) => element.state == SteamInfoPickerTaskState.busy)
      .isNotEmpty;

  _callbackState(SteamInfoPickerTaskState state, bool visible) {
    if (widget.onStateChange != null) {
      widget.onStateChange!(state, visible);
    }
  }

  Widget _getTradeOfferTrailingWidget() {
    switch (_tradeOfferTask.state) {
      case SteamInfoPickerTaskState.idle:
        return _buildActionButton(_setTradeOfferUrl);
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

  Widget _getApiKeyTrailingWidget() {
    switch (_apiKeyTask.state) {
      case SteamInfoPickerTaskState.idle:
        return _buildActionButton(_setApiKey);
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

  Widget _getInventoryTrailingWidget() {
    switch (_inventoryTask.state) {
      case SteamInfoPickerTaskState.idle:
        return Text(
          S.current.unpublished,
          style: TextStyle(color: AppColors.alarmRed, fontSize: 24.customFit),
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

  @override
  initState() {
    super.initState();
    _setAllSubscription = widget.setAllToggle?.listen((event) {
      _setAll();
    });

    /// 主动获取库存公开状态
    Future.delayed(const Duration(microseconds: 250), _checkIfInventoryPublic);
  }

  @override
  dispose() {
    _setAllSubscription?.cancel();
    super.dispose();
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
              leading: HeaderText("${S.current.tradeUrlSteam}："),
              afterLeading: InkWell(
                onTap: () {
                  _setTradeOfferUrl(visible: true, notify: false);
                },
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
                onTap: () {
                  _setApiKey(visible: true, notify: false);
                },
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
              leading: HeaderText("${S.current.inventoryDisclosureSteam}："),
              afterLeading: InkWell(
                onTap: () {
                  _setInventory(visible: true, notify: false);
                },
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
