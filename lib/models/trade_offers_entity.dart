import 'package:guard/generated/json/base/json_convert_content.dart';

class TradeOffersEntity with JsonConvert<TradeOffersEntity> {
  late int code;
  List<TradeOffersData>? data;
  late String msg;
  late int total;
}

class TradeOffersData with JsonConvert<TradeOffersData> {
  String? callbackUrl;
  String createTime = '';
  String? currency;
  String? expireTime;
  String? generateAssets;
  String? modifyTime;
  String offerId = "";
  int? receiverAmount;
  String? receiverAvatar;
  int? receiverCount;
  String? receiverItemIds;
  List<TradeOffersDataItem>? receiverItems;
  String? receiverName;
  String? receiverOpenId;
  String? receiverProducts;
  String? receiverProductsUrl;
  String? remark;
  int? senderAmount;
  String? senderAvatar;
  int? senderCount;
  String? senderItemIds;
  List<TradeOffersDataItem>? senderItems;
  String? senderName;
  String? senderOpenId;
  String? senderProducts;
  String? senderProductsUrl;
  int? state;
  int? direction;/// 1: sender 2: receiver

  String senderItemDesc() {
    if (senderProducts != null && senderProducts!.length > 0) {
      return '给出： $senderCount 件物品： $senderProducts 等';
    }
    return '';
  }

  String receiverItemDesc() {
    if (senderProducts != null && senderProducts!.length > 0) {
      return '获得： $senderCount 件物品： $senderProducts 等';
    }
    return '';
  }

  String itemDesc() {
    if (senderProducts != null && senderProducts!.length > 0) {
      return '件物品： $senderProducts 等';
    }else{
      return '件物品';
    }
  }

  String itemDesc2() {
    if (receiverProducts != null && receiverProducts!.length > 0) {
      return '件物品： $receiverProducts 等';
    }else{
      return '件物品';
    }
  }

  String desc() {
    String rs = '接受报价 来自 $senderName ';
    if (direction == 2) {
      rs = '接受报价 来自 $senderName ';
    } else if (direction == 1) {
      rs = '发起报价 至 $receiverName ';
    }
    if(state==-1||state==-2){
      rs = rs + '(待确认)';
    }
    return rs;
  }
}

class TradeOffersDataItem with JsonConvert<TradeOffersDataItem> {
  int? appId;
  int? category;
  String? currency;
  String? iconUrl;
  String? marketHashName;
  String? name;
  int? priceSteam;
  String? quality;
  String? rarity;
}
