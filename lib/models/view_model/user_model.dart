import 'package:built_collection/built_collection.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/api/api_config.dart';
import 'package:cs2go_app/api/cookie_jar.dart';
import 'package:cs2go_app/events/logout_event.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/follow_class_ids_model.dart';
import 'package:cs2go_app/models/follow_market_ids_model.dart';
import 'package:cs2go_app/pages/order/order_extension.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter/cupertino.dart';
import 'package:openapi/openapi.dart';
import 'package:sp_util/sp_util.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// 全局公用的用户模型
UserModel defaultUserModel = UserModel();

class UserModel extends ChangeNotifier {
  static const String profile = 'profile';
  static const String steamCookies = 'steam_cookies';

  Account? _user;

  Account? get user => _user;

  bool get hasUser {
    _user = SpUtil.getObj2(
        profile, (v) => standardSerializers.fromJson(Account.serializer, v));
    return _user != null;
  }

  String get showName {
    if (login()) {
      return _user!.nickname;
    } else {
      return "未登录";
    }
  }

  String showPhone(BuildContext context) {
    if (login()) {
      // 4~7位显示为*
      try {
        return _user!.phoneNumber == null
            ? S.of(context).bindPhoneNumber
            : _user!.phoneNumber!.replaceFirst(RegExp(r'\d{4}'), '****', 3);
      } catch (_) {
        return _user!.phoneNumber!;
      }
    } else {
      return "";
    }
  }

  String get avatar {
    if (login()) {
      return _user!.avatarUrl ?? "";
    } else {
      return "";
    }
  }

  ImageProvider get showAvatar {
    if (login()) {
      return NetworkImage(avatar);
    }
    return AssetImage(Assets.images.home.headPic.path);
  }

  ImageProvider get showSteamAvatar {
    if (login() && user?.steamAvatarUrl != null) {
      return NetworkImage(user!.steamAvatarUrl!);
    }
    return AssetImage(Assets.images.home.headPic.path);
  }

  /// 账户总额 = 可提现余额+不可提现余额
  String get allBalance {
    if (login()) {
      var ret = (_user!.balance ?? 0) + (_user!.cashBalance ?? 0);
      return ret.toStringAsFixed(2);
    } else {
      return "0";
    }
  }

  Decimal get validBalance {
    return Decimal.parse(allBalance);
  }

  /// 不可提现余额
  String get balance {
    if (login()) {
      return _user!.balance!.toStringAsFixed(2);
    }
    return "0";
  }

  /// 可提现余额
  String get cashBalance {
    if (login()) {
      return _user!.cashBalance!.toStringAsFixed(2);
    }
    return "0";
  }

  /// 冻结余额
  String get freezeBalance {
    if (login()) {
      return _user!.freezeBalance!.toStringAsFixed(2);
    }
    return "0";
  }

  /*
  初始化方法
   */
  UserModel() {
    _user = SpUtil.getObj2(profile, (v) {
      return standardSerializers.fromJson(Account.serializer, v);
    });
  }

  // 渲染中使用
  bool login() {
    return _user != null;
  }

  String currency() {
    if (_user != null) {
      return _user!.currency!;
    }
    return 'thb';
  }

  // 渲染中使用
  bool isMe(int? accountId) {
    return _user != null && _user!.id == accountId;
  }

  /*
   一般逻辑中使用,不需要context
   */
  static bool isLogin() {
    Account? _user = SpUtil.getObj2(
        profile, (v) => standardSerializers.fromJson(Account.serializer, v));
    return _user != null;
  }

  /// 获取本地缓存的原始用户信息
  static dynamic userOriginalMsg() {
    final msg = SpUtil.getObj2(profile, (v) {
      return v;
    });
    return msg;
  }

  /*
  调用接口更新用户信息
   */
  Future<void> refreshUserInfo({String? token}) async {
    if (login() == false) {
      return;
    }
    try {
      final instance = BaseNetWork.instance.openapi.getMeApi();
      Map<String, dynamic>? header =
          (token == null) ? {} : {"Authorization": token};
      var user = await instance.me(headers: header);
      if (user.data != null && user.data!.code == 0) {
        saveUser(user.data!.data!);
      } else {
        clearUser();
      }
    } catch (_) {}
  }

  /*
  调用接口更新用户信息（前端未登录时）
   */
  Future<Account?> refreshUserInfoWithNotLogin({String? token}) async {
    try {
      final instance = BaseNetWork.instance.openapi.getMeApi();
      Map<String, dynamic>? header =
          (token == null) ? {} : {"Authorization": token};
      var user = await instance.me(headers: header);
      if (user.data != null && user.data!.code == 0) {
        saveUser(user.data!.data!);
        return user.data!.data!;
      } else {
        clearUser();
        return null;
      }
    } catch (e) {
      Log.d(e);
    }
    return null;
  }

  /*
  退出登录: 一定注销
   */
  Future<bool> logout() async {
    try {
      await BaseNetWork.instance.openapi.getLoginApi().logout();
    } catch (_) {
      // return false;
    }
    await MyCookie.cookieJar.delete(Uri.parse(ApiConfig.baseURL), true);
    clearUser();
    var cookieManager = CookieManager();
    cookieManager.clearCookies();
    SteamUtils.clearSteamCookies();
    // 退出登录的通知
    eventBusUtil.emit(LogoutEvent());
    return true;
  }

  /*
  获取当前cookie中的token
   */
  Future<String?> getToken() async {
    var cookies =
        await MyCookie.cookieJar.loadForRequest(Uri.parse(ApiConfig.baseURL));
    String? token;
    for (int i = 0; i < cookies.length; i++) {
      if (cookies[i].name == "Authorization") {
        token = cookies[i].value;
        break;
      }
    }
    return token;
  }

  /*
  保存steam cookies
   */
  // saveSteamCookies(List<Cookie> cookies) {
  // List<String> cookiesStr = [];
  // for(int i = 0; i<cookies.length;i++){
  //   cookiesStr.add(cookies[i].toString());
  // }
  // SpUtil.putStringList(steamCookies, cookiesStr);
  //   SpUtil.putObjectList(steamCookies, cookies);
  // }

  /*
  获取steam cookies
   */
  // List<Cookie> getSteamCookies() {
  //   var t = SpUtil.getObjectList(steamCookies);
  //   List<String>? cookiesStr = SpUtil.getStringList(steamCookies);
  //   List<Map<dynamic,dynamic>> cookies = [];
  //
  //   if(t!=null){
  //
  //     for(int i=0;i<t.length;i++){
  //       var a = t[i];
  //       cookies.add(a);
  //     }
  //   }
  //
  //   return [];
  // }

  /*
  保存用户信息
  user 用户信息
  noNeedReloadOtherData 不需要刷新跟用户相关的其他信息（设置昵称、密码等时候）
   */
  saveUser(Account user, {bool? noNeedReloadOtherData}) {
    bool needRefreshData = false;
    // 代表登录，更新相关信息
    if (_user?.id != user.id) {
      needRefreshData = true;
    }
    // 保存用户信息
    _user = user;
    SpUtil.putString(
        profile, standardSerializers.toJson(Account.serializer, _user));

    if (needRefreshData) {
      updateUserRelationData();
    }
    EventTracker.updateDataRangersUserUniqueId();
    notifyListeners();
  }

  /// 清除持久化的用户数据
  clearUser() {
    // 清理用户信息
    _user = null;
    SpUtil.remove(profile);
    updateUserRelationData(clear: true);
    EventTracker.updateDataRangersUserUniqueId();
    // 清除用户相关的网络数据
    notifyListeners();
  }

  /*
  更新登录用户相关的附加网络数据
   */
  Future<void> updateUserRelationData({bool? clear}) async {
    // 清除
    if (clear != null && clear == true) {
      overallFollowMarketIdsModel.clearListData();
      overallFollowClassIdsModel.clearListData();
      // 恢复默认店铺 icon
      await clearStateOfTheStore();
    }
    // 更新
    else {
      if (login()) {
        await overallFollowMarketIdsModel.refresh();
        await overallFollowClassIdsModel.refresh();
        // 更新店铺状态
        await loginUpdateStateOfTheStore();
        // 更新我的 - 各种订单数量
        await updateAccountStatic();
      } else {
        Log.d('未登录');
      }
    }
  }

  /// 未读消息数量
  int get unreadMessageCount => _unreadMessageCount;
  int _unreadMessageCount = 0;

  updateUnreadMessage() async {
    if (_user == null) {
      return;
    }
    try {
      final response =
          await BaseNetWork.instance.openapi.getMeApi().unreadMessageCount();
      _unreadMessageCount = response.data?.data ?? 0;
      notifyListeners();
    } catch (_) {}
  }

  int get unhandleTradeOffer => _unhandleTradeOffer;
  int _unhandleTradeOffer = 0;
  updateUnhandleTradeOffer() async {
    if (_user == null) {
      return;
    }
    try {
      final resp = await BaseNetWork.instance.openapi
          .getTradeOfferApi()
          .tradeOfferPending();
      _unhandleTradeOffer =
          (resp.data?.data?.where((p0) => p0.isNeedsTradeOfferCenterHandle) ??
                  [])
              .length;
    } catch (_) {}
  }

  clearUnreadMessage() async {
    _unreadMessageCount = 0;
    notifyListeners();
    if (_user == null) {
      return;
    }
    try {
      await BaseNetWork.instance.openapi.getMeApi().readMessage(
          identifiers: Identifiers((i) {
        i.identifiers = ListBuilder<int>([-1]);
      }));
    } catch (_) {}
  }

  readMessageByIds(List<int> ids) async {
    try {
      await BaseNetWork.instance.openapi.getMeApi().readMessage(
          identifiers: Identifiers((i) {
        i.identifiers = ListBuilder<int>(ids);
      }));
    } catch (_) {}
  }

  // 店铺状态  0 开启  1 关闭
  AssetGenImage stateOfTheStoreIcon = Assets.images.my.iconMenuShop;
  loginUpdateStateOfTheStore() async {
    if (_user == null) {
      return;
    }
    try {
      final response = await BaseNetWork.instance.openapi.getMeApi().mySeller();
      final result = response.data!.data!;
      if (login()) {
        updateStateOfTheStore(result.state);
      }
      ;
      notifyListeners();
    } catch (_) {}
  }

  updateStateOfTheStore(int? state) async {
    if (login()) {
      switch (state) {
        case 0:
          stateOfTheStoreIcon = Assets.images.my.iconMenuShopSet;
          break;
        case 1:
          stateOfTheStoreIcon = Assets.images.my.iconMenuShopSetOff;
          break;
        case 2:
          stateOfTheStoreIcon = Assets.images.my.iconMenuShopSetOff;
          break;
        default:
          stateOfTheStoreIcon = Assets.images.my.iconMenuShop;
          break;
      }
      notifyListeners();
    }
    ;
  }

  clearStateOfTheStore() async {
    stateOfTheStoreIcon = Assets.images.my.iconMenuShop;
  }

  // 获取用户统计信息
  OrderStatics? accountStatic;
  updateAccountStatic() async {
    if (_user == null) {
      return;
    }
    try {
      final response =
          await BaseNetWork.instance.openapi.getMeApi().orderStatics();
      final result = response.data!.data!;
      accountStatic = result;
      notifyListeners();
    } catch (_) {}
  }

  // steam 状态
  AssetGenImage get verifyState {
    if (login()) {
      // steamInventoryVisibility 3: 公开 其他失败
      // verifyState   0未验证，1已认证，能交易，2认证失败，不能交易
      if (_user!.verifyState == 2) {
        return Assets.images.my.iconMenuSteamSetNottrade;
      }
      if (_user!.steamTradeUrl != null &&
          _user!.steamApiKey != null &&
          _user!.steamInventoryVisibility == 3) {
        return Assets.images.my.iconMenuSteamSet;
      } else {
        return Assets.images.my.iconMenuSteamSetWarn;
      }
    }
    ;
    return Assets.images.my.iconMenuSteamSet;
  }
}

/// 关于Steam信息的用户扩展
extension UserModelSteamMsg on UserModel {
  /// 获取最新的交易链接
  String? get lastedSteamTradeUrl {
    return user?.steamTradeUrl;
  }

  /// 交易链接是否有效
  bool get steamTradeUrlIsEffective {
    final steamTradeUrl = lastedSteamTradeUrl;
    return steamTradeUrl != null && steamTradeUrl.isNotEmpty;
  }

  /// 获取最新的API KEY
  String? get lastedSteamApiKey {
    return user?.steamApiKey;
  }

  /// 最新的API KEY是否有效
  bool get steamApiKeyIsEffective {
    final steamApiKey = lastedSteamApiKey;
    return steamApiKey != null && steamApiKey.isNotEmpty;
  }

  /// 获取最新的库存公开状态
  int? get lastedSteamInventoryVisibility {
    return user?.steamInventoryVisibility;
  }

  /// 最新的库存公开状态是否有效
  bool get steamInventoryVisibilityIsEffective {
    final steamInventoryVisibility = lastedSteamInventoryVisibility;
    return steamInventoryVisibility != null && steamInventoryVisibility == 3;
  }

  /// Steam信息是否完整（交易链接有效、API KEY有效、库存公开状态有效）
  bool get steamMsgIsPerfect {
    if (defaultUserModel.login()) {
      return defaultUserModel.steamTradeUrlIsEffective &&
          defaultUserModel.steamApiKeyIsEffective &&
          defaultUserModel.steamInventoryVisibilityIsEffective;
    }
    // 未登录，不显示steam状态
    return true;
  }
}
