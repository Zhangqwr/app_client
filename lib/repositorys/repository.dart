// import '../utils/request.dart';

import 'dart:convert';

import 'package:guard/main.dart';
import 'package:guard/models/account_entity.dart';
import 'package:guard/models/api_result_entity.dart';
import 'package:guard/models/app_version_entity.dart';
import 'package:guard/models/boolean_entity.dart';
import 'package:guard/models/offer_detail_entity.dart';
import 'package:guard/models/recover_status_entity.dart';
import 'package:guard/models/trade_info_entity.dart';
import 'package:guard/models/trade_offers_entity.dart';
import 'package:guard/pages/AppMain/trade_offer/trade_offer.dart';
import 'package:guard/repositorys/request.dart';
import 'package:guard/utils/log_utils.dart';
import 'package:guard/utils/otp_util.dart';
import 'package:guard/widgets/toast.dart';
import 'package:guard/routes/routeName.dart';
import 'package:sp_util/sp_util.dart';

class Repository {
  static Future login(String username, String password,String deviceUUID) async {
    Log.d('login: $username $password ');
    var map = await Request.post('/api/login/passwd', params: {
      'userName': username,
      'passwordProcess': password,
      'deviceUUID':deviceUUID,
    });
    AccountEntity response = AccountEntity().fromJson(map);
    Log.d('login response: $response');
    if (response.code != 0) {
      toastInfo(response.msg);
    }
    return response;
  }

  static Future logout() async {
    var response = await Request.post('/api/login/logout');
    Log.d('logout response: $response');
    return response;
  }

  static Future getLatestAppVersion() async {
    var response = await Request.post('/api/login/appLatestVersion',params:{
      'appName': 'vsn',
      'type':2
    });
    Log.d('appVersions response: $response');
    AppVersionEntity rs = AppVersionEntity().fromJson(response);
    return rs;
  }

  static Future batchCheckRecoverStatus(List<String> recovers) async {
    var str = recovers.join(",");
    var response = await Request.post('/api/login/batchCheckRecovers',params:{
      'recovers': str,
    });
    Log.d('batchCheckRecoverStatus response: $response');
    RecoverStatusEntity rs = RecoverStatusEntity().fromJson(response);
    return rs;
  }


  static Future checkAuthToken(String code) async {
    var response =
    await Request.post('/api/user/account/checkAuthToken', params: {
      'code': code,
    });
    Log.d('check auth token response: $response');
    BooleanDataEntity rs = BooleanDataEntity().fromJson(response);
    return rs;
  }


  static Future bindGuard(String recover,String code) async {
    var map = await Request.post('/api/user/account/bindGuard', params: {
      'recover': recover,
      'code': code,
    });
    Log.d('bindGuard response: $map');
    AccountEntity response = AccountEntity().fromJson(map);
    if (response.code != 0) {
      toastInfo(response.msg);
      if(response.code == 1000){
        SpUtil.remove("profile");
        MyApp.navigatorKey.currentState!.pushNamed(RouteName.login);
      }
    }

    return response;
  }

  static Future removeGuard(String recover) async {
    String code = OtpUtil.recover2digit(recover).toString();
    var map = await Request.post('/api/user/account/removeGuard', params: {
      'recover': recover,
      'code': code,
    });
    Log.d('removeGuard response: $map');

    ApiResultEntity response = ApiResultEntity().fromJson(map);
    Log.d('login response: $response');
    if (response.code != 0) {
      toastInfo(response.msg);
    }

    return response;
  }

  static Future removeGuardByPhone(String code) async {
    var map =
        await Request.post('/api/user/account/removeGuardByPhone', params: {
      'code': code,
    });
    ApiResultEntity response = ApiResultEntity().fromJson(map);
    Log.d('removeGuardByPhone response: $response');
    return response;
  }

  // reason: login登陆验证 guard:验证器
  static Future sendPhoneVerifyCode(String reason) async {
    var map =
        await Request.post('/api/user/account/sendPhoneVerifyCode', params: {
      'reason': reason,
    });
    ApiResultEntity response = ApiResultEntity().fromJson(map);
    Log.d('sendPhoneVerifyCode response: $response');
    return response;
  }

  //id: 报价id,accept:1:同意确认 4:不同意确认 2:接受报价，3:拒绝报价
  static Future replyConfirm(String offerId,int accept) async {
    String api = (accept==1||accept==4)?'/api/tradeoffer/confirm':'/api/tradeoffer/reply';
    var map =
    await Request.post(api, params: {
      'offerId': offerId,
      'accept': accept
    });
    ApiResultEntity response = ApiResultEntity().fromJson(map);
    Log.d('replyConfirm response: $response');
    return response;
  }

  //
  static Future<List<TradeOffersData>> tradeOfferList(int pageNumber) async {
    Log.e('tradeOfferList request: $pageNumber');

    var map = await Request.get('/api/tradeoffer/list', params: {
      'pageNumber': pageNumber,
      'pageSize': 10,
      'type': 4,
    });
    Log.e('tradeOfferList response: $map');
    TradeOffersEntity response = TradeOffersEntity().fromJson(map);
    if (response.code != 0) {
      toastInfo(response.msg);

      if(response.code == 1000){
        SpUtil.remove("profile");
        MyApp.navigatorKey.currentState!.pushNamed(RouteName.login);
      }
      return List.empty();
    } else {
      return response.data!;
    }
  }

  static Future<OfferDetailData?> tradeOfferDetail(String offerId,String? userOpenId) async {
    Log.e('tradeOfferDetail request: $offerId');
    var map = await Request.get('/api/tradeoffer/detail', params: {
      'offerId': offerId,
    });
    Log.e('tradeOfferDetail response: $map');
    OfferDetailEntity response = OfferDetailEntity().fromJson(map);
    if (response.code != 0) {
      toastInfo(response.msg);
      if(response.code == 1000){
        SpUtil.remove("profile");
        MyApp.navigatorKey.currentState!.pushNamed(RouteName.login);
      }
      return null;
    } else {
      // 再请求交易信息
      String objOpenid = "";

      // 根据item与当前user的信息比较来判断方向
      if (response.data!.receiverOpenId == userOpenId) {
        objOpenid = response.data!.senderOpenId!;
      } else if (response.data!.senderOpenId == userOpenId) {
        objOpenid = response.data!.receiverOpenId!;
      }
      OfferDetailData? rs = response.data!;
      var tradeInfo = await getTradeInfo(objOpenid);
      rs.tradeInfoData = tradeInfo;
      return rs;
    }
  }

  static Future<TradeInfoData> getTradeInfo(String openId) async {
    var map = await Request.get('/api/inventory/getTradeCount', params: {
      'objOpenId': openId,
    });
    TradeInfoEntity response = TradeInfoEntity().fromJson(map);
    if (response.code != 0) {
      toastInfo(response.msg);
      if(response.code == 1000){
        SpUtil.remove("profile");
        MyApp.navigatorKey.currentState!.pushNamed(RouteName.login);
      }
      return new TradeInfoData();
    } else {
      return response.data!;
    }
  }
}
