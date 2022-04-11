// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a th locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'th';

  static String m0(param1, param2) =>
      "เปลี่ยนแปลงราคา สำเร็จ ${param1} ชิ้น ไม่สำเร็จ ${param2} ชิ้น";

  static String m1(param1) =>
      "ยืนยันเอาไอเท็มที่เลือกแล้วลงหรอคะ？（ทั้งหมด ${param1} ชิ้น）";

  static String m2(name) => "语言 ${name}";

  static String m3(param1, param2) =>
      "ยอดซื้อ ${param1} ชิ้น สำเร็จแล้ว ${param2} ชิ้น  อยากจะยุติออร์เดอร์หรอไม่";

  static String m4(error) => "${error}";

  static String m5(name) => "เปลี่ยนเป็น${name}";

  static String m6(param1, param2) =>
      "เอาสินค้าลง  สำเร็จ ${param1} ชิ้น ไม่สำเร็จ ${param2} ชิ้น";

  static String m7(param1, param2) => "${param1} , s ${param2}";

  static String m8(param1, param2) =>
      "วางขายสินค้า สำเร็จ ${param1} ชิ้น ไม่สำเร็จ ${param2} ชิ้น";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
        "Resend": MessageLookupByLibrary.simpleMessage("ส่งใหม่"),
        "abrasion": MessageLookupByLibrary.simpleMessage("รอยขีด"),
        "accountExceptionContactCustomerService":
            MessageLookupByLibrary.simpleMessage("账号异常，请联系客服th"),
        "accountMsg": MessageLookupByLibrary.simpleMessage("ข้อมูลบัญชี"),
        "accountViolationRemindMsg": MessageLookupByLibrary.simpleMessage(
            "ตรวจพบว่าไอดีของคุณละเมิดกฎและฟังก์ชั่นการจัดหาไอเท็มถูกบล็อก โปรดลองอีกครั้งในภายหลัง"),
        "aliPay": MessageLookupByLibrary.simpleMessage("จ่ายโด้ย AliPay"),
        "all": MessageLookupByLibrary.simpleMessage("ทั้งหมด"),
        "allHadRead":
            MessageLookupByLibrary.simpleMessage("ได้อ่านทั้งหมดแล้ว"),
        "allSelect": MessageLookupByLibrary.simpleMessage("เลือกทั้งหมด"),
        "appName": MessageLookupByLibrary.simpleMessage("ภาษาไทย"),
        "appearance": MessageLookupByLibrary.simpleMessage("ภายนอก"),
        "avatar": MessageLookupByLibrary.simpleMessage("รูปโปรไฟล์"),
        "backToPreviousStep": MessageLookupByLibrary.simpleMessage("返回上一步th"),
        "balancePay":
            MessageLookupByLibrary.simpleMessage("จ่ายด้วยยอดคงเหลือ"),
        "bindPhoneNumber":
            MessageLookupByLibrary.simpleMessage("ผูกเบอร์มือถือ"),
        "bindPhoneNumberError":
            MessageLookupByLibrary.simpleMessage("ผูกเบอร์มือถือไม่สำเร็จ"),
        "bindPhoneNumberSuc":
            MessageLookupByLibrary.simpleMessage("ผูกเบอร์มือถือสำเร็จ"),
        "bindPhoneRemindMsg": MessageLookupByLibrary.simpleMessage(
            "จะใช้เพื่อแจ้งบัญชีของคุณและข้อมูลการซื้อขาย"),
        "bindSteamHadProblemRemind": MessageLookupByLibrary.simpleMessage(
            "มีปัญหาในการผูกมัดกับ Steam หรือไม่? โปรดไปที่ “ศูนย์ช่วยเหลือ” “คำติชม” เพื่อให้ข้อเสนอแนะ"),
        "buyError": MessageLookupByLibrary.simpleMessage("การซื้อไม่สำเร็จ"),
        "buyOrder": MessageLookupByLibrary.simpleMessage("ออเดอร์ซื้อ"),
        "buyPaymentNotice": MessageLookupByLibrary.simpleMessage(
            "หลังจากท่านชำระเงินเร็จ โปรดส่งใบเสนอราคา Steam ภายใน 5 นาที และผู้ขายจะจัดส่งให้ภายใน 12 ชั่วโมง"),
        "buyPrice": MessageLookupByLibrary.simpleMessage("ราคาซื้อ"),
        "buySuc": MessageLookupByLibrary.simpleMessage("การซื้อสำเร็จ"),
        "buyer": MessageLookupByLibrary.simpleMessage("ผู้ซื้อ"),
        "buyerJoinSteam":
            MessageLookupByLibrary.simpleMessage("ผู้ซื้อเข้าร่วม Steam："),
        "carefullyOrnaments": MessageLookupByLibrary.simpleMessage("ยอดนิดยอม"),
        "carefullyOrnamentsTitle":
            MessageLookupByLibrary.simpleMessage("เลือกไอเท็ม"),
        "changePriceResultNumberNotice": m0,
        "checkBuyerMsgAndWaitBuyerReceive": MessageLookupByLibrary.simpleMessage(
            "สังเกตการตรวจสอบข้อมูลsteamของผู้ซื้อ หลังจากการยืนยัน โปรดรอให้ผู้ซื้อยอมรับราคาเสนอ"),
        "close": MessageLookupByLibrary.simpleMessage("ปิด"),
        "codeVerficationHadSend":
            MessageLookupByLibrary.simpleMessage("ส่งรหัส OTP ยืนยันแล้ว"),
        "codeVerficationSendError":
            MessageLookupByLibrary.simpleMessage("ส่งรหัสOTPยืนยันไม่สำเร็จ"),
        "codeVerification": MessageLookupByLibrary.simpleMessage("รหัส OTP"),
        "commonBtnTitleBack": MessageLookupByLibrary.simpleMessage("กลับ"),
        "commonBtnTitleBuy": MessageLookupByLibrary.simpleMessage("สั่งซื้อ"),
        "commonBtnTitleCancel": MessageLookupByLibrary.simpleMessage("ยกเลิก"),
        "commonBtnTitleChangePrice":
            MessageLookupByLibrary.simpleMessage("เปลี่ยนราคา"),
        "commonBtnTitleConfirm": MessageLookupByLibrary.simpleMessage("ยืนยัน"),
        "commonBtnTitleDealHistory":
            MessageLookupByLibrary.simpleMessage("ประวัติธุรกรรม"),
        "commonBtnTitleHistoricalTrend":
            MessageLookupByLibrary.simpleMessage("ราคาที่ผ่านมา"),
        "commonBtnTitleReset":
            MessageLookupByLibrary.simpleMessage("ตั้งค่าใหม่"),
        "commonBtnTitleSell": MessageLookupByLibrary.simpleMessage("ขายออก"),
        "commonBtnTitleSupply": MessageLookupByLibrary.simpleMessage("จัดหา"),
        "commonBtnTitleSure": MessageLookupByLibrary.simpleMessage("คอนเฟิร์ม"),
        "commonBtnTitleTermination":
            MessageLookupByLibrary.simpleMessage("ยุติ"),
        "commonBtnTitleToMarket":
            MessageLookupByLibrary.simpleMessage("ไปตลาดซื้อขาย"),
        "commonBtnTitleWant":
            MessageLookupByLibrary.simpleMessage("คำสั่งซื้อ"),
        "completeSetup": MessageLookupByLibrary.simpleMessage("完成设置th"),
        "confirmBinding": MessageLookupByLibrary.simpleMessage("ยืนยันผูกพัน"),
        "confirmChangePrice":
            MessageLookupByLibrary.simpleMessage("ยืนยันเปลี่ยนแปลงราคา"),
        "confirmDownTheShelvesSelectedGoods": m1,
        "confirmOffer":
            MessageLookupByLibrary.simpleMessage("ยืนยันใบเสนอราคา"),
        "confirmProvide":
            MessageLookupByLibrary.simpleMessage("ยืนยันจัดหาไอเท็ม"),
        "confirmTermination":
            MessageLookupByLibrary.simpleMessage("ยืนยันยุติสั่ง"),
        "confirmWant": MessageLookupByLibrary.simpleMessage("ยืนยันการซื้อ"),
        "continueLearning":
            MessageLookupByLibrary.simpleMessage("เรียนรู้ต่อไป"),
        "continuePay": MessageLookupByLibrary.simpleMessage("จ่ายต่อ"),
        "cookieClause":
            MessageLookupByLibrary.simpleMessage("เงื่อนไขคุกกี้คุกกี้"),
        "copy": MessageLookupByLibrary.simpleMessage("คัดลอก"),
        "copyFail": MessageLookupByLibrary.simpleMessage("คัดลอกไม่สำเร็จ"),
        "copySuc": MessageLookupByLibrary.simpleMessage("คัดลอกสำเร็จ"),
        "createWantResultToast":
            MessageLookupByLibrary.simpleMessage("สร้างประกาศซื้อได้สำเร็จ"),
        "currencySymbol": MessageLookupByLibrary.simpleMessage("฿"),
        "currentHighest":
            MessageLookupByLibrary.simpleMessage("สูงสุดในปัจจุบัน"),
        "currentLanguage": m2,
        "currentSelling": MessageLookupByLibrary.simpleMessage("การขาย"),
        "currentSellingNum":
            MessageLookupByLibrary.simpleMessage("ชิ้นกำลลังขายอยู่"),
        "currentWanting": MessageLookupByLibrary.simpleMessage("ประกาศซื้อ"),
        "day": MessageLookupByLibrary.simpleMessage("วัน"),
        "downTheShelves": MessageLookupByLibrary.simpleMessage("เอาสินค้าลง"),
        "downTheShelvesConfirm":
            MessageLookupByLibrary.simpleMessage("ยืนยันเอาสินค้าลง"),
        "endWantingToolTips": m3,
        "error": m4,
        "estimatePrice": MessageLookupByLibrary.simpleMessage("ประเมินราคา"),
        "estimatedUnfreezingBalance":
            MessageLookupByLibrary.simpleMessage("การตรึงยอดเงินคงเหลือ:"),
        "expiresTime": MessageLookupByLibrary.simpleMessage("เกินวันที่ระบุ"),
        "fail": MessageLookupByLibrary.simpleMessage("ไม่สำเร็จ"),
        "failedToGetPleaseTryAgain":
            MessageLookupByLibrary.simpleMessage("获取失败，请重试th"),
        "filterSortAbrasionAscending":
            MessageLookupByLibrary.simpleMessage("รอยขีดจากน้อยไปมาก"),
        "filterSortAbrasionDescending":
            MessageLookupByLibrary.simpleMessage("รอยขีดจากมากไปน้อย"),
        "filterSortDefault":
            MessageLookupByLibrary.simpleMessage("เริ่มต้นการเรียงลำดับ"),
        "filterSortLastedRelease":
            MessageLookupByLibrary.simpleMessage("สินค้าวางขายใหม่สุด"),
        "filterSortPriceAscending":
            MessageLookupByLibrary.simpleMessage("ราคาจากถูกถึงแพง"),
        "filterSortPriceDescending":
            MessageLookupByLibrary.simpleMessage("ราคาจากแพงถึงถูก"),
        "flowDetails":
            MessageLookupByLibrary.simpleMessage("รายละเอียดการเงิน"),
        "follow": MessageLookupByLibrary.simpleMessage("ติดตาม"),
        "fromSteamRelease":
            MessageLookupByLibrary.simpleMessage("วางขายสินค้าจาก Steam"),
        "getApiKeyReasonTips": MessageLookupByLibrary.simpleMessage(
            "ผู้ขายจำเป็นต้องเปิดเผยช่องเก็บของและจัดเตรียม Steam API KEY สำหรับการตรวจจับใบเสนอราคาธุรกรรม คีย์ API สามารถสอบถามและยกเลิกใบเสนอราคา แต่ไม่สามารถสร้างและรับข้อเสนอ"),
        "getCodeVerification":
            MessageLookupByLibrary.simpleMessage("รับรหัส OTP"),
        "getSteamInfoRemindFirst": MessageLookupByLibrary.simpleMessage(
            "1.ถ้าคุณยังไม่ได้สร้าง API คีย์ คลิกเพื่อรับการตั้งค่า（ต้องเปิดฟังก์ชันการตลาดในแอปSteam และเติมเงินห้าดอลลาร์）"),
        "getSteamInfoRemindHighlight": MessageLookupByLibrary.simpleMessage(
            "โปรดใช้ความระมัดระวังอย่าคลิกลิงก์เผยแพร่ตามอำเภอใจเพื่อป้องกันไม่ให้คีย์ API ถูกแย่งชิง"),
        "getSteamInfoRemindSecond": MessageLookupByLibrary.simpleMessage(
            "2.Steam ไอดีจะต้องผูกกับโทเค็นและผ่านไปมากกว่า 7 วัน"),
        "goLogin": MessageLookupByLibrary.simpleMessage("前往登录"),
        "goToGet": MessageLookupByLibrary.simpleMessage("ไปที่จะได้รับ"),
        "goToPublic": MessageLookupByLibrary.simpleMessage("ไปเปิดเผยคงคลัง"),
        "goodsCDing": MessageLookupByLibrary.simpleMessage("该物品冷却中th"),
        "goodsChangePrice":
            MessageLookupByLibrary.simpleMessage("เปลี่ยนแปลงราคา"),
        "goodsDetail": MessageLookupByLibrary.simpleMessage("รายละเอียดสินค้า"),
        "goodsSelling": MessageLookupByLibrary.simpleMessage("该物品上架中th"),
        "goodsToTheShelves":
            MessageLookupByLibrary.simpleMessage("วางขายไอเท็ม"),
        "goodsUnableToTrade": MessageLookupByLibrary.simpleMessage(
            "ไอเทมชิ้นนี้ไม่สามารถแลกเปลี่ยน"),
        "goodsUnavailable": MessageLookupByLibrary.simpleMessage("该物品不可交易th"),
        "hadFollow": MessageLookupByLibrary.simpleMessage("ติดตามแล้ว"),
        "hadInvalid": MessageLookupByLibrary.simpleMessage("หมดเวลา"),
        "hadWantingNoNewWanting": MessageLookupByLibrary.simpleMessage(
            "ตอนนี้มีโอเด้อกำลังซื้อขายอยู่ไม่สามารถยุติ กรุณายุติการสั่งซื้อหลังจากโอเด้อที่กำลังซื้อขายเสร็จสมบูรณ์"),
        "hintTextInputClassName":
            MessageLookupByLibrary.simpleMessage("กรอกชื่อประเภทสินค้า"),
        "hintTextInputItemName":
            MessageLookupByLibrary.simpleMessage("กรอกชื่อสินค้า"),
        "hintTextInputMaxPrice":
            MessageLookupByLibrary.simpleMessage("ราคาสูงสุด"),
        "hintTextInputMinPrice":
            MessageLookupByLibrary.simpleMessage("ราคาถูกสุด"),
        "hintTextInputPrice":
            MessageLookupByLibrary.simpleMessage("กรุณาใส่ราคา"),
        "hintTextInputTemplateNumber": MessageLookupByLibrary.simpleMessage(
            "กรุณากรอกหมายเลขแม่แบบ 0-1000"),
        "hintsSearchAccessory":
            MessageLookupByLibrary.simpleMessage("กรอกชื่อไอเท็ม"),
        "hotRecommend": MessageLookupByLibrary.simpleMessage("สินค้าHOT"),
        "hotRecommendTitle":
            MessageLookupByLibrary.simpleMessage("หาไอเท็มดีๆ"),
        "iSee": MessageLookupByLibrary.simpleMessage("เข้าใจแล้ว"),
        "immediatelyReceive":
            MessageLookupByLibrary.simpleMessage("ยืนยันรับสินค้าตอนนี้"),
        "immediatelySendOffer":
            MessageLookupByLibrary.simpleMessage("ส่งใบเสนอราคาตอนนี้"),
        "includeNonWithdrawalBalance": MessageLookupByLibrary.simpleMessage(
            "รวมยอดคงเหลือที่ไม่สามารถถอนออก"),
        "inputCodeVerfication":
            MessageLookupByLibrary.simpleMessage("กรอกรับรหัส OTP"),
        "inputPhoneNumber":
            MessageLookupByLibrary.simpleMessage("กรอกเบอร์ โทรศัพท์ของคุณ"),
        "invalidGoods":
            MessageLookupByLibrary.simpleMessage("สินค้าที่ไม่ถูกต้อง"),
        "invalidWant":
            MessageLookupByLibrary.simpleMessage("การซื้อที่ไม่ถูกต้อง"),
        "inventoryDisclosureSteam":
            MessageLookupByLibrary.simpleMessage("เปิดเผย ช่องเก็บของ Steam："),
        "inventoryNotDisclosedManualSetting":
            MessageLookupByLibrary.simpleMessage("库存未公开，请手动设置th"),
        "lackBuyerAndSellerTime":
            MessageLookupByLibrary.simpleMessage("ขาดเวลาผู้ซื้อและผู้ขาย"),
        "languageChangeDesc": m5,
        "languageChangeTitle":
            MessageLookupByLibrary.simpleMessage("เปลี่ยนภาษา"),
        "languageChineseSimplified":
            MessageLookupByLibrary.simpleMessage("简体中文"),
        "languageChineseSimplifiedDesc":
            MessageLookupByLibrary.simpleMessage("จีนตัวย่อ"),
        "languageCurrent": MessageLookupByLibrary.simpleMessage("ภาษาไทย"),
        "languageEnglish": MessageLookupByLibrary.simpleMessage("English"),
        "languageEnglishDesc": MessageLookupByLibrary.simpleMessage("อังกฤษ"),
        "languageThai": MessageLookupByLibrary.simpleMessage("ภาษาไทย"),
        "languageThaiDesc": MessageLookupByLibrary.simpleMessage("ภาษาไทย"),
        "loadErrorTryAgainLater":
            MessageLookupByLibrary.simpleMessage("ไม่สำเร็จ,ลองอีกครั้ง"),
        "logOut": MessageLookupByLibrary.simpleMessage("ออกจากระบบ"),
        "logOutError":
            MessageLookupByLibrary.simpleMessage("ออกจากระบบไม่สำเร็จ"),
        "loginBySteam":
            MessageLookupByLibrary.simpleMessage("เข้าสู่ระบบโดย Steam"),
        "loginFailureReminder":
            MessageLookupByLibrary.simpleMessage("登录失效，请重新登录th"),
        "loginOrRegister":
            MessageLookupByLibrary.simpleMessage("เข้าสู่ระบบ/ลงทะเบียน"),
        "lookHelps": MessageLookupByLibrary.simpleMessage("ดูความช่วยเหลือ"),
        "lookOrder": MessageLookupByLibrary.simpleMessage("ตรวจสอบออร์เดอร์"),
        "lookWant": MessageLookupByLibrary.simpleMessage("ดูการซื้อ"),
        "maxPrice": MessageLookupByLibrary.simpleMessage("ราคาสูงสุด"),
        "maxWantPrice":
            MessageLookupByLibrary.simpleMessage("อยากได้ราคาสูงสุด"),
        "minPrice": MessageLookupByLibrary.simpleMessage("ราคาต่ำสุด"),
        "minSellPrice": MessageLookupByLibrary.simpleMessage("ราคาถูกสุด"),
        "mineMenuItemTitleBuyOrder":
            MessageLookupByLibrary.simpleMessage("ออเดอร์ซื้อ"),
        "mineMenuItemTitleCollectClass":
            MessageLookupByLibrary.simpleMessage("ประเภทสินค้าดิดตาม"),
        "mineMenuItemTitleCollectItem":
            MessageLookupByLibrary.simpleMessage("สินค้าดิดตาม"),
        "mineMenuItemTitleHelpCenter":
            MessageLookupByLibrary.simpleMessage("ศูนย์ช่วยเหลือ"),
        "mineMenuItemTitleMyWant":
            MessageLookupByLibrary.simpleMessage("การประกาศซื้อของฉัน"),
        "mineMenuItemTitleSellingManage":
            MessageLookupByLibrary.simpleMessage("การจัดการการขาย"),
        "mineMenuItemTitleSellingOrder":
            MessageLookupByLibrary.simpleMessage("ออเดอร์ขาย"),
        "mineMenuItemTitleShopSet":
            MessageLookupByLibrary.simpleMessage("การตั้งร้านค้า"),
        "mineMenuItemTitleSteamSet":
            MessageLookupByLibrary.simpleMessage("การตั้งSteam"),
        "mineMenuItemTitleWaitReceive":
            MessageLookupByLibrary.simpleMessage("รอรับสินค้า"),
        "mineMenuItemTitleWaitSend":
            MessageLookupByLibrary.simpleMessage("รอส่งของ"),
        "mineMenuItemTitleWallet":
            MessageLookupByLibrary.simpleMessage("กระเป๋าเงินของฉัน"),
        "mineMenuSectionTitleMyBuy":
            MessageLookupByLibrary.simpleMessage("การซื้อของฉัน"),
        "mineMenuSectionTitleMySell":
            MessageLookupByLibrary.simpleMessage("การขายของฉัน"),
        "monetaryUnit": MessageLookupByLibrary.simpleMessage("หยวน"),
        "more": MessageLookupByLibrary.simpleMessage("เกียวกับ"),
        "myInventory":
            MessageLookupByLibrary.simpleMessage("ช่องเก็บของของฉัน"),
        "nameTags": MessageLookupByLibrary.simpleMessage("ป้ายชื่อ"),
        "needVerify": MessageLookupByLibrary.simpleMessage("需要验证"),
        "needVerifyYourSteamAccount":
            MessageLookupByLibrary.simpleMessage("需要验证您绑定的Steam账号，请登录完成验证"),
        "nickName": MessageLookupByLibrary.simpleMessage("ชื่อเล่น"),
        "noCollectClass":
            MessageLookupByLibrary.simpleMessage("ยังไม่มีสินค้าที่ถูกใจ"),
        "noCollectItem":
            MessageLookupByLibrary.simpleMessage("ยังไม่ได้ติดตามสินค้าได"),
        "noneTransaction":
            MessageLookupByLibrary.simpleMessage("ซื้อขายไม่ได้"),
        "normalTransaction":
            MessageLookupByLibrary.simpleMessage("ซื้อขายอย่างปกติ"),
        "noticeSystem": MessageLookupByLibrary.simpleMessage("ระบบแจ้งเตือน"),
        "noticeTransaction":
            MessageLookupByLibrary.simpleMessage("การแจ้งเตือนการทำธุรกรรม"),
        "number": MessageLookupByLibrary.simpleMessage("จำนวน"),
        "obtain": MessageLookupByLibrary.simpleMessage("ได้รับ"),
        "offLine": MessageLookupByLibrary.simpleMessage("ออฟไลน์"),
        "onLine": MessageLookupByLibrary.simpleMessage("ออนไลน์"),
        "oneKeyFixPrice":
            MessageLookupByLibrary.simpleMessage("ปุ่มเดียวตกลงราคา"),
        "oneKeySet": MessageLookupByLibrary.simpleMessage("ตั้งค่าปุ่มเดียว"),
        "operation": MessageLookupByLibrary.simpleMessage("operation"),
        "orderBuyLog": MessageLookupByLibrary.simpleMessage("ประวัติการซื้อ"),
        "orderDetail":
            MessageLookupByLibrary.simpleMessage("รายละเอียดการสั่งซื้อ"),
        "orderNumber": MessageLookupByLibrary.simpleMessage("หมายเลขออเดอร์"),
        "orderTime": MessageLookupByLibrary.simpleMessage("เวลาสั่งซื้อ"),
        "orderType": MessageLookupByLibrary.simpleMessage("ประเภทออเดอร์"),
        "ornamentsCatalogue":
            MessageLookupByLibrary.simpleMessage("ไอเท็มแคตตาล็อก"),
        "ornamentsTransaction":
            MessageLookupByLibrary.simpleMessage("ซื้อขายสินค้า"),
        "other": MessageLookupByLibrary.simpleMessage("อื่นๆ"),
        "otherPartyJoinSteamTime": MessageLookupByLibrary.simpleMessage(
            "วันที่ด้านอื่นเข้าร่วม Steam:"),
        "pageInitError":
            MessageLookupByLibrary.simpleMessage("หน้าเริ่มต้นข้อผิดพลาด"),
        "paintSeed": MessageLookupByLibrary.simpleMessage("แม่แบบรูปแบบ"),
        "pay": MessageLookupByLibrary.simpleMessage("ชำระเงิน"),
        "paySucSendOfferNotice": MessageLookupByLibrary.simpleMessage(
            "ส่งใบเสนอราคาไปยังผู้ขายแล้ว และหลังจากที่ผู้ขายยอมรับใบเสนอราคา สินค้าจะส่งไปยังช่องเก็บของsteamของคุณโดยตรง  ไม่ต้องยืนยันอีก"),
        "payType": MessageLookupByLibrary.simpleMessage("วิธีการชำระเงิน"),
        "payment": MessageLookupByLibrary.simpleMessage("ชำระเงิน"),
        "paymentSuccessful":
            MessageLookupByLibrary.simpleMessage("ชำระเงินสำเร็จ"),
        "phoneNumber": MessageLookupByLibrary.simpleMessage("เบอร์มือถือ"),
        "piece": MessageLookupByLibrary.simpleMessage("ชิ้น"),
        "pieceNumber": MessageLookupByLibrary.simpleMessage("ชิ้นจำนวน"),
        "placeholderErrorBtn":
            MessageLookupByLibrary.simpleMessage("ดาวน์โหลดใหม่"),
        "placeholderErrorMsg": MessageLookupByLibrary.simpleMessage(
            "ไม่มีเน็ตแล้ว กรุณาลองอีกครั้ง"),
        "placeholderInvalidDataMsg":
            MessageLookupByLibrary.simpleMessage("เนื้อหาที่ไม่ถูกต้อง"),
        "placeholderNoDataMsg":
            MessageLookupByLibrary.simpleMessage("ไม่มีเนื้อหา"),
        "placeholderNoNoticeMsg":
            MessageLookupByLibrary.simpleMessage("ไม่มีข่าว"),
        "pleaseConfirmAllPrice":
            MessageLookupByLibrary.simpleMessage("กรุณายืนยันราคาทั้งหมด"),
        "pleaseFinishSetBeforeTransaction":
            MessageLookupByLibrary.simpleMessage(
                "โปรดตั้งค่าต่อไปนี้ให้เสร็จก่อนทำการซื้อขาย"),
        "pleaseInputRealCodeVerfication": MessageLookupByLibrary.simpleMessage(
            "กรุณากรอกรับรหัส OTPที่ถูกต้อง"),
        "pleaseInputRealPhoneNumber": MessageLookupByLibrary.simpleMessage(
            "กรุณากรอกหมายเลขโทรศัพท์ที่ถูกต้อง"),
        "pleaseLogin": MessageLookupByLibrary.simpleMessage("please login"),
        "pleaseManualSettingAPIKey":
            MessageLookupByLibrary.simpleMessage("API KEY未设置，请手动设置th"),
        "pleaseRetry": MessageLookupByLibrary.simpleMessage("please retry"),
        "pleaseWaitOfferCheck":
            MessageLookupByLibrary.simpleMessage("报价状态核查中，请等待"),
        "preIncome": MessageLookupByLibrary.simpleMessage("กำไรที่คาดหวัง"),
        "privacyAgreement":
            MessageLookupByLibrary.simpleMessage("ข้อตกลงความเป็นส่วนตัว"),
        "published": MessageLookupByLibrary.simpleMessage("เปิดเผยคงคลังแล้ว"),
        "quickSellProcess":
            MessageLookupByLibrary.simpleMessage("วิธีการขายรวดเร็วที่สุด"),
        "quickSellProcessInfoFirst": MessageLookupByLibrary.simpleMessage(
            "1.ผู้ซื้อโพสต์ข้อมูลการซื้อ "),
        "quickSellProcessInfoFourth": MessageLookupByLibrary.simpleMessage(
            "4 ผู้ซื้อตอบใบเสนอราคาเสร็จ，ไอเท็มถึงช่องเก็บของของผู้ซื้อ，CS2GOจ่ายเงินให้ผู้ขาย， การซื้อขายเสร็จสมบูรณ์"),
        "quickSellProcessInfoSecond": MessageLookupByLibrary.simpleMessage(
            "2.CS2GOตรึงยอดคงเหลือของผู้ซื้อไนมูลค่าที่เท่ากันใบสั่งซื้อ"),
        "quickSellProcessInfoThird": MessageLookupByLibrary.simpleMessage(
            "3.ผู้ขายในแอปCS2GOส่งราคาข้อเสนอของแอปsteam ให้ผู้ซื้อ"),
        "quotationAssistant":
            MessageLookupByLibrary.simpleMessage("ผู้ช่วยใบเสนอราคา"),
        "quotationAssistantRemindMsg": MessageLookupByLibrary.simpleMessage(
            "โปรดตรวจสอบข้อมูล Steam ของอีกฝ่ายสำหรับการจัดส่งและการรับ! ! !"),
        "realIncome": MessageLookupByLibrary.simpleMessage("รายได้จริง"),
        "recently": MessageLookupByLibrary.simpleMessage("ล่าสุด"),
        "referencePrice": MessageLookupByLibrary.simpleMessage("ราคาอ้างอิง："),
        "registrationTimeSteam":
            MessageLookupByLibrary.simpleMessage("เวลาลงทะเบียน Steam："),
        "releaseWantSuc":
            MessageLookupByLibrary.simpleMessage("โพสต์ซื้อสำเร็จ"),
        "searchHistory":
            MessageLookupByLibrary.simpleMessage("ประวัติการค้นหา"),
        "selectDownTheShelvesGoods": MessageLookupByLibrary.simpleMessage(
            "กรุณาเลือกไอเท็มที่ต้องการเอาลง "),
        "selectGoodsToSell":
            MessageLookupByLibrary.simpleMessage("请选择需要上架的饰品th"),
        "selectNeedChangePriceGoods": MessageLookupByLibrary.simpleMessage(
            "กรุณาเลือกไอเท็มที่ต้องการเปลี่ยนแปลงราคา"),
        "selectSupplyGoods": MessageLookupByLibrary.simpleMessage(
            "กรุณาเลือกไอเท็มที่อยากจัดหา"),
        "sellError": MessageLookupByLibrary.simpleMessage("การขายไม่สำเร็จ"),
        "sellOrder": MessageLookupByLibrary.simpleMessage("ออเดอร์ขาย"),
        "sellSuc": MessageLookupByLibrary.simpleMessage("การขายสำเร็จ"),
        "seller": MessageLookupByLibrary.simpleMessage("ผู้ขาย"),
        "sellerJoinSteam":
            MessageLookupByLibrary.simpleMessage("ผู้ขายเข้าร่วม Steam："),
        "sellerMsg": MessageLookupByLibrary.simpleMessage("ข้อมูลผู้ขาย"),
        "selling": MessageLookupByLibrary.simpleMessage("กำลังขายอยู่"),
        "sellingGoods": MessageLookupByLibrary.simpleMessage("การขาย"),
        "sellingThird":
            MessageLookupByLibrary.simpleMessage("สินค้ากำลังขายอยู่"),
        "sendError": MessageLookupByLibrary.simpleMessage("ส่งสินค้าไม่สำเร็จ"),
        "sendOffer": MessageLookupByLibrary.simpleMessage("ส่งใบเสนอราคา"),
        "sendOfferSuc":
            MessageLookupByLibrary.simpleMessage("ส่งใบเสนอราคาเรียบร้อยแล้ว"),
        "sendOfferSucNotice": MessageLookupByLibrary.simpleMessage(
            "โปรดรอให้ผู้ขายตอบกลับใบเสนอราคา และไม่ต้องมีการยืนยันเพิ่มเติมอีก"),
        "sendSucAndThirtyMinutesToConfirm": MessageLookupByLibrary.simpleMessage(
            "ส่งราคาเสนอเรียบร้อยแล้ว คุณต้องไปที่แอป Steam เพื่อยืนยันภายใน 30 นาที มิฉะนั้น การอนุญาตในการจัดหาของคุณจะถูกยกเลิก"),
        "sendTradeOffer":
            MessageLookupByLibrary.simpleMessage("sending trade offer"),
        "serviceCharge": MessageLookupByLibrary.simpleMessage("ค่าธรรมเนียม"),
        "setting": MessageLookupByLibrary.simpleMessage("การตั้ง"),
        "settingAbout": MessageLookupByLibrary.simpleMessage("เกี่ยวกับ"),
        "settingAccount":
            MessageLookupByLibrary.simpleMessage("การตั้งข้อหมุน"),
        "settingLanguage": MessageLookupByLibrary.simpleMessage("การตั้งภาษา"),
        "settingPublic": MessageLookupByLibrary.simpleMessage("设置公开th"),
        "settingPush": MessageLookupByLibrary.simpleMessage("ส่งข้อความ"),
        "sevenSendSucRate": MessageLookupByLibrary.simpleMessage(
            "อัตราความสำเร็จในการจัดส่ง 7 วัน"),
        "sevenSendTime":
            MessageLookupByLibrary.simpleMessage("เวลาจัดส่งเฉลี่ย 7 วัน"),
        "shopOffLineShowMsg": MessageLookupByLibrary.simpleMessage(
            "เมื่อร้านค้าออฟไลน์ ไอเท็มสำหรับการขายและซื้อของคุณจะถูกซ่อนและไม่สามารถซื้อได้ และไอเท็มที่ชำระเงินแล้วจะไม่ได้รับผลกระทบ"),
        "skinNumber": MessageLookupByLibrary.simpleMessage("สกินนัมเบอร์"),
        "skip": MessageLookupByLibrary.simpleMessage("ผ่านไป"),
        "steamConfig": MessageLookupByLibrary.simpleMessage("ตั้งค่า Steam"),
        "steamCookieExpiredError": MessageLookupByLibrary.simpleMessage(
            "Please login your steam account."),
        "steamIncompleteInformation":
            MessageLookupByLibrary.simpleMessage("Steam ข้อมูลไม่ครบ"),
        "steamPerfectInformation":
            MessageLookupByLibrary.simpleMessage("ปรับปรุงข้อมูล Steam"),
        "steamUnTradableShowMsg": MessageLookupByLibrary.simpleMessage(
            "Steam ไม่สามารถซื้อขาย/ยังไม่ได้ผูกโทเค็น ไม่สามารถเปิดร้านได้"),
        "stickers": MessageLookupByLibrary.simpleMessage("สติกเกอร์"),
        "stickersAbrasion":
            MessageLookupByLibrary.simpleMessage("สติกเกอร์รอยขีด"),
        "storeStatus": MessageLookupByLibrary.simpleMessage("สถานะร้าน"),
        "success": MessageLookupByLibrary.simpleMessage("สำเร็จ"),
        "successDownTheShelvesResultNumberNotice": m6,
        "supplyAndSendOffer": MessageLookupByLibrary.simpleMessage(
            "จัดหาไอเท็มให้ผู้ซื้อ，ตั้งราคาที่เราอยากขาย"),
        "supplyError":
            MessageLookupByLibrary.simpleMessage("จัดหาไอเท็มไม่สำเร็จ"),
        "supplyOrder": MessageLookupByLibrary.simpleMessage("ออเดอร์อจัดหา"),
        "supplySuc": MessageLookupByLibrary.simpleMessage("จัดหาไอเท็มสำเร็จ"),
        "supplyViolation":
            MessageLookupByLibrary.simpleMessage("การจัดหาถูแบน"),
        "sureLogOut":
            MessageLookupByLibrary.simpleMessage("แน่ใจหรือว่าจะออกจากระบบ？"),
        "tabBarItemDemo": MessageLookupByLibrary.simpleMessage("组件th"),
        "tabBarItemHome": MessageLookupByLibrary.simpleMessage("หน้าแรก"),
        "tabBarItemMarket": MessageLookupByLibrary.simpleMessage("ร้านค้า"),
        "tabBarItemMine": MessageLookupByLibrary.simpleMessage("ของฉัน"),
        "tabBarItemStock": MessageLookupByLibrary.simpleMessage("สต๊อกสินค้า"),
        "terminationWant": MessageLookupByLibrary.simpleMessage("ยุติการซื้อ"),
        "testTwoParameters": m7,
        "thirtySendSucRate": MessageLookupByLibrary.simpleMessage(
            "อัตราความสำเร็จในการจัดส่ง 30 วัน"),
        "thirtySendTime":
            MessageLookupByLibrary.simpleMessage("เวลาจัดส่งเฉลี่ย 30 วัน"),
        "toSellOrderLookFailReason": MessageLookupByLibrary.simpleMessage(
            "โปรดไปที่บันทึกการขายเพื่อเช็กดูว่าสาเหตุของการขายไม่สำเร็จ"),
        "toSteamConfirm":
            MessageLookupByLibrary.simpleMessage("ไปที่แอป Steam ยืนยันโทเค็น"),
        "toTheShelves": MessageLookupByLibrary.simpleMessage("วางขายสินค้า"),
        "toTheShelvesConfirm":
            MessageLookupByLibrary.simpleMessage("ยืนยันวางขายสินค้า"),
        "toTheShelvesResultNumberNotice": m8,
        "totalSell": MessageLookupByLibrary.simpleMessage("ขายได้ทั้งหมด"),
        "tradeEnd": MessageLookupByLibrary.simpleMessage("ปิดรายการ"),
        "tradeSuc": MessageLookupByLibrary.simpleMessage("การซื้อขายสำเร็จ"),
        "tradeUrlSteam":
            MessageLookupByLibrary.simpleMessage("ลิงก์การซื้อขาย  Steam"),
        "transactionBasicProcess":
            MessageLookupByLibrary.simpleMessage("กระบวนการซื้อขาย"),
        "transactionProcessCS2GO":
            MessageLookupByLibrary.simpleMessage("วิธีการซือขายใน CS2GO"),
        "transactionProcessInfoFirst": MessageLookupByLibrary.simpleMessage(
            "1.ผู้ขายวางขายสินค้าจากช่องเก็บของแอปSteam"),
        "transactionProcessInfoFourth": MessageLookupByLibrary.simpleMessage(
            "4.ผู้ขายตอบใบเสนอราคาเสร็จ，ไอเท็มถึงช่องเก็บของของผู้ซื้อ，CS2GOจ่ายเงินให้ผู้ขาย， การซื้อขายเสร็จสมบูรณ์"),
        "transactionProcessInfoSecond": MessageLookupByLibrary.simpleMessage(
            "2.ผู้ซื้อจ่ายเงินเข้าแอปCS2GO"),
        "transactionProcessInfoThird": MessageLookupByLibrary.simpleMessage(
            "3.ผู้ซื้อในแอปCS2GOส่งราคาข้อเสนอของแอปsteamให้ผู้ขาย"),
        "transactionSuspendWait": MessageLookupByLibrary.simpleMessage(
            "ธุรกรรมอยู่ระหว่างดำเนินการ โปรดอดทนรอ"),
        "turnToConfirm":
            MessageLookupByLibrary.simpleMessage("ไปที่การยืนยันโทเค็น"),
        "turnToSteamSend":
            MessageLookupByLibrary.simpleMessage("จัดส่งสินค้าไปยัง Steam"),
        "unitPrice": MessageLookupByLibrary.simpleMessage("ราคาต่อชิ้น"),
        "unknownError":
            MessageLookupByLibrary.simpleMessage("ข้อผิดพลาดที่ไม่รู้จัก"),
        "unknownOrderType":
            MessageLookupByLibrary.simpleMessage("ไม่ทราบประเภทออเดอร์"),
        "unknownWay": MessageLookupByLibrary.simpleMessage("ไม่รู้จักทาง"),
        "unpublished": MessageLookupByLibrary.simpleMessage("ไม่ได้เปิดเผย"),
        "userAgreement": MessageLookupByLibrary.simpleMessage("ข้อตกลงผู้ใช้"),
        "waitBuyerOffer":
            MessageLookupByLibrary.simpleMessage("กำลังรอใบเสนอราคาของผู้ซื้อ"),
        "waitBuyerPay":
            MessageLookupByLibrary.simpleMessage("รอผู้ซื้อชำระเงิน"),
        "waitBuyerReceive":
            MessageLookupByLibrary.simpleMessage("รอผู้ซื้อรับสินค้า"),
        "waitOffer": MessageLookupByLibrary.simpleMessage("รอใบเสนอราคา"),
        "waitPay": MessageLookupByLibrary.simpleMessage("รอชำระเงิน"),
        "waitReceive": MessageLookupByLibrary.simpleMessage("รอรับสินค้า"),
        "waitSellerSend":
            MessageLookupByLibrary.simpleMessage("รอผู้ขายส่งสินค้า"),
        "waitSend": MessageLookupByLibrary.simpleMessage("รอส่งสินค้า"),
        "waitYouConfirmOffer":
            MessageLookupByLibrary.simpleMessage("รอให้คุณยืนยันราคา"),
        "waitYourOffer":
            MessageLookupByLibrary.simpleMessage("รอใบเสนอราคาของคุณ"),
        "waitYourReceive":
            MessageLookupByLibrary.simpleMessage("การรอรับสินค้าของคุณ"),
        "waitYourSend":
            MessageLookupByLibrary.simpleMessage("รอการจัดส่งของคุณ"),
        "walletOrderDetail": MessageLookupByLibrary.simpleMessage("รายละเอียด"),
        "walletOrderFrozenBalance":
            MessageLookupByLibrary.simpleMessage("ตรึงยอดคงเหลือ"),
        "walletOrderInputMoney":
            MessageLookupByLibrary.simpleMessage("กรอกเงินจำนวนจะเติม"),
        "walletOrderLookRechargeList":
            MessageLookupByLibrary.simpleMessage("ดูประวัติการเติมเงิน"),
        "walletOrderNoWithdrawalBalance":
            MessageLookupByLibrary.simpleMessage("ยอดเงินที่ถอนไม่ได้"),
        "walletOrderRecharge": MessageLookupByLibrary.simpleMessage("เติมเงิน"),
        "walletOrderWithdrawal":
            MessageLookupByLibrary.simpleMessage("ถอนเงิน"),
        "walletOrderWithdrawalBalance":
            MessageLookupByLibrary.simpleMessage("ยอดเงินที่ถอนได้"),
        "wantError":
            MessageLookupByLibrary.simpleMessage("ประกาศซื้อไม่สำเร็จ"),
        "wantFrozenAmount":
            MessageLookupByLibrary.simpleMessage("ชิ้นสินค้า,ระงับจำนวนเงิน"),
        "wantHadEndBalanceHadThaw": MessageLookupByLibrary.simpleMessage(
            "ยุติสั่งซื้อแล้วได้ยกเลิกการระงับยอดเงินแล้ว"),
        "wantInstructions":
            MessageLookupByLibrary.simpleMessage("คำแนะนำในประกาศซื้อ"),
        "wantLaunch": MessageLookupByLibrary.simpleMessage("ประกาศสั่งซื้อ"),
        "wantNoticeFirst": MessageLookupByLibrary.simpleMessage(
            "1.หลังจากที่ผู้จัดหาไอเท็มเริ่มเสนอราคาสินค้า ท่าน(ผู้ซื้อ) ต้องยอมรับใบเสนอราคาภายใน 12 ชั่วโมง，"),
        "wantNoticeFirstSuffix": MessageLookupByLibrary.simpleMessage(
            "มิฉะนั้น 2% ของจำนวนเงินที่ซื้อจะถูกหักไปยังผู้ขายเพื่อเป็นค่าชดเชย"),
        "wantNoticeSecond": MessageLookupByLibrary.simpleMessage(
            "2.โปรดอย่าเปลี่ยนหรือยกเลิกใบเสนอราคา  จะส่งผลให้ไม่สามารถการซื้ออย่างถาวร"),
        "wantNoticeThird": MessageLookupByLibrary.simpleMessage(
            "3.โปรดใช้ฟังก์ชันการซื้ออย่างสมเหตุสมผลและหลีกเลี่ยงการเริ่มต้นและยกเลิกการซื้อบ่อยครั้ง"),
        "wantNum": MessageLookupByLibrary.simpleMessage("จำนวนอยากได่"),
        "wantOrder": MessageLookupByLibrary.simpleMessage("ออเดอร์อยากซื้อ"),
        "wantPrice": MessageLookupByLibrary.simpleMessage("ราคาอยากได้"),
        "wantRecords": MessageLookupByLibrary.simpleMessage("บันทึก"),
        "wantStopCompensateProvide": MessageLookupByLibrary.simpleMessage(
            "คืนเงินแล้ว - ชดเชย2% ให้กับผู้จัดหาไอเท็ม"),
        "wantSuc": MessageLookupByLibrary.simpleMessage("ประกาศซื้อสำเร็จ"),
        "wantSupply": MessageLookupByLibrary.simpleMessage("สินขาที่จัดหา"),
        "wantToBuy": MessageLookupByLibrary.simpleMessage("ประกาศซื้อ"),
        "wantTotalPrice":
            MessageLookupByLibrary.simpleMessage("จำนวนเงินทั้งหมด"),
        "wantUnitPrice": MessageLookupByLibrary.simpleMessage("ราคาอยากได้"),
        "wanting": MessageLookupByLibrary.simpleMessage("กำลังประกาศซื้อ"),
        "weaponMall": MessageLookupByLibrary.simpleMessage("ตลาดไอเท็ม"),
        "wechatPay": MessageLookupByLibrary.simpleMessage("จ่ายโด้ย WeChat"),
        "wrongSteamAccountError": MessageLookupByLibrary.simpleMessage(
            "Wrong Steam account, Please login again.")
      };
}
