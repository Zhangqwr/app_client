import 'package:flutter/cupertino.dart';
import 'package:flutter_svg/svg.dart';

enum IconNames {
  icon_particulars_app,
  icon_a_asktobuy_app,
  icon_filtrate_app,
  icon_amount_app,
  icon_fold_app,
  icon_unfold_app,
  icon_merchan_app,
  icon_service_app,
  icon_qianwangkucun,
  icon_dakaidingdan,
  icon_tanhao,
  icon_shipinruku,
  icon_xiazai_app,
  icon_dakaidianpu,
  icon_maijiaqueren,
  icon_fasongbaojia,
  icon_a_true_money,
  icon_a_promptpay_1,
  icon_wodekucun,
  icon_tuichudenglu,
  icon_wodeshoucang,
  icon_gerenzhongxin,
  icon_yishoucang,
  icon_weishoucang,
  icon_taiguo,
  icon_logo_1,
  icon_lengquezhong,
  icon_bukejiaoyi,
  icon_shangjiazhong,
  icon_more_3,
  icon_kucun_xuanzhong,
  icon_yanzhengyouxiaoicon,
  icon_shanchushuruneirong,
  icon_lianjietiaozhuanjiantou,
  icon_caozuobuzhouwanchengtishi,
  icon_steam_3,
  icon_how_step_4,
  icon_how_step_3,
  icon_how_step_2,
  icon_how_step_1,
  icon_lunboyoujiantou,
  icon_lunbozuojiantou,
  icon_jiantou,
  icon_download_2,
  icon_close_1,
  icon_share_1,
  icon_telephone_icon,
  icon_a_customerservice_icon,
  icon_mail_icon,
  icon_line_icon,
  icon_a_3_d_021,
  icon_open_3_d,
  icon_stow_3_d,
  icon_rise_icon,
  icon_decline,
  icon_a_3_d_02,
  icon_a_3_d_01,
  icon_see_icon,
  icon_complete_icon,
  icon_store_pc,
  icon_a_google_pc_2_x,
  icon_a_1_pc,
  icon_a_2_pc,
  icon_a_3_pc,
  icon_recharge_pc,
  icon_buy_pc,
  icon_news_pc,
  icon_sell_pc,
  icon_a_fill_11,
  icon_jiexi,
  icon_bianzu,
  icon_tuijian,
  icon_a_2_d_pc_2,
  icon_a_3_d_pc_2,
  icon_follow_1_pc,
  icon_collection_1_pc,
  icon_follow_2_pc,
  icon_drop_down_pc,
  icon_switch_pc,
  icon_collection_2_pc,
  icon_a_fill_1,
  icon_a_fill_2,
  icon_plus_1,
  icon_reduce_1,
  icon_refresh,
  icon_shop_off,
  icon_a_turemoney,
  icon_steam_complete_1,
  icon_facebook_2,
  icon_line_1,
  icon_mail,
  icon_guanbi,
  icon_tongzhi,
  icon_steam_1,
  icon_download_1,
  icon_more_1,
  icon_facebook_1,
  icon_share_icon,
  icon_line,
  icon_copy,
  icon_shop_off_1,
  icon_shop_on,
  icon_gaiming_01,
  icon_gaiming_02,
  icon_riqi,
  icon_kuaisushengjix,
  icon_jinzhi,
  icon_chenggong,
  icon_shibai,
  icon_more_2,
  icon_steam_unfinished,
  icon_phone,
  icon_help_31,
  icon_steam_complete,
  icon_fuzhi,
  icon_facebook,
  icon_act_qingchu_full,
  icon_shezhi,
  icon_xiaoxi,
  icon_gengduo,
  icon_tianjia,
  icon_a_promptpay,
  icon_yinhangqia,
  icon_balance,
  icon_time_1,
  icon_qiehuan_3,
  icon_reduce,
  icon_brightness,
  icon_plus,
  icon_rotate,
  icon_s_3_d,
  icon_more,
  icon_apple,
  icon_logo,
  icon_select,
  icon_collection_1,
  icon_supply,
  icon_quality,
  icon_abrasion,
  icon_complete,
  icon_normal,
  icon_abnormal,
  icon_eliminate,
  icon_fail,
  icon_success,
  icon_warning,
  icon_a_mobilephone,
  icon_help_3,
  icon_shop,
  icon_steam_2,
  icon_a_setup,
  icon_prohibit,
  icon_time,
  icon_download,
  icon_details,
  icon_help_2,
  icon_help,
  icon_share,
  icon_steam,
  icon_collection,
  icon_down,
  icon_a_putaway,
  icon_open,
  icon_all,
  icon_screen,
  icon_return,
  icon_delete,
  icon_close,
  icon_assistant,
  icon_news,
  icon_search,
  icon_a_homepage,
  icon_my,
  icon_stock,
  icon_a_shopping_mall
}

extension parseString on IconNames {
  String serialize() => this.toString().split('.').last;
}

/// A class includes all icons which you provided from https://iconfont.cn
///
/// How to use it:
/// ```dart
/// IconFont(IconNames.xxx);
/// IconFont(IconNames.xxx, color: '#f00');
/// IconFont(IconNames.xxx, colors: ['#f00', 'blue']);
/// IconFont(IconNames.xxx, size: 30, color: '#000');
/// ```
///
/// The name is dynamic to against server interface.
/// Feel free to input string literal.
/// ```dart
/// IconFont('xxx');
/// ```
class IconFont extends StatelessWidget {
  IconNames? name;
  final String? color;
  final List<String>? colors;
  final double size;

  IconFont(dynamic iconName, {this.size = 28, this.color, this.colors}) {
    this.name = getIconNames(iconName);
  }

  static IconNames getIconNames(dynamic iconName) {
    switch (iconName) {
      case 'icon_particulars_app':
        iconName = IconNames.icon_particulars_app;
        break;
      case 'icon_a_asktobuy_app':
        iconName = IconNames.icon_a_asktobuy_app;
        break;
      case 'icon_filtrate_app':
        iconName = IconNames.icon_filtrate_app;
        break;
      case 'icon_amount_app':
        iconName = IconNames.icon_amount_app;
        break;
      case 'icon_fold_app':
        iconName = IconNames.icon_fold_app;
        break;
      case 'icon_unfold_app':
        iconName = IconNames.icon_unfold_app;
        break;
      case 'icon_merchan_app':
        iconName = IconNames.icon_merchan_app;
        break;
      case 'icon_service_app':
        iconName = IconNames.icon_service_app;
        break;
      case 'icon_qianwangkucun':
        iconName = IconNames.icon_qianwangkucun;
        break;
      case 'icon_dakaidingdan':
        iconName = IconNames.icon_dakaidingdan;
        break;
      case 'icon_tanhao':
        iconName = IconNames.icon_tanhao;
        break;
      case 'icon_shipinruku':
        iconName = IconNames.icon_shipinruku;
        break;
      case 'icon_xiazai_app':
        iconName = IconNames.icon_xiazai_app;
        break;
      case 'icon_dakaidianpu':
        iconName = IconNames.icon_dakaidianpu;
        break;
      case 'icon_maijiaqueren':
        iconName = IconNames.icon_maijiaqueren;
        break;
      case 'icon_fasongbaojia':
        iconName = IconNames.icon_fasongbaojia;
        break;
      case 'icon_a_true_money':
        iconName = IconNames.icon_a_true_money;
        break;
      case 'icon_a_promptpay_1':
        iconName = IconNames.icon_a_promptpay_1;
        break;
      case 'icon_wodekucun':
        iconName = IconNames.icon_wodekucun;
        break;
      case 'icon_tuichudenglu':
        iconName = IconNames.icon_tuichudenglu;
        break;
      case 'icon_wodeshoucang':
        iconName = IconNames.icon_wodeshoucang;
        break;
      case 'icon_gerenzhongxin':
        iconName = IconNames.icon_gerenzhongxin;
        break;
      case 'icon_yishoucang':
        iconName = IconNames.icon_yishoucang;
        break;
      case 'icon_weishoucang':
        iconName = IconNames.icon_weishoucang;
        break;
      case 'icon_taiguo':
        iconName = IconNames.icon_taiguo;
        break;
      case 'icon_logo_1':
        iconName = IconNames.icon_logo_1;
        break;
      case 'icon_lengquezhong':
        iconName = IconNames.icon_lengquezhong;
        break;
      case 'icon_bukejiaoyi':
        iconName = IconNames.icon_bukejiaoyi;
        break;
      case 'icon_shangjiazhong':
        iconName = IconNames.icon_shangjiazhong;
        break;
      case 'icon_more_3':
        iconName = IconNames.icon_more_3;
        break;
      case 'icon_kucun_xuanzhong':
        iconName = IconNames.icon_kucun_xuanzhong;
        break;
      case 'icon_yanzhengyouxiaoicon':
        iconName = IconNames.icon_yanzhengyouxiaoicon;
        break;
      case 'icon_shanchushuruneirong':
        iconName = IconNames.icon_shanchushuruneirong;
        break;
      case 'icon_lianjietiaozhuanjiantou':
        iconName = IconNames.icon_lianjietiaozhuanjiantou;
        break;
      case 'icon_caozuobuzhouwanchengtishi':
        iconName = IconNames.icon_caozuobuzhouwanchengtishi;
        break;
      case 'icon_steam_3':
        iconName = IconNames.icon_steam_3;
        break;
      case 'icon_how_step_4':
        iconName = IconNames.icon_how_step_4;
        break;
      case 'icon_how_step_3':
        iconName = IconNames.icon_how_step_3;
        break;
      case 'icon_how_step_2':
        iconName = IconNames.icon_how_step_2;
        break;
      case 'icon_how_step_1':
        iconName = IconNames.icon_how_step_1;
        break;
      case 'icon_lunboyoujiantou':
        iconName = IconNames.icon_lunboyoujiantou;
        break;
      case 'icon_lunbozuojiantou':
        iconName = IconNames.icon_lunbozuojiantou;
        break;
      case 'icon_jiantou':
        iconName = IconNames.icon_jiantou;
        break;
      case 'icon_download_2':
        iconName = IconNames.icon_download_2;
        break;
      case 'icon_close_1':
        iconName = IconNames.icon_close_1;
        break;
      case 'icon_share_1':
        iconName = IconNames.icon_share_1;
        break;
      case 'icon_telephone_icon':
        iconName = IconNames.icon_telephone_icon;
        break;
      case 'icon_a_customerservice_icon':
        iconName = IconNames.icon_a_customerservice_icon;
        break;
      case 'icon_mail_icon':
        iconName = IconNames.icon_mail_icon;
        break;
      case 'icon_line_icon':
        iconName = IconNames.icon_line_icon;
        break;
      case 'icon_a_3_d_021':
        iconName = IconNames.icon_a_3_d_021;
        break;
      case 'icon_open_3_d':
        iconName = IconNames.icon_open_3_d;
        break;
      case 'icon_stow_3_d':
        iconName = IconNames.icon_stow_3_d;
        break;
      case 'icon_rise_icon':
        iconName = IconNames.icon_rise_icon;
        break;
      case 'icon_decline':
        iconName = IconNames.icon_decline;
        break;
      case 'icon_a_3_d_02':
        iconName = IconNames.icon_a_3_d_02;
        break;
      case 'icon_a_3_d_01':
        iconName = IconNames.icon_a_3_d_01;
        break;
      case 'icon_see_icon':
        iconName = IconNames.icon_see_icon;
        break;
      case 'icon_complete_icon':
        iconName = IconNames.icon_complete_icon;
        break;
      case 'icon_store_pc':
        iconName = IconNames.icon_store_pc;
        break;
      case 'icon_a_google_pc_2_x':
        iconName = IconNames.icon_a_google_pc_2_x;
        break;
      case 'icon_a_1_pc':
        iconName = IconNames.icon_a_1_pc;
        break;
      case 'icon_a_2_pc':
        iconName = IconNames.icon_a_2_pc;
        break;
      case 'icon_a_3_pc':
        iconName = IconNames.icon_a_3_pc;
        break;
      case 'icon_recharge_pc':
        iconName = IconNames.icon_recharge_pc;
        break;
      case 'icon_buy_pc':
        iconName = IconNames.icon_buy_pc;
        break;
      case 'icon_news_pc':
        iconName = IconNames.icon_news_pc;
        break;
      case 'icon_sell_pc':
        iconName = IconNames.icon_sell_pc;
        break;
      case 'icon_a_fill_11':
        iconName = IconNames.icon_a_fill_11;
        break;
      case 'icon_jiexi':
        iconName = IconNames.icon_jiexi;
        break;
      case 'icon_bianzu':
        iconName = IconNames.icon_bianzu;
        break;
      case 'icon_tuijian':
        iconName = IconNames.icon_tuijian;
        break;
      case 'icon_a_2_d_pc_2':
        iconName = IconNames.icon_a_2_d_pc_2;
        break;
      case 'icon_a_3_d_pc_2':
        iconName = IconNames.icon_a_3_d_pc_2;
        break;
      case 'icon_follow_1_pc':
        iconName = IconNames.icon_follow_1_pc;
        break;
      case 'icon_collection_1_pc':
        iconName = IconNames.icon_collection_1_pc;
        break;
      case 'icon_follow_2_pc':
        iconName = IconNames.icon_follow_2_pc;
        break;
      case 'icon_drop_down_pc':
        iconName = IconNames.icon_drop_down_pc;
        break;
      case 'icon_switch_pc':
        iconName = IconNames.icon_switch_pc;
        break;
      case 'icon_collection_2_pc':
        iconName = IconNames.icon_collection_2_pc;
        break;
      case 'icon_a_fill_1':
        iconName = IconNames.icon_a_fill_1;
        break;
      case 'icon_a_fill_2':
        iconName = IconNames.icon_a_fill_2;
        break;
      case 'icon_plus_1':
        iconName = IconNames.icon_plus_1;
        break;
      case 'icon_reduce_1':
        iconName = IconNames.icon_reduce_1;
        break;
      case 'icon_refresh':
        iconName = IconNames.icon_refresh;
        break;
      case 'icon_shop_off':
        iconName = IconNames.icon_shop_off;
        break;
      case 'icon_a_turemoney':
        iconName = IconNames.icon_a_turemoney;
        break;
      case 'icon_steam_complete_1':
        iconName = IconNames.icon_steam_complete_1;
        break;
      case 'icon_facebook_2':
        iconName = IconNames.icon_facebook_2;
        break;
      case 'icon_line_1':
        iconName = IconNames.icon_line_1;
        break;
      case 'icon_mail':
        iconName = IconNames.icon_mail;
        break;
      case 'icon_guanbi':
        iconName = IconNames.icon_guanbi;
        break;
      case 'icon_tongzhi':
        iconName = IconNames.icon_tongzhi;
        break;
      case 'icon_steam_1':
        iconName = IconNames.icon_steam_1;
        break;
      case 'icon_download_1':
        iconName = IconNames.icon_download_1;
        break;
      case 'icon_more_1':
        iconName = IconNames.icon_more_1;
        break;
      case 'icon_facebook_1':
        iconName = IconNames.icon_facebook_1;
        break;
      case 'icon_share_icon':
        iconName = IconNames.icon_share_icon;
        break;
      case 'icon_line':
        iconName = IconNames.icon_line;
        break;
      case 'icon_copy':
        iconName = IconNames.icon_copy;
        break;
      case 'icon_shop_off_1':
        iconName = IconNames.icon_shop_off_1;
        break;
      case 'icon_shop_on':
        iconName = IconNames.icon_shop_on;
        break;
      case 'icon_gaiming_01':
        iconName = IconNames.icon_gaiming_01;
        break;
      case 'icon_gaiming_02':
        iconName = IconNames.icon_gaiming_02;
        break;
      case 'icon_riqi':
        iconName = IconNames.icon_riqi;
        break;
      case 'icon_kuaisushengjix':
        iconName = IconNames.icon_kuaisushengjix;
        break;
      case 'icon_jinzhi':
        iconName = IconNames.icon_jinzhi;
        break;
      case 'icon_chenggong':
        iconName = IconNames.icon_chenggong;
        break;
      case 'icon_shibai':
        iconName = IconNames.icon_shibai;
        break;
      case 'icon_more_2':
        iconName = IconNames.icon_more_2;
        break;
      case 'icon_steam_unfinished':
        iconName = IconNames.icon_steam_unfinished;
        break;
      case 'icon_phone':
        iconName = IconNames.icon_phone;
        break;
      case 'icon_help_31':
        iconName = IconNames.icon_help_31;
        break;
      case 'icon_steam_complete':
        iconName = IconNames.icon_steam_complete;
        break;
      case 'icon_fuzhi':
        iconName = IconNames.icon_fuzhi;
        break;
      case 'icon_facebook':
        iconName = IconNames.icon_facebook;
        break;
      case 'icon_act_qingchu_full':
        iconName = IconNames.icon_act_qingchu_full;
        break;
      case 'icon_shezhi':
        iconName = IconNames.icon_shezhi;
        break;
      case 'icon_xiaoxi':
        iconName = IconNames.icon_xiaoxi;
        break;
      case 'icon_gengduo':
        iconName = IconNames.icon_gengduo;
        break;
      case 'icon_tianjia':
        iconName = IconNames.icon_tianjia;
        break;
      case 'icon_a_promptpay':
        iconName = IconNames.icon_a_promptpay;
        break;
      case 'icon_yinhangqia':
        iconName = IconNames.icon_yinhangqia;
        break;
      case 'icon_balance':
        iconName = IconNames.icon_balance;
        break;
      case 'icon_time_1':
        iconName = IconNames.icon_time_1;
        break;
      case 'icon_qiehuan_3':
        iconName = IconNames.icon_qiehuan_3;
        break;
      case 'icon_reduce':
        iconName = IconNames.icon_reduce;
        break;
      case 'icon_brightness':
        iconName = IconNames.icon_brightness;
        break;
      case 'icon_plus':
        iconName = IconNames.icon_plus;
        break;
      case 'icon_rotate':
        iconName = IconNames.icon_rotate;
        break;
      case 'icon_s_3_d':
        iconName = IconNames.icon_s_3_d;
        break;
      case 'icon_more':
        iconName = IconNames.icon_more;
        break;
      case 'icon_apple':
        iconName = IconNames.icon_apple;
        break;
      case 'icon_logo':
        iconName = IconNames.icon_logo;
        break;
      case 'icon_select':
        iconName = IconNames.icon_select;
        break;
      case 'icon_collection_1':
        iconName = IconNames.icon_collection_1;
        break;
      case 'icon_supply':
        iconName = IconNames.icon_supply;
        break;
      case 'icon_quality':
        iconName = IconNames.icon_quality;
        break;
      case 'icon_abrasion':
        iconName = IconNames.icon_abrasion;
        break;
      case 'icon_complete':
        iconName = IconNames.icon_complete;
        break;
      case 'icon_normal':
        iconName = IconNames.icon_normal;
        break;
      case 'icon_abnormal':
        iconName = IconNames.icon_abnormal;
        break;
      case 'icon_eliminate':
        iconName = IconNames.icon_eliminate;
        break;
      case 'icon_fail':
        iconName = IconNames.icon_fail;
        break;
      case 'icon_success':
        iconName = IconNames.icon_success;
        break;
      case 'icon_warning':
        iconName = IconNames.icon_warning;
        break;
      case 'icon_a_mobilephone':
        iconName = IconNames.icon_a_mobilephone;
        break;
      case 'icon_help_3':
        iconName = IconNames.icon_help_3;
        break;
      case 'icon_shop':
        iconName = IconNames.icon_shop;
        break;
      case 'icon_steam_2':
        iconName = IconNames.icon_steam_2;
        break;
      case 'icon_a_setup':
        iconName = IconNames.icon_a_setup;
        break;
      case 'icon_prohibit':
        iconName = IconNames.icon_prohibit;
        break;
      case 'icon_time':
        iconName = IconNames.icon_time;
        break;
      case 'icon_download':
        iconName = IconNames.icon_download;
        break;
      case 'icon_details':
        iconName = IconNames.icon_details;
        break;
      case 'icon_help_2':
        iconName = IconNames.icon_help_2;
        break;
      case 'icon_help':
        iconName = IconNames.icon_help;
        break;
      case 'icon_share':
        iconName = IconNames.icon_share;
        break;
      case 'icon_steam':
        iconName = IconNames.icon_steam;
        break;
      case 'icon_collection':
        iconName = IconNames.icon_collection;
        break;
      case 'icon_down':
        iconName = IconNames.icon_down;
        break;
      case 'icon_a_putaway':
        iconName = IconNames.icon_a_putaway;
        break;
      case 'icon_open':
        iconName = IconNames.icon_open;
        break;
      case 'icon_all':
        iconName = IconNames.icon_all;
        break;
      case 'icon_screen':
        iconName = IconNames.icon_screen;
        break;
      case 'icon_return':
        iconName = IconNames.icon_return;
        break;
      case 'icon_delete':
        iconName = IconNames.icon_delete;
        break;
      case 'icon_close':
        iconName = IconNames.icon_close;
        break;
      case 'icon_assistant':
        iconName = IconNames.icon_assistant;
        break;
      case 'icon_news':
        iconName = IconNames.icon_news;
        break;
      case 'icon_search':
        iconName = IconNames.icon_search;
        break;
      case 'icon_a_homepage':
        iconName = IconNames.icon_a_homepage;
        break;
      case 'icon_my':
        iconName = IconNames.icon_my;
        break;
      case 'icon_stock':
        iconName = IconNames.icon_stock;
        break;
      case 'icon_a_shopping_mall':
        iconName = IconNames.icon_a_shopping_mall;
        break;
    }
    return iconName;
  }

  static String getColor(int arrayIndex, String? color, List<String>? colors,
      String defaultColor) {
    if (color != null && color.isNotEmpty) {
      return color;
    }

    if (colors != null && colors.isNotEmpty && colors.length > arrayIndex) {
      return colors.elementAt(arrayIndex);
    }

    return defaultColor;
  }

  @override
  Widget build(BuildContext context) {
    String svgXml;

    switch (this.name!) {
      case IconNames.icon_particulars_app:
        svgXml = '''
          <svg viewBox="0 0 1078 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M579.492467 25.308668a49.077255 49.077255 0 0 0 0.667369 69.560335l367.976738 367.56605-368.233419 367.104026a49.282599 49.282599 0 0 0-0.616032 69.560334l1.026721 0a48.512558 48.512558 0 0 0 69.149646 0L1051.578695 497.600241l3.234171-3.696195 0.205344-0.205344c0.872713-1.078057 1.745425-2.412794 2.566802-3.696195 0.25668-0.205344 0.25668-0.462024 0.513361-0.462025 0.821377-1.026721 1.488745-2.361458 2.156113-3.644859 0-0.25668 0.205344-0.462024 0.205344-0.667368 0.616032-1.283401 1.283401-2.566802 1.69409-3.901539 0-0.205344 0.25668-0.205344 0.25668-0.410689 0.410688-1.334737 1.026721-2.618138 1.540081-4.106883l0-0.462024a25.051988 25.051988 0 0 0 1.026721-4.363564l0-0.205344 0.667369-4.312227 0-0.25668c0.205344-1.488745 0.205344-2.97749 0.205344-4.517572 0-1.540081 0-3.080162-0.205344-4.568908l0-0.205344c-0.205344-1.540081-0.410688-3.028826-0.667369-4.312227l0-0.25668c-0.205344-1.540081-0.616032-2.823482-1.026721-4.312228l0-0.410688c-0.51336-1.334737-0.924049-2.823482-1.540081-4.106883 0-0.25668-0.25668-0.25668-0.25668-0.513361a30.031584 30.031584 0 0 0-1.69409-3.850203c0-0.205344-0.205344-0.462024-0.205344-0.667368a33.881787 33.881787 0 0 0-2.207449-3.644859c-0.205344-0.25668-0.205344-0.462024-0.410689-0.462024-0.872713-1.283401-1.745425-2.361458-2.566802-3.696195l-0.25668-0.205345c-1.078057-1.283401-2.156114-2.361458-3.234171-3.696194l-402.063869-402.679902a49.795959 49.795959 0 0 0-69.971023 0.25668z m-50.05264 473.112949l3.234171-3.696195 0.205344-0.205344c0.872713-1.129393 1.745425-2.412794 2.566802-3.696195 0.25668-0.25668 0.25668-0.462024 0.513361-0.462024 0.821377-1.026721 1.488745-2.361458 2.156113-3.644859 0-0.25668 0.205344-0.462024 0.205344-0.667368 0.616032-1.334737 1.283401-2.566802 1.745426-3.90154 0-0.205344 0.205344-0.205344 0.205344-0.410688 0.410688-1.334737 1.026721-2.618138 1.540081-4.106883l0-0.513361a24.641299 24.641299 0 0 0 1.026721-4.312227l0-0.205344 0.667369-4.312227 0-0.256681c0.205344-1.540081 0.205344-3.028826 0.205344-4.517571 0-1.540081 0-3.080162-0.205344-4.568908l0-0.205344c-0.205344-1.540081-0.410688-3.080162-0.667369-4.312227l0-0.256681c-0.205344-1.540081-0.616032-2.823482-1.026721-4.312227l0-0.462024c-0.51336-1.283401-0.924049-2.772146-1.540081-4.106884 0-0.205344-0.205344-0.205344-0.205344-0.410688-0.462024-1.334737-1.129393-2.566802-1.745426-3.901539 0-0.205344-0.205344-0.462024-0.205344-0.667369a33.727779 33.727779 0 0 0-2.207449-3.696194c-0.205344-0.205344-0.205344-0.410688-0.410689-0.410689-0.872713-1.283401-1.745425-2.412794-2.566802-3.696195l-0.25668-0.205344c-1.078057-1.283401-2.156114-2.361458-3.234171-3.696195l-402.012533-402.679902a49.795959 49.795959 0 0 0-70.227703 0 49.077255 49.077255 0 0 0 0.616032 69.560335L425.843698 463.307766 57.610279 830.411791A49.282599 49.282599 0 0 0 56.994247 899.972126l1.026721 0a48.512558 48.512558 0 0 0 69.149646 0L529.491164 498.421617z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_a_asktobuy_app:
        svgXml = '''
          <svg viewBox="0 0 1177 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M168.992256 43.8272c129.4336-75.4688 297.2672-47.2064 406.0672 62.8736l2.048 2.048 2.1504-2.048c108.8-110.08 276.6336-138.3424 406.016-62.8736 169.5232 98.9696 214.9888 312.4736 120.576 468.224L993.977856 512c108.8512-110.08 91.1872-293.5808-37.888-381.6448l-9.6256-6.2464-5.9392-3.584c-93.184-54.4256-216.9856-33.536-298.1888 48.5888l-33.6384 33.9968a44.3904 44.3904 0 0 1-63.1296 0l-33.6384-33.9968c-81.2032-82.1248-204.9536-103.0144-298.1376-48.64C70.688256 204.032 47.238656 397.6192 160.185856 511.8976l402.9952 407.552 0.0512 2.4576-40.704 81.7152a89.4464 89.4464 0 0 1-8.4992-7.5776l-416.9728-421.6832C-56.287744 419.1232-24.543744 156.7744 169.043456 43.8784z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
            <path
              d="M1039.392256 783.36h-133.12v-133.12a35.84 35.84 0 0 0-71.68 0v133.12h-133.12a35.84 35.84 0 1 0 0 71.68h133.12v133.12a35.84 35.84 0 0 0 71.68 0v-133.12h133.12a35.84 35.84 0 1 0 0-71.68"
              fill="''' +
            getColor(1, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_filtrate_app:
        svgXml = '''
          <svg viewBox="0 0 1152 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M0 0h1152v128H0zM0 448h1152v128H0zM0 896h1152v128H0z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_amount_app:
        svgXml = '''
          <svg viewBox="0 0 1075 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M511.5904 0a204.8 204.8 0 0 1 204.8 204.8l-0.0512 32.7168h184.9856a40.96 40.96 0 0 1 39.68 30.9248l1.024 5.5296 18.7904 169.3184a40.96 40.96 0 0 1-80.5376 14.08l-0.8704-5.0688-14.848-132.864-148.224-0.0512V358.4h-0.0512v73.7792a40.96 40.96 0 0 1-81.5616 5.12l-0.3072-5.12-0.0512-112.7936H388.6592v6.9632l0.2048 3.4304v102.4a40.96 40.96 0 0 1-81.5616 5.12l-0.3584-5.12V358.4h-0.1536l-0.0512-39.0144-151.808 0.0512-68.3008 621.7728h338.2784a40.96 40.96 0 0 1 40.6528 35.84l0.3072 5.12a40.96 40.96 0 0 1-35.84 40.6528l-5.12 0.3584H40.96a40.96 40.96 0 0 1-40.96-40.2944l0.256-5.12L77.5168 273.9712a40.96 40.96 0 0 1 35.1232-36.096l5.632-0.4096H306.688V204.8a204.8 204.8 0 0 1 204.8-204.8z m434.7904 941.2608a40.96 40.96 0 0 1 5.12 81.5616l-5.12 0.3584h-312.7808a40.96 40.96 0 0 1-5.12-81.6128l5.12-0.3072h312.7808z m69.2736-157.5424a40.96 40.96 0 0 1 5.12 81.6128l-5.12 0.3072h-381.6448a40.96 40.96 0 0 1-5.12-81.6128l5.12-0.3072h381.6448zM858.112 626.176a40.96 40.96 0 0 1 5.12 81.6128l-5.12 0.3072h-224.512a40.96 40.96 0 0 1-5.12-81.5616l5.12-0.3584h224.512zM511.488 81.92a122.88 122.88 0 0 0-122.5728 114.4832L388.7104 204.8l-0.0512 32.7168h245.76V204.8a122.88 122.88 0 0 0-122.88-122.88z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_fold_app:
        svgXml = '''
          <svg viewBox="0 0 1055 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M868.848485 527.515152a186.181818 186.181818 0 0 1 186.181818 186.181818v124.121212a186.181818 186.181818 0 0 1-186.181818 186.181818h-124.121212a186.181818 186.181818 0 0 1-186.181818-186.181818v-124.121212a186.181818 186.181818 0 0 1 186.181818-186.181818h124.121212zM744.727273 0a248.242424 248.242424 0 0 1 248.242424 248.242424v155.151515a31.030303 31.030303 0 0 1-62.060606 0V248.242424a186.181818 186.181818 0 0 0-179.2-186.057697L744.727273 62.060606H248.242424a186.181818 186.181818 0 0 0-186.057697 179.2L62.060606 248.242424v496.484849a186.181818 186.181818 0 0 0 179.2 186.057697L248.242424 930.909091h186.181818a31.030303 31.030303 0 0 1 0 62.060606H248.242424a248.242424 248.242424 0 0 1-248.242424-248.242424V248.242424a248.242424 248.242424 0 0 1 248.242424-248.242424h496.484849z m124.121212 589.575758h-124.121212a124.121212 124.121212 0 0 0-123.966061 117.915151L620.606061 713.69697v124.121212a124.121212 124.121212 0 0 0 117.915151 123.96606L744.727273 961.939394h124.121212a124.121212 124.121212 0 0 0 123.96606-117.915152L992.969697 837.818182v-124.121212a124.121212 124.121212 0 0 0-117.915152-123.966061L868.848485 589.575758zM205.917091 165.174303L372.363636 331.620848V217.212121a31.030303 31.030303 0 0 1 62.060606 0v186.181818a31.030303 31.030303 0 0 1-27.399757 30.813091L403.393939 434.424242H217.212121a31.030303 31.030303 0 0 1 0-62.060606h108.140606L162.040242 209.051152a31.030303 31.030303 0 1 1 43.876849-43.876849z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_unfold_app:
        svgXml = '''
          <svg viewBox="0 0 1055 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M868.848485 527.515152a186.181818 186.181818 0 0 1 186.181818 186.181818v124.121212a186.181818 186.181818 0 0 1-186.181818 186.181818h-124.121212a186.181818 186.181818 0 0 1-186.181818-186.181818v-124.121212a186.181818 186.181818 0 0 1 186.181818-186.181818h124.121212zM744.727273 0a248.242424 248.242424 0 0 1 248.242424 248.242424v155.151515a31.030303 31.030303 0 0 1-62.060606 0V248.242424a186.181818 186.181818 0 0 0-179.2-186.057697L744.727273 62.060606H248.242424a186.181818 186.181818 0 0 0-186.057697 179.2L62.060606 248.242424v496.484849a186.181818 186.181818 0 0 0 179.2 186.057697L248.242424 930.909091h186.181818a31.030303 31.030303 0 0 1 0 62.060606H248.242424a248.242424 248.242424 0 0 1-248.242424-248.242424V248.242424a248.242424 248.242424 0 0 1 248.242424-248.242424h496.484849z m124.121212 589.575758h-124.121212a124.121212 124.121212 0 0 0-123.966061 117.915151L620.606061 713.69697v124.121212a124.121212 124.121212 0 0 0 117.915151 123.96606L744.727273 961.939394h124.121212a124.121212 124.121212 0 0 0 123.96606-117.915152L992.969697 837.818182v-124.121212a124.121212 124.121212 0 0 0-117.915152-123.966061L868.848485 589.575758zM401.190788 187.112727a31.030303 31.030303 0 1 1 0 62.060606H293.050182l163.312485 163.312485a31.030303 31.030303 0 0 1-43.876849 43.876849L246.039273 289.916121v114.408727a31.030303 31.030303 0 0 1-62.060606 0v-186.181818a31.030303 31.030303 0 0 1 27.399757-30.844121l3.630546-0.186182h186.181818z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_merchan_app:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M866.629818 69.818182A110.824727 110.824727 0 0 1 977.454545 180.642909v487.610182a110.824727 110.824727 0 0 1-110.824727 110.824727H157.370182A110.824727 110.824727 0 0 1 46.545455 668.253091V180.642909A110.824727 110.824727 0 0 1 157.370182 69.818182h709.259636z m0 79.802182H157.370182c-16.128 0-29.393455 12.288-30.882909 28.020363l-0.139637 3.002182v487.610182c0 16.128 12.288 29.393455 28.020364 30.906182l3.002182 0.139636h709.259636c16.128 0 29.393455-12.334545 30.882909-28.043636l0.139637-3.002182V180.642909c0-16.128-12.288-29.393455-28.020364-30.882909l-3.002182-0.139636z"
              fill="''' +
            getColor(0, color, colors, '#121735') +
            '''"
            />
            <path
              d="M179.525818 867.746909m39.889455 0l585.146182 0q39.889455 0 39.889454 39.889455l0 0.023272q0 39.889455-39.889454 39.889455l-585.146182 0q-39.889455 0-39.889455-39.889455l0-0.023272q0-39.889455 39.889455-39.889455Z"
              fill="''' +
            getColor(1, color, colors, '#121735') +
            '''"
            />
            <path
              d="M676.305455 301.265455a33.256727 33.256727 0 0 1 55.272727 36.840727l-1.768727 2.653091-122.647273 166.050909a33.256727 33.256727 0 0 1-39.517091 10.961454l-2.955636-1.396363-116.014546-62.208-111.290182 125.346909a33.256727 33.256727 0 0 1-44.288 4.910545l-2.653091-2.141091a33.256727 33.256727 0 0 1-4.910545-44.264727l2.117818-2.653091 128.744727-144.942545a33.256727 33.256727 0 0 1 37.608728-8.634182l2.955636 1.396364 113.780364 60.974545 105.565091-142.894545z"
              fill="''' +
            getColor(2, color, colors, '#85889C') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_service_app:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M937.262545 623.080727c0 206.685091-166.050909 374.597818-372.037818 377.6a13.125818 13.125818 0 0 1-1.163636 0.046546h-48.896v-0.023273l-4.421818 0.023273a39.982545 39.982545 0 0 1 0-79.965091h48.872727c117.248 0 218.693818-67.816727 267.217455-166.353455a132.887273 132.887273 0 0 1-22.877091 1.954909h-44.427637a133.282909 133.282909 0 0 1-133.282909-133.282909V512a133.282909 133.282909 0 0 1 133.282909-133.282909h91.275637C819.781818 221.649455 681.309091 103.214545 515.165091 103.214545c-166.120727 0-304.593455 118.434909-335.592727 275.479273h91.229091A133.282909 133.282909 0 0 1 404.107636 512v111.080727a133.282909 133.282909 0 0 1-133.306181 133.282909H226.373818A133.282909 133.282909 0 0 1 93.090909 623.080727v-199.936c0-3.630545 0.442182-7.144727 1.256727-10.519272C111.010909 194.792727 293.073455 23.272727 515.165091 23.272727 737.28 23.272727 919.296 194.816 936.029091 412.625455c0.814545 3.374545 1.256727 6.888727 1.256727 10.519272v199.912728z m-666.46109-164.398545h-97.745455v164.398545c0 28.206545 21.922909 51.316364 49.664 53.178182l3.653818 0.139636h44.450909a53.317818 53.317818 0 0 0 53.178182-49.664l0.116364-3.653818V512a53.317818 53.317818 0 0 0-49.664-53.201455l-3.653818-0.116363z m586.472727 0h-97.745455a53.317818 53.317818 0 0 0-53.178182 49.664l-0.139636 3.653818v111.080727c0 28.206545 21.922909 51.316364 49.687273 53.178182l3.630545 0.139636h44.450909a53.317818 53.317818 0 0 0 53.178182-49.664l0.116364-3.653818v-164.398545z"
              fill="''' +
            getColor(0, color, colors, '#121735') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_qianwangkucun:
        svgXml = '''
          <svg viewBox="0 0 1077 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M860.213895 2.263579c16.707368 0 32.282947 8.461474 41.391158 22.474105l167.82821 256.754527c6.682947 10.293895 9.323789 22.689684 7.437474 34.816a48.289684 48.289684 0 0 1 0.646737 7.760842v547.247158c0 70.063158-56.858947 126.814316-126.868211 126.814315H128.215579a126.814316 126.814316 0 0 1-126.922105-126.814315V308.601263a49.583158 49.583158 0 0 1 10.886737-30.989474L208.249263 21.611789a49.529263 49.529263 0 0 1 39.289263-19.34821H860.16z m118.298947 355.705263H100.298105v513.347369c0 15.36 12.395789 27.809684 27.863579 27.809684h822.433684a27.809684 27.809684 0 0 0 27.917474-27.809684V357.968842zM690.553263 483.435789a57.667368 57.667368 0 1 1 0 115.496422H385.886316a57.721263 57.721263 0 1 1 0-115.496422h304.613052z m-202.105263-382.113684H272.168421L151.120842 259.072h337.381053V101.322105z m345.034105 0h-245.813894v157.80379h348.914526L833.482105 101.322105z"
              fill="''' +
            getColor(0, color, colors, '#FF6800') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_dakaidingdan:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M239.7184 31.744c23.7056 0 37.8368 15.7696 37.8368 42.1376 0 29.184-15.2064 48.7424-37.8368 48.7424H162.6624c-28.6208 0-47.104 18.688-47.104 47.616v713.8304c0 27.2384 33.1776 47.5648 62.7712 47.5648h660.992c28.5696 0 47.104-18.688 47.104-47.616V170.24c0-28.8768-18.5344-47.5648-47.104-47.5648h-61.44c-25.6512 0-50.8416-24.1152-50.8416-48.7424 0-26.0096 26.368-42.1376 50.8416-42.1376h61.44c41.984 0 77.1584 14.0288 101.6832 40.5504 23.1424 24.9856 35.328 59.3408 35.328 99.2256v705.9456c0 93.5424-50.9952 145.0496-143.5648 145.0496H169.216C81.92 1022.5152 25.6 965.632 25.6 877.4656V171.52C25.6 83.968 76.8 31.744 162.6624 31.744z m491.1616 605.6448c24.9344 0 45.056 19.4048 46.8992 45.056v1.024c0 25.0368-20.8384 46.1312-45.568 46.1312H271.0528a46.4896 46.4896 0 0 1-45.6704-46.08c0-25.0368 20.9408-46.1312 45.6704-46.1312z m0-186.0608c24.9344 0 45.056 19.4048 46.8992 45.056v1.024c0 25.0368-20.8384 46.1312-45.568 46.1312H271.0528a46.4896 46.4896 0 0 1-45.6704-46.08c0-24.9856 20.9408-46.08 45.6704-46.08z m1.28-171.52c24.7808 0 45.6704 21.0944 45.6704 46.08 0 25.0368-20.8896 46.1312-45.6704 46.1312H271.104a46.4896 46.4896 0 0 1-45.6704-46.08c0-25.0368 20.9408-46.1312 45.6704-46.1312zM608.1024 1.3824c33.792 0 61.2864 30.72 61.2864 68.5568 0 37.12-27.4432 68.5056-60.0064 68.5056H395.1616c-33.792 0-61.2864-30.72-61.2864-68.5056 0-37.7856 27.4944-68.5568 61.2864-68.5568z"
              fill="''' +
            getColor(0, color, colors, '#FF6800') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_tanhao:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M512 0c282.774588 0 512 229.225412 512 512s-229.225412 512-512 512S0 794.774588 0 512 229.225412 0 512 0z m0 652.8a51.2 51.2 0 1 0 0 102.4 51.2 51.2 0 0 0 0-102.4z m0-435.2a51.2 51.2 0 0 0-51.2 51.2v281.6a51.2 51.2 0 0 0 102.4 0v-281.6a51.2 51.2 0 0 0-51.2-51.2z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_shipinruku:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M521.216 757.4016l-158.8224-158.7712a57.4464 57.4464 0 0 0-53.6064-17.408c-16.3328 4.3008-23.9104 17.408-28.2624 32.1024-4.352 14.7968 4.352 41.216 19.7632 54.4768L385.536 748.032H54.016c-19.2512 0-37.1712 6.7072-46.7456 23.3984-9.6768 16.6912-9.6768 37.3248 0 54.0672 9.5744 16.64 27.4944 22.016 46.7456 22.016H385.536l-85.248 82.688c-13.6704 13.6192-24.8832 37.9904-19.7632 54.4768 5.1712 16.5376 15.3088 23.9616 29.6448 27.904 14.336 3.8912 38.5536-0.1536 52.224-13.824l162.048-161.9968c12.032-12.0832 17.664-29.1328 15.1552-45.9776a53.8112 53.8112 0 0 0-18.432-33.3824z"
              fill="''' +
            getColor(0, color, colors, '#FF6800') +
            '''"
            />
            <path
              d="M753.9712 1014.016c-19.3024 0-37.12-10.2912-46.7456-27.0336-9.728-16.64-9.728-28.5696 0-45.312 9.6256-16.64 27.4432-26.9312 46.7456-26.9312h171.008l-3.4816-564.3264-402.944-239.1552-420.3008 239.2576v132.1984c0 29.8496-19.456 51.5584-49.2544 51.5584C19.0464 534.1696 0 512.512 0 482.7136V320.6656c0-18.5856 9.5232-35.9424 25.344-45.8752L489.8304 9.0624a53.9648 53.9648 0 0 1 57.2928 0l448 265.728c15.872 9.9328 25.4976 27.2384 25.4464 45.9776L1024 960c0 29.7984-24.2176 53.9648-54.0672 53.9648h-216.064 0.1024z"
              fill="''' +
            getColor(1, color, colors, '#FF6800') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_xiazai_app:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M768 0A128 128 0 0 1 896 128v768a128 128 0 0 1-128 128h-512A128 128 0 0 1 128 896v-768A128 128 0 0 1 256 0z m42.6496 768H213.3504v128c0 23.552 19.0976 42.6496 42.6496 42.6496h512c23.552 0 42.6496-19.0976 42.6496-42.6496V768z m-298.6496 42.6496a42.6496 42.6496 0 1 1 0 85.3504 42.6496 42.6496 0 0 1 0-85.3504z m256-725.2992h-512a42.6496 42.6496 0 0 0-42.6496 42.6496v554.6496h597.2992V128a42.6496 42.6496 0 0 0-42.6496-42.6496z m-128 128a42.6496 42.6496 0 1 1 0 85.2992H384a42.6496 42.6496 0 1 1 0-85.2992h256z"
              fill="''' +
            getColor(0, color, colors, '#FF6800') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_dakaidianpu:
        svgXml = '''
          <svg viewBox="0 0 1078 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M1065.070484 320.242526c-6.629053-21.719579-55.727158-140.826947-66.128842-164.432842-0.970105-0.970105-0.970105-1.886316-1.886316-3.772631l-6.629052-12.288c-31.205053-63.326316-72.757895-149.288421-176.720842-137.970527H245.762695C137.110905-10.509474 90.761432 90.543158 63.382905 151.066947l-0.970105 2.856421a45.541053 45.541053 0 0 0-2.802526 6.629053C54.867537 175.642947 14.230905 305.044211 7.601853 326.871579a205.716211 205.716211 0 0 0 36.864 182.379789c0 2.802526-0.916211 5.658947-0.916211 8.515369v303.319579a191.973053 191.973053 0 0 0 191.865263 191.865263H842.054063a191.973053 191.973053 0 0 0 191.865263-191.865263V529.084632l0.916211-0.970106c41.606737-57.667368 53.894737-136.084211 30.234947-207.872z m-947.846737 36.864c3.772632-14.174316 31.205053-102.076632 49.152-158.773894 31.205053-68.015158 45.379368-86.016 68.069053-83.159579 2.802526 0 4.688842 0.916211 7.545263 0.91621h577.374316c2.856421 0 4.742737 0 7.545263-0.91621 19.887158-2.856421 30.288842 6.629053 63.326316 74.64421l5.712842 11.317895c27.378526 67.098947 57.667368 142.713263 61.44 154.085053 12.234105 37.780211 6.575158 77.500632-15.144421 106.765473-20.803368 28.348632-52.924632 43.493053-90.758737 43.493053-21.719579 0-52.870737-22.689684-77.446737-40.636632-6.629053-4.742737-12.288-9.485474-18.863158-13.258105-20.857263-15.090526-49.205895-13.204211-69.039158 2.856421-29.318737 24.576-77.500632 51.954526-122.88 51.038316-47.211789-0.970105-95.393684-26.462316-124.712421-51.038316a58.098526 58.098526 0 0 0-35.893894-13.258105c-11.317895 0-22.689684 3.772632-32.121263 10.401684-5.712842 3.772632-12.288 8.515368-18.917053 13.258105-24.576 17.946947-55.781053 40.636632-77.500632 40.636632-54.810947 0-108.651789-25.546105-138.886737-64.296421-19.887158-26.408421-26.462316-54.810947-18.000842-84.07579z m724.884211 541.480421H235.307116a78.255158 78.255158 0 0 1-78.416842-78.416842v-224.956631c35.893895 15.144421 76.530526 23.659789 116.250947 23.659789 50.984421 0 93.507368-25.546105 128.485053-51.038316 36.864 23.605895 93.561263 50.122105 159.744 51.038316h2.802526c65.212632 0 121.909895-27.432421 157.803789-51.038316 35.031579 24.576 77.500632 51.038316 128.538948 51.038316 23.605895 0 47.265684-3.772632 68.985263-10.401684v212.614737c0 42.576842-34.977684 77.500632-77.500632 77.500631z"
              fill="''' +
            getColor(0, color, colors, '#FF6800') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_maijiaqueren:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M925.184 661.504a33.792 33.792 0 0 1 0 47.7696l-203.9296 204.1344a33.5872 33.5872 0 0 1-24.7296 10.8032H696.32a33.6896 33.6896 0 0 1-23.9104-9.8816l-0.8704-1.024-98.4576-98.4576a33.792 33.792 0 1 1 47.7696-47.7696l75.52 75.4688 181.0944-180.992a33.792 33.792 0 0 1 47.7696 0z m-455.0656-9.8816a46.592 46.592 0 0 1 0 93.0816H283.904a46.592 46.592 0 0 1 0-93.0816h186.2144z m232.704-232.704a46.592 46.592 0 0 1 0 93.0816H283.904a46.592 46.592 0 0 1 0-93.0816h418.9184z m0-325.8368h93.0816a139.6224 139.6224 0 0 1 139.4176 131.1232l0.256 8.4992V512a46.592 46.592 0 0 1-93.0816 0V232.704a46.592 46.592 0 0 0-41.1648-46.2336l-5.4272-0.3072h-93.0816v-9.2672a102.4 102.4 0 0 1-102.4 102.4H386.304a102.4 102.4 0 0 1-102.4-102.4v9.2672H190.8224a46.592 46.592 0 0 0-46.2336 41.1136l-0.3072 5.4272v651.6736c0 23.8592 17.9712 43.52 41.1136 46.2336l5.4272 0.3072h325.8368a46.592 46.592 0 0 1 0 93.0816H190.8224a139.6224 139.6224 0 0 1-139.3664-131.1232L51.2 884.3776V232.704a139.6224 139.6224 0 0 1 131.1232-139.3664l8.4992-0.256h93.0816V102.4a102.4 102.4 0 0 1 102.4-102.4h214.1184a102.4 102.4 0 0 1 102.4 102.4v-9.3184z m-118.6816 0H402.6368a25.6 25.6 0 0 0-25.1904 20.992l-0.4096 4.608v41.8816a25.6 25.6 0 0 0 20.992 25.1904l4.608 0.4096h181.504a25.6 25.6 0 0 0 25.1904-20.992l0.4096-4.608v-41.8816a25.6 25.6 0 0 0-25.6-25.6z"
              fill="''' +
            getColor(0, color, colors, '#FF6800') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_fasongbaojia:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M1022.8736 804.8128a219.1872 219.1872 0 0 1-212.1216 219.0848l-7.0656 0.1024H219.136a219.136 219.136 0 0 1-219.0848-212.0704L0 804.8128V335.36l0.256-2.6624a46.3872 46.3872 0 0 1 1.536-7.8336l1.024-3.072 87.8592-219.648A160.768 160.768 0 0 1 232.9088 1.3312l7.0144-0.1536h543.0784a160.768 160.768 0 0 1 146.4832 94.5664l2.7648 6.5024 87.3472 218.368 1.0752 2.9696 1.1264 3.9936 0.4608 2.3552a39.936 39.936 0 0 1 0.6144 5.4784v469.4528z m-87.7056-423.7312H87.6544v423.7312a131.5328 131.5328 0 0 0 119.04 130.9184l6.2976 0.4608 6.144 0.1536h584.4992a131.4816 131.4816 0 0 0 131.3792-125.3376l0.1536-6.1952V381.0816zM612.352 506.88l3.072 2.816 103.424 103.3216c15.9232 15.9744 17.152 41.472 2.816 58.88l-2.8672 3.1232-103.3216 103.3216a43.8272 43.8272 0 0 1-64.8192-58.88l2.816-3.072 28.4672-28.5184H306.8416a43.8272 43.8272 0 0 1-4.1984-87.5008l4.1984-0.1536h275.0976l-28.4672-28.5184a43.8272 43.8272 0 0 1-2.816-58.88l2.816-3.072a43.8272 43.8272 0 0 1 58.88-2.8672z m170.6496-418.0992H239.9232c-28.0064 0-53.5552 15.9232-65.792 41.1136l-2.048 4.8128L108.544 293.376h805.6832l-63.4368-158.6176a73.0624 73.0624 0 0 0-57.4464-45.2096l-5.12-0.5632-5.2736-0.1536z"
              fill="''' +
            getColor(0, color, colors, '#FF6800') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_a_true_money:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M0 0m204.8 0l614.4 0q204.8 0 204.8 204.8l0 614.4q0 204.8-204.8 204.8l-614.4 0q-204.8 0-204.8-204.8l0-614.4q0-204.8 204.8-204.8Z"
              fill="''' +
            getColor(0, color, colors, '#1B3663') +
            '''"
            />
            <path
              d="M305.3056 209.408h334.0288a142.336 142.336 0 0 1 142.336 142.4384v275.8656l195.4304 186.88H305.3056a142.336 142.336 0 0 1-142.3872-142.4384V351.8464a142.336 142.336 0 0 1 142.336-142.3872z"
              fill="''' +
            getColor(1, color, colors, '#FFFFFF') +
            '''"
            />
            <path
              d="M340.8896 547.584v57.856c0 19.3024 15.36 34.9696 34.4576 35.584h54.528v102.3488h-129.024a71.168 71.168 0 0 1-71.168-71.168v-124.6208h111.2064z m253.7984 0l-0.1024 0.1024 186.4704 195.6864H501.0432V641.024h57.856c19.2512 0 34.9696-15.36 35.584-34.4576v-58.9824h0.2048z m35.3792-266.9568c39.3216 0 71.168 31.8976 71.168 71.168v124.5184l-0.1024 0.1024H594.432v-57.856a35.584 35.584 0 0 0-35.584-35.584h-57.856V280.576h129.024zM429.8752 382.976H376.4736c-19.3024 0-34.9696 15.36-35.584 34.4576v58.9824H229.632V351.8464c0-39.3216 31.8976-71.168 71.168-71.168h129.024V382.976z"
              fill="''' +
            getColor(2, color, colors, '#1B3663') +
            '''"
            />
            <path
              d="M594.688 547.584l-0.1536 0.1024 186.5216 195.6352H500.992V641.0752h57.856c19.3024 0 35.0208-15.36 35.584-34.5088V547.584h0.256z"
              fill="''' +
            getColor(3, color, colors, '#54A699') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_a_promptpay_1:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M0.034304 0m204.8 0l614.4 0q204.8 0 204.8 204.8l0 614.4q0 204.8-204.8 204.8l-614.4 0q-204.8 0-204.8-204.8l0-614.4q0-204.8 204.8-204.8Z"
              fill="''' +
            getColor(0, color, colors, '#F0F0F0') +
            '''"
            />
            <path
              d="M132.386304 281.6h197.3248c12.2368 0 22.9888 8.0896 26.3168 19.8144l111.9232 392.9088H256.546304a29.6448 29.6448 0 0 1-28.3648-21.0944L117.077504 302.08a15.9744 15.9744 0 0 1 15.36-20.48"
              fill="''' +
            getColor(1, color, colors, '#9D0B0F') +
            '''"
            />
            <path
              d="M132.386304 281.6h197.3248c12.2368 0 22.9888 8.0384 26.3168 19.8144l26.368 92.5184L283.733504 673.28a29.6448 29.6448 0 0 1-56.32-1.4336L117.026304 302.08a15.9744 15.9744 0 0 1 15.3088-20.48"
              fill="''' +
            getColor(2, color, colors, '#EC1D24') +
            '''"
            />
            <path
              d="M392.431104 393.2672h198.1952c12.4416 0 23.3472 8.3968 26.4704 20.48l7.936 30.1056-97.28 280.9344a29.6448 29.6448 0 0 1-56.32-1.0752L377.173504 413.9008a15.9744 15.9744 0 0 1 15.2576-20.6336"
              fill="''' +
            getColor(3, color, colors, '#FFCD02') +
            '''"
            />
            <path
              d="M891.426304 327.168h-207.872a27.3408 27.3408 0 0 0-25.8048 18.2784C573.986304 584.5504 529.800704 709.888 525.090304 721.3568a36.4032 36.4032 0 0 1-24.2688 22.7328H746.274304a29.6448 29.6448 0 0 0 27.9552-19.8144L906.479104 348.3648A15.9744 15.9744 0 0 0 891.426304 327.168"
              fill="''' +
            getColor(4, color, colors, '#F58320') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_wodekucun:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M938.642286 341.357714c18.870857 0 34.157714 15.286857 34.157714 34.084572v580.315428a68.242286 68.242286 0 0 1-68.242286 68.242286H119.442286a68.242286 68.242286 0 0 1-68.242286-68.242286V375.442286c0-18.797714 15.286857-34.084571 34.157714-34.084572h853.284572zM682.642286 460.8H341.357714a51.2 51.2 0 0 0-2.998857 102.326857l2.925714 0.073143h341.357715a51.2 51.2 0 0 0 0-102.4zM955.757714 0c37.668571 0 68.242286 30.573714 68.242286 68.242286v153.6a68.242286 68.242286 0 0 1-68.242286 68.315428H68.242286A68.242286 68.242286 0 0 1 0 221.842286v-153.6C0 30.573714 30.573714 0 68.242286 0h887.515428z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_tuichudenglu:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M669.632 62.72l80.896 0.064c103.296 0 186.944 80.448 186.944 179.712v149.76l-99.712-64V242.56c0-43.584-34.56-79.424-78.784-83.456l-8.448-0.384-62.336-0.064v706.752h62.336c45.376 0 82.624-33.216 86.848-75.712l0.448-8.064-0.064-85.888 99.712-63.936v149.76c0 99.264-83.648 179.712-186.88 179.712l-80.96 0.064a127.936 127.936 0 0 1-155.264 52.992L146.112 872.96A128 128 0 0 1 64 753.472V270.592A128 128 0 0 1 146.112 151.04L514.368 9.728a128 128 0 0 1 155.264 53.056z m105.28 321.152a25.6 25.6 0 0 1 13.952 4.16l157.696 102.528a25.6 25.6 0 0 1 0 42.88l-157.696 102.592a25.6 25.6 0 0 1-39.552-21.44V409.472c0-14.144 11.456-25.6 25.6-25.6z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_wodeshoucang:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M258.505438 1023.99936c-20.799987 0-41.599974-6.591996-59.263963-20.351987a107.327933 107.327933 0 0 1-40.383974-103.039936l38.463976-235.007853c0.64-2.623998-0.64-5.887996-2.559999-7.231995L30.921581 492.287692A108.287932 108.287932 0 0 1 5.001597 383.99976a102.271936 102.271936 0 0 1 81.919949-72.191955l226.431858-34.175979c2.559998-0.64 5.055997-1.919999 6.335996-4.543997L421.129337 59.071963A101.119937 101.119937 0 0 1 512.00928 0c39.103976 0 73.791954 22.335986 90.815943 59.071963l101.503937 214.015866c1.279999 2.559998 3.839998 3.903998 6.335996 4.543997l226.367858 34.175979A102.271936 102.271936 0 0 1 1019.016963 383.99976c12.031992 38.719976 1.919999 80.06395-25.855984 108.287932l-163.967897 166.079897a10.111994 10.111994 0 0 0-2.559999 7.231995l38.527976 235.007853c6.335996 39.999975-8.831994 79.35995-40.319975 103.039936-31.55198 23.679985-72.575955 26.879983-106.623933 7.871995L515.849278 900.607437a7.743995 7.743995 0 0 0-7.551996 0l-202.431873 110.911931a94.719941 94.719941 0 0 1-47.359971 12.479992z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_gerenzhongxin:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M502.27936 512.192A255.872 255.872 0 1 1 496.00736 0.448a255.872 255.872 0 0 1 6.272 511.744z m-281.408-51.136c79.168 85.312 172.992 127.936 281.472 127.936 108.416 0 202.24-42.624 281.408-127.936l140.8 309.76A179.136 179.136 0 0 1 761.47936 1024h-518.4a179.136 179.136 0 0 1-163.008-253.248l140.8-309.696z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_yishoucang:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M0 0m170.666667 0l682.666666 0q170.666667 0 170.666667 170.666667l0 682.666666q0 170.666667-170.666667 170.666667l-682.666666 0q-170.666667 0-170.666667-170.666667l0-682.666666q0-170.666667 170.666667-170.666667Z"
              fill="''' +
            getColor(0, color, colors, '#FF6800') +
            '''"
            />
            <path
              d="M399.331556 745.984c-9.244444 0-18.488889-2.958222-26.339556-9.187556-14.023111-10.638222-20.764444-28.700444-17.948444-46.449777l17.095111-105.898667c0.284444-1.194667-0.284444-2.673778-1.137778-3.271111l-72.846222-74.837333a49.294222 49.294222 0 0 1-11.491556-48.810667c5.319111-17.464889 19.342222-29.866667 36.408889-32.540445l100.636444-15.388444c1.137778-0.284444 2.247111-0.910222 2.816-2.076444l45.112889-96.455112c7.566222-16.270222 23.267556-26.624 40.362667-26.624 17.379556 0 32.796444 10.069333 40.362667 26.624l45.112889 96.426667c0.568889 1.194667 1.706667 1.792 2.816 2.104889l100.608 15.36c17.095111 2.673778 31.118222 15.104 36.437333 32.568889 5.347556 17.436444 0.853333 36.096-11.491556 48.810667l-72.874666 74.837333a4.579556 4.579556 0 0 0-1.137778 3.271111l17.123555 105.898667c2.816 18.062222-3.925333 35.811556-17.92 46.449777a42.666667 42.666667 0 0 1-47.388444 3.555556L513.706667 690.346667a3.413333 3.413333 0 0 0-3.356445 0l-89.969778 50.005333a41.642667 41.642667 0 0 1-21.048888 5.632z"
              fill="''' +
            getColor(1, color, colors, '#FFFFFF') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_weishoucang:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M0 0m170.666667 0l682.666666 0q170.666667 0 170.666667 170.666667l0 682.666666q0 170.666667-170.666667 170.666667l-682.666666 0q-170.666667 0-170.666667-170.666667l0-682.666666q0-170.666667 170.666667-170.666667Z"
              fill="''' +
            getColor(0, color, colors, '#F0F1F4') +
            '''"
            />
            <path
              d="M399.331556 745.984c-9.244444 0-18.488889-2.958222-26.339556-9.187556-14.023111-10.638222-20.764444-28.700444-17.948444-46.449777l17.095111-105.898667c0.284444-1.194667-0.284444-2.673778-1.137778-3.271111l-72.846222-74.837333a49.294222 49.294222 0 0 1-11.491556-48.810667c5.319111-17.464889 19.342222-29.866667 36.408889-32.540445l100.636444-15.388444c1.137778-0.284444 2.247111-0.910222 2.816-2.076444l45.112889-96.455112c7.566222-16.270222 23.267556-26.624 40.362667-26.624 17.379556 0 32.796444 10.069333 40.362667 26.624l45.112889 96.426667c0.568889 1.194667 1.706667 1.792 2.816 2.104889l100.608 15.36c17.095111 2.673778 31.118222 15.104 36.437333 32.568889 5.347556 17.436444 0.853333 36.096-11.491556 48.810667l-72.874666 74.837333a4.579556 4.579556 0 0 0-1.137778 3.271111l17.123555 105.898667c2.816 18.062222-3.925333 35.811556-17.92 46.449777a42.666667 42.666667 0 0 1-47.388444 3.555556L513.706667 690.346667a3.413333 3.413333 0 0 0-3.356445 0l-89.969778 50.005333a41.642667 41.642667 0 0 1-21.048888 5.632z"
              fill="''' +
            getColor(1, color, colors, '#9E9E9E') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_taiguo:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M0 512a512 512 0 1 0 1024 0A512 512 0 1 0 0 512z"
              fill="''' +
            getColor(0, color, colors, '#D42D1F') +
            '''"
            />
            <path
              d="M108.8 192C44.8 281.6 0 390.4 0 512s44.8 236.8 115.2 320h793.6c70.4-89.6 115.2-198.4 115.2-320s-44.8-230.4-108.8-320H108.8z"
              fill="''' +
            getColor(1, color, colors, '#FFFFFF') +
            '''"
            />
            <path
              d="M32 339.2C12.8 390.4 0 448 0 512c0 64 12.8 121.6 32 179.2h960c19.2-57.6 32-115.2 32-179.2 0-64-12.8-121.6-32-172.8H32z"
              fill="''' +
            getColor(2, color, colors, '#012094') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_logo_1:
        svgXml = '''
          <svg viewBox="0 0 3925 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M678.144 677.248v157.866667l-169.130667 158.72H384.682667l0.298666-191.573334 22.357334-0.213333 68.010666-56.832-0.256-67.541333 203.093334-0.426667zM305.365333 0v192l-22.357333-0.128-56.618667 56.661333V756.053333l56.618667 56.192 22.357333 0.341334v180.138666h-124.16L0 834.730667V157.866667L181.034667 0h124.330666z m206.72 1.365333l169.130667 158.72v157.866667l-203.050667-0.469333 0.256-67.541334-68.010666-56.832-22.357334-0.213333L387.754667 1.365333h124.330666zM1300.053333 407.253333l169.130667 158.72v280.576l-170.325333 147.157334h-122.922667l0.938667-180.693334 20.906666-0.469333 68.352-56.362667 0.256-100.352-68.010666-56.832-22.357334-0.213333-0.298666-191.530667h124.330666z m-496.298666 269.610667l203.093333 0.426667-0.256 67.541333 68.010667 56.832 22.314666 0.213333 0.341334 191.573334h-124.373334l-169.130666-158.72v-157.866667zM1097.258667 0l-0.341334 191.530667-22.314666 0.213333-68.010667 56.832 0.213333 100.352 68.352 56.32 20.949334 0.512 0.938666 180.693333H974.08l-170.325333-147.2V158.72L972.885333 0h124.373334z m203.434666 0l169.130667 158.677333v157.866667l-203.093333-0.426667 0.256-67.541333-67.968-56.832-22.357334-0.213333L1176.32 0h124.330667zM3520.426667 0v192l-22.314667-0.128-56.661333 56.661333V756.053333l56.661333 56.234667 22.357333 0.298667v180.138666H3396.266667l-181.205334-157.952V157.866667L3396.096 0h124.373333z m202.752 0l181.034666 157.866667v676.864l-181.205333 157.952h-124.16v-180.138667l22.357333-0.298667 56.661334-56.234666V248.533333l-56.661334-56.661333-22.357333 0.170667V0h124.330667zM2716.714667 1.28v192.085333l-22.357334-0.170666-56.661333 56.661333V757.333333l56.661333 56.192 22.357334 0.298667v180.138667h-124.202667l-181.205333-157.909334V159.189333l181.034666-157.866666h124.373334z m76.245333 483.925333l293.461333 0.64v360.277334l-170.325333 147.2h-122.965333l0.938666-180.736 20.949334-0.426667 68.352-56.362667 0.213333-90.453333H2793.813333l-0.853333-180.138667zM2917.632 0l169.088 158.677333v157.866667l-203.050667-0.426667 0.256-67.541333-68.010666-56.832-22.357334-0.213333L2793.258667 0h124.373333z"
              fill="''' +
            getColor(0, color, colors, '#3C3C3C') +
            '''"
            />
            <path
              d="M2273.024 801.834667l0.725333 192-169.173333-0.213334H1980.16l0.298667-191.573333 292.522666-0.213333z m-371.456-308.437334l0.426667 287.872-36.437334 30.208 34.901334 0.426667 0.896 180.778667h-122.965334l-170.368-1.152v-224.938667l293.546667-273.194667zM2102.826667 5.418667l170.368 147.2v280.618666l-293.546667 273.194667-0.426667-287.872 91.093334-75.221333-0.213334-100.352-68.352-56.362667-20.992-0.469333-0.896-180.736h122.965334zM1901.056 0l-0.298667 191.573333-22.357333 0.213334-68.010667 56.832 0.256 67.541333-203.093333 0.469333v-157.866666L1776.64 0h124.373333z"
              fill="''' +
            getColor(1, color, colors, '#FF6800') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_lengquezhong:
        svgXml = '''
          <svg viewBox="0 0 1109 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M916.05504 150.314667A509.354667 509.354667 0 0 0 554.241707 0.725333c-136.533333 0-265.002667 53.205333-361.642667 149.589334A507.306667 507.306667 0 0 0 42.668373 511.658667c0 136.448 53.162667 264.832 149.802667 361.344a508.714667 508.714667 0 0 0 361.685333 149.589333 509.013333 509.013333 0 0 0 361.898667-149.717333c199.424-199.082667 199.424-523.221333 0-722.56z m-118.997333 545.493333a46.506667 46.506667 0 0 1-26.794667 22.144 39.552 39.552 0 0 1-11.52 1.578667 46.506667 46.506667 0 0 1-22.826667-6.272l-176.853333-106.88c-5.930667-3.328-13.226667-7.338667-17.109333-12.458667-22.485333-13.013333-33.792-26.453333-33.792-40.064V258.986667a47.573333 47.573333 0 0 1 95.146666 0v272.469333l172.288 99.456c24.448 14.165333 34.005333 43.264 21.461334 64.938667z"
              fill="''' +
            getColor(0, color, colors, '#999999') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_bukejiaoyi:
        svgXml = '''
          <svg viewBox="0 0 1109 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M553.557333 0C835.669333 0 1064.533333 228.821333 1064.533333 510.890667c0 282.112-228.821333 510.933333-510.933333 510.933333C271.530667 1021.824 42.666667 793.002667 42.666667 510.890667 42.666667 228.864 271.488 0 553.557333 0zM768 469.333333H341.333333a42.666667 42.666667 0 0 0 0 85.333334h426.666667a42.666667 42.666667 0 0 0 0-85.333334z"
              fill="''' +
            getColor(0, color, colors, '#F43040') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_shangjiazhong:
        svgXml = '''
          <svg viewBox="0 0 1066 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M527.957333 0C810.069333 0 1038.933333 228.821333 1038.933333 510.890667c0 282.112-228.821333 510.933333-510.933333 510.933333C245.930667 1021.824 17.066667 793.002667 17.066667 510.890667 17.066667 228.864 245.888 0 527.957333 0zM413.866667 341.333333H298.666667a34.517333 34.517333 0 0 0-27.434667 18.218667L213.333333 469.333333v264.533334a34.133333 34.133333 0 0 0 34.133334 34.133333h571.733333a34.133333 34.133333 0 0 0 34.133333-34.133333V469.333333l-57.898666-109.781333-2.645334-4.266667A34.56 34.56 0 0 0 768 341.333333h-115.2a12.8 12.8 0 0 0-12.8 12.8v17.066667a12.8 12.8 0 0 0 12.8 12.8h112.853333l45.013334 85.333333h-136.490667a17.066667 17.066667 0 0 0-14.72 8.448l-39.082667 66.816a21.333333 21.333333 0 0 1-18.432 10.538667h-134.528a21.333333 21.333333 0 0 1-18.389333-10.538667l-39.168-66.816A17.066667 17.066667 0 0 0 395.093333 469.333333H256l44.970667-85.333333H413.866667a12.8 12.8 0 0 0 12.8-12.8v-17.066667a12.8 12.8 0 0 0-12.8-12.8z m-44.416 170.666667a12.8 12.8 0 0 1 11.306666 6.826667l35.754667 67.328 2.133333 3.285333a21.333333 21.333333 0 0 0 16.725334 8.064h196.906666l3.925334-0.384a21.333333 21.333333 0 0 0 15.018666-11.093333l34.858667-67.114667 1.578667-2.346667a12.8 12.8 0 0 1 9.813333-4.565333H810.666667v192l-0.341334 3.84a21.333333 21.333333 0 0 1-20.992 17.493333h-512l-3.84-0.341333a21.333333 21.333333 0 0 1-17.493333-20.992V512z m170.453333-341.333333h-2.816a12.757333 12.757333 0 0 0-7.637333 3.669333l-12.074667 12.074667-84.48 84.48a21.333333 21.333333 0 1 0 30.208 30.165333l54.613333-54.698667V408.32a12.8 12.8 0 0 0 12.8 12.8h17.066667a12.8 12.8 0 0 0 12.8-12.8V247.466667l53.546667 53.589333 2.986666 2.474667a21.333333 21.333333 0 0 0 27.178667-2.474667l2.474667-2.986667a21.333333 21.333333 0 0 0-2.474667-27.178666l-84.48-84.48-12.074667-12.074667A12.757333 12.757333 0 0 0 539.904 170.666667z"
              fill="''' +
            getColor(0, color, colors, '#FF6800') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_more_3:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M1024 0v1024H0z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_kucun_xuanzhong:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M1024 1024V56.888889a56.888889 56.888889 0 0 0-56.888889-56.888889H0l1024 1024z"
              fill="''' +
            getColor(0, color, colors, '#FD5800') +
            '''"
            />
            <path
              d="M901.859556 207.416889a28.444444 28.444444 0 0 0-40.248889 0.056889l-169.329778 169.585778L617.244444 302.364444a28.444444 28.444444 0 0 0-40.163555 40.334223l95.146667 94.748444a28.444444 28.444444 0 0 0 40.220444-0.056889l189.44-189.724444a28.444444 28.444444 0 0 0-0.056889-40.248889z"
              fill="''' +
            getColor(1, color, colors, '#FFFFFF') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_yanzhengyouxiaoicon:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M512 512m-512 0a512 512 0 1 0 1024 0 512 512 0 1 0-1024 0Z"
              fill="''' +
            getColor(0, color, colors, '#22C768') +
            '''"
            />
            <path
              d="M737.834667 353.834667a42.666667 42.666667 0 0 1 63.872 56.32l-3.541334 4.010666-298.666666 298.666667a42.666667 42.666667 0 0 1-56.32 3.541333l-4.010667-3.541333-170.666667-170.666667a42.666667 42.666667 0 0 1 56.32-63.872l4.010667 3.541334L469.333333 622.293333l268.501334-268.458666z"
              fill="''' +
            getColor(1, color, colors, '#FFFFFF') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_shanchushuruneirong:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M512 512m-512 0a512 512 0 1 0 1024 0 512 512 0 1 0-1024 0Z"
              fill="''' +
            getColor(0, color, colors, '#FF564F') +
            '''"
            />
            <path
              d="M391.338667 330.965333l301.653333 301.696a42.666667 42.666667 0 0 1-60.330667 60.373334l-301.653333-301.696a42.666667 42.666667 0 0 1 60.330667-60.373334z"
              fill="''' +
            getColor(1, color, colors, '#FFFFFF') +
            '''"
            />
            <path
              d="M330.965333 632.661333l301.696-301.653333a42.666667 42.666667 0 0 1 60.373334 60.330667l-301.696 301.653333a42.666667 42.666667 0 1 1-60.373334-60.330667z"
              fill="''' +
            getColor(2, color, colors, '#FFFFFF') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_lianjietiaozhuanjiantou:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M55.125333 115.541333l60.416-60.416L572.330667 512l-456.789334 456.874667-60.416-60.416L451.669333 512z"
              fill="''' +
            getColor(0, color, colors, '#0F7AFB') +
            '''"
            />
            <path
              d="M481.792 115.541333l60.416-60.416L998.997333 512l-456.789333 456.874667-60.416-60.416L878.336 512z"
              fill="''' +
            getColor(1, color, colors, '#0F7AFB') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_caozuobuzhouwanchengtishi:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M512 512m-512 0a512 512 0 1 0 1024 0 512 512 0 1 0-1024 0Z"
              fill="''' +
            getColor(0, color, colors, '#50CAA4') +
            '''"
            />
            <path
              d="M461.994667 646.058667l-146.218667-147.946667L219.434667 590.186667c70.08 37.696 168.32 106.624 252.416 213.290666 59.413333-111.722667 242.56-340.266667 331.626666-360.597333-14.378667-57.6-22.506667-165.696 0-223.445333C620.778667 339.904 461.994667 646.058667 461.994667 646.058667"
              fill="''' +
            getColor(1, color, colors, '#FFFFFF') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_steam_3:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M511.04 0C241.728 0 20.8 207.36-0.032 470.912L274.88 584.32a144.96 144.96 0 0 1 81.728-25.184c2.688 0 5.344 0.192 8.032 0.256l122.304-176.704v-2.528c0.096-106.56 86.624-192.928 193.408-193.024 106.624 0 193.376 86.656 193.376 193.152 0 106.496-86.752 193.056-193.376 193.056h-4.48L501.632 697.6c0 2.208 0.16 4.48 0.16 6.784a144.608 144.608 0 0 1-42.368 102.4 145.152 145.152 0 0 1-102.56 42.496 145.792 145.792 0 0 1-142.4-116.352L17.632 651.52C78.592 866.432 276.256 1024 511.04 1024 794.368 1024 1024 794.752 1024 512S794.304 0 511.04 0z m-189.76 776.96l-62.944-26.016c11.2 23.168 30.528 42.624 56.16 53.312a109.184 109.184 0 0 0 118.72-23.424 108.704 108.704 0 0 0 23.936-118.4 108.96 108.96 0 0 0-139.136-60.288l65.12 26.88a80.064 80.064 0 0 1 43.2 104.8 80.32 80.32 0 0 1-104.96 43.136h-0.064z m488-396.928a128.96 128.96 0 0 0-128.896-128.64 128.768 128.768 0 0 0-128.896 128.64c0 71.04 57.728 128.64 128.896 128.64 71.2 0 128.896-57.6 128.896-128.64z m-225.408-0.224a96.64 96.64 0 0 1 48.416-83.712c29.952-17.28 66.88-17.28 96.832 0A96.64 96.64 0 0 1 777.6 379.84a96.8 96.8 0 0 1-96.864 96.64 96.864 96.864 0 0 1-68.48-28.288 96.512 96.512 0 0 1-28.352-68.352z"
              fill="''' +
            getColor(0, color, colors, '#FFFFFF') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_how_step_4:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M512 64v192H64l163.872-163.872A96 96 0 0 1 295.776 64H512z m280.224 0a96 96 0 0 1 67.904 28.128L1024 256H576V64h216.224zM1024 320v512a128 128 0 0 1-128 128H192a128 128 0 0 1-128-128v-129.6c5.184 1.056 10.528 1.6 16 1.6h232.864l-0.32 0.32a80 80 0 0 0-3.872 108.96l3.904 4.16a80 80 0 0 0 113.12 0l135.776-135.744c14.944-14.944 22.72-34.304 23.36-53.888v-7.168a79.712 79.712 0 0 0-23.36-53.92l-135.776-135.744a80 80 0 1 0-113.12 113.12L312.448 544H80c-5.472 0-10.816 0.544-16 1.6V320h960z m-144 352h-128a80 80 0 1 0 0 160h128a80 80 0 1 0 0-160z m0 64a16 16 0 1 1 0 32h-128a16 16 0 1 1 0-32h128z m-384-128a16 16 0 1 1 0 32H16a16 16 0 1 1 0-32h480z"
              fill="''' +
            getColor(0, color, colors, '#FFFFFF') +
            '''"
            />
            <path
              d="M403.072 748.544a16 16 0 1 1-22.624-22.624l101.792-101.824-101.76-101.824a16 16 0 1 1 22.592-22.624l113.152 113.12a16 16 0 0 1 0 22.624l-113.152 113.152z"
              fill="''' +
            getColor(1, color, colors, '#FFFFFF') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_how_step_3:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M800 224a128 128 0 0 1 128 128v64H608a192 192 0 0 0-191.872 184.8L416 608a192 192 0 0 0 192 192h320v64a128 128 0 0 1-128 128H128a128 128 0 0 1-128-128V352a128 128 0 0 1 128-128h672z m96 256a128 128 0 1 1 0 256h-288a128 128 0 1 1 0-256h288z m-288 224a96 96 0 1 0 0-192 96 96 0 0 0 0 192zM805.664 113.728L818.016 160H261.984l426.08-114.176a96 96 0 0 1 117.6 67.904z"
              fill="''' +
            getColor(0, color, colors, '#FFFFFF') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_how_step_2:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M736 544a192 192 0 0 1 156.416 303.36 18.336 18.336 0 0 1 1.984 1.792l113.12 113.12a32 32 0 0 1-45.248 45.248l-113.12-113.12-1.76-1.984A192 192 0 1 1 736 544z m32-480a128 128 0 0 1 128 128l0.032 304.512A288 288 0 0 0 554.976 960H128a128 128 0 0 1-128-128V192a128 128 0 0 1 128-128h640zM288 128a48 48 0 0 0-48 48V320H160a32 32 0 0 0-31.776 28.256L128 352a32 32 0 0 0 32 32h48v320c10.656 21.344 16 53.344 16 96s-5.344 74.656-16 96l8.448-3.552a254.528 254.528 0 0 0 151.552-232.768V384H416a32 32 0 0 0 0-64h-80V176a48 48 0 0 0-43.392-47.776z m448 448a160 160 0 1 0 0 320 160 160 0 0 0 0-320zM288 480a16 16 0 0 1 16 16v160a16 16 0 1 1-32 0v-160A16 16 0 0 1 288 480z"
              fill="''' +
            getColor(0, color, colors, '#FFFFFF') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_how_step_1:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M511.136 0C241.792 0 20.896 207.36 0 470.912l274.944 113.408a144.96 144.96 0 0 1 81.76-25.184c2.688 0 5.344 0.192 8 0.256l122.336-176.704v-2.528c0.096-106.56 86.624-192.928 193.376-193.024 106.624 0 193.408 86.656 193.408 193.152 0 106.496-86.784 193.056-193.408 193.056h-4.48L501.696 697.6c0 2.208 0.16 4.48 0.16 6.784a144.608 144.608 0 0 1-42.368 102.4 145.152 145.152 0 0 1-102.528 42.496 145.792 145.792 0 0 1-142.4-116.352L17.696 651.52C78.656 866.432 276.32 1024 511.136 1024c283.296 0 512.96-229.248 512.96-512S794.368 0 511.104 0z m-189.76 776.96l-62.976-26.016c11.2 23.168 30.528 42.624 56.192 53.312a109.184 109.184 0 0 0 118.72-23.424 108.704 108.704 0 0 0 23.936-118.4 108.96 108.96 0 0 0-139.168-60.288l65.12 26.88a80.064 80.064 0 0 1 43.2 104.8 80.32 80.32 0 0 1-104.96 43.136h-0.064z m488-396.928a128.96 128.96 0 0 0-128.896-128.64 128.768 128.768 0 0 0-128.896 128.64c0 71.04 57.696 128.64 128.896 128.64 71.168 0 128.864-57.6 128.864-128.64z m-225.44-0.224a96.64 96.64 0 0 1 48.416-83.712c29.984-17.28 66.88-17.28 96.864 0A96.64 96.64 0 0 1 777.6 379.84a96.8 96.8 0 0 1-96.864 96.64 96.864 96.864 0 0 1-68.48-28.288 96.512 96.512 0 0 1-28.352-68.352z"
              fill="''' +
            getColor(0, color, colors, '#FFFFFF') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_lunboyoujiantou:
        svgXml = '''
          <svg viewBox="0 0 1251 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M56.888889 512a56.888889 56.888889 0 0 0 56.888889 56.888889h890.652444l-305.095111 305.152a56.888889 56.888889 0 0 0 80.440889 80.440889l402.261333-402.204445a56.888889 56.888889 0 0 0 0-80.497777l-402.204444-402.261334a56.888889 56.888889 0 0 0-80.497778 80.440889L1004.544 455.111111H113.777778a56.888889 56.888889 0 0 0-56.888889 56.888889z"
              fill="''' +
            getColor(0, color, colors, '#FFFFFF') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_lunbozuojiantou:
        svgXml = '''
          <svg viewBox="0 0 1251 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M56.888889 455.111111m56.888889 0l1024 0q56.888889 0 56.888889 56.888889l0 0q0 56.888889-56.888889 56.888889l-1024 0q-56.888889 0-56.888889-56.888889l0 0q0-56.888889 56.888889-56.888889Z"
              fill="''' +
            getColor(0, color, colors, '#FFFFFF') +
            '''"
            />
            <path
              d="M69.518222 552.220444a56.888889 56.888889 0 0 1 0-80.440888l402.204445-402.261334a56.888889 56.888889 0 0 1 80.497777 80.440889L190.122667 511.943111l362.097777 362.097778a56.888889 56.888889 0 0 1-80.440888 80.440889l-402.261334-402.204445z"
              fill="''' +
            getColor(1, color, colors, '#FFFFFF') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_jiantou:
        svgXml = '''
          <svg viewBox="0 0 1163 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M1147.392 453.957818L711.354182 17.966545a54.318545 54.318545 0 1 0-76.8 76.8l345.181091 345.274182H81.501091a52.363636 52.363636 0 1 0 0 104.727273H979.781818l-345.227636 345.227636a54.318545 54.318545 0 0 0 76.846545 76.846546l436.037818-436.037818a54.365091 54.365091 0 0 0 0-76.8z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_download_2:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M937.1648 955.733333a34.133333 34.133333 0 0 1 0 68.266667H68.266667a34.133333 34.133333 0 0 1 0-68.266667h868.898133zM503.125333 0a34.133333 34.133333 0 0 1 34.133334 34.133333l-0.034134 692.974934 375.808-375.808a34.133333 34.133333 0 0 1 48.264534 48.298666L526.848 834.048a33.962667 33.962667 0 0 1-18.090667 9.454933l-4.027733 0.477867h-4.027733a33.9968 33.9968 0 0 1-22.1184-9.9328L44.1344 399.598933a34.133333 34.133333 0 0 1 48.264533-48.264533L468.992 727.8592V34.133333a34.133333 34.133333 0 0 1 34.133333-34.133333z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_close_1:
        svgXml = '''
          <svg viewBox="0 0 1025 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M67.127185 11.520772L511.954795 456.348382 956.861045 11.520772a39.32004 39.32004 0 0 1 55.598536 55.598536L567.592651 511.946918l444.86693 444.90625a39.32004 39.32004 0 0 1-55.598536 55.598536L511.954795 567.584774 67.127185 1012.451704a39.32004 39.32004 0 0 1-55.598536-55.598536L456.356259 511.946918 11.528649 67.119308A39.32004 39.32004 0 0 1 67.127185 11.520772z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_share_1:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M479.991742 0v63.983484h-95.991742c-173.749677 0-315.127742 138.471226-319.884387 311.064774l-0.132129 8.951742v256c0 173.749677 138.471226 315.127742 311.064774 319.884387l8.951742 0.099097h256c173.749677 0 315.127742-138.438194 319.884387-311.031742l0.099097-8.951742v-96.024774H1024v96.024774C1024 852.067097 852.067097 1024 640 1024h-256C171.932903 1024 0 852.067097 0 640v-256C0 171.932903 171.932903 0 384 0h95.991742zM1024 0v396.387097h-66.064516V94.769548L525.212903 527.525161l-45.254193-45.254193L896.132129 66.064516H627.612903V0h396.387097z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_telephone_icon:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M814.545455 46.545455a69.818182 69.818182 0 0 1 69.818181 69.818181v814.545455a69.818182 69.818182 0 0 1-69.818181 69.818182H209.454545a69.818182 69.818182 0 0 1-69.818181-69.818182V116.363636a69.818182 69.818182 0 0 1 69.818181-69.818181h605.09091z m-13.963637 83.781818H223.418182v786.618182h577.163636V130.327273z"
              fill="''' +
            getColor(0, color, colors, '#121735') +
            '''"
            />
            <path
              d="M418.909091 814.545455m34.909091 0l116.363636 0q34.909091 0 34.909091 34.90909l0 0q0 34.909091-34.909091 34.909091l-116.363636 0q-34.909091 0-34.909091-34.909091l0 0q0-34.909091 34.909091-34.90909Z"
              fill="''' +
            getColor(1, color, colors, '#878A9D') +
            '''"
            />
            <path
              d="M162.909091 698.181818h698.181818v83.781818H162.909091z"
              fill="''' +
            getColor(2, color, colors, '#121734') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_a_customerservice_icon:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M510.999505 46.545455c217.134545 0 399.848727 150.225455 449.69891 352.209454a69.399273 69.399273 0 0 1 59.042909 68.608v142.312727a69.422545 69.422545 0 0 1-69.422546 69.445819h-4.026182a69.422545 69.422545 0 0 1-69.422545-69.445819l-0.023273-95.022545a49.338182 49.338182 0 0 1-0.256-4.980364c0-201.588364-163.979636-365.614545-365.614545-365.614545-201.588364 0-365.568 164.026182-365.568 365.614545s163.979636 365.614545 365.591272 365.614546c18.850909 0 37.771636-1.466182 56.250182-4.328728a48.942545 48.942545 0 0 1 55.621818 40.750546 48.756364 48.756364 0 0 1-40.727272 55.621818 464.686545 464.686545 0 0 1-71.144728 5.469091c-195.374545 0-362.845091-121.576727-430.778181-293.073455l2.653091 0.046546A82.874182 82.874182 0 0 1 0.000233 596.945455v-116.13091a82.920727 82.920727 0 0 1 60.811636-79.872C109.80096 197.864727 293.050415 46.545455 510.999505 46.545455z"
              fill="''' +
            getColor(0, color, colors, '#121735') +
            '''"
            />
            <path
              d="M455.214778 537.367273a85.317818 85.317818 0 1 1-170.658909 0 85.341091 85.341091 0 1 1 170.682182 0M737.559505 537.856a85.317818 85.317818 0 1 1-85.34109-85.341091 85.317818 85.317818 0 0 1 85.34109 85.341091"
              fill="''' +
            getColor(1, color, colors, '#878A9D') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_mail_icon:
        svgXml = '''
          <svg viewBox="0 0 1069 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M331.294419 331.294118m-331.294118 0a331.294118 331.294118 0 1 0 662.588235 0 331.294118 331.294118 0 1 0-662.588235 0Z"
              fill="''' +
            getColor(0, color, colors, '#FF7013') +
            '''"
              fill-opacity=".3"
            />
            <path
              d="M527.059125 512m-512 0a512 512 0 1 0 1024 0 512 512 0 1 0-1024 0Z"
              fill="''' +
            getColor(1, color, colors, '#FF7013') +
            '''"
              opacity=".95"
            />
            <path
              d="M336.956536 735.352471a80.594824 80.594824 0 0 1-63.593411-30.870589l173.206588-185.46447 13.869176 13.552941 4.141177 3.764706a97.852235 97.852235 0 0 0 56.32 23.009882l6.023529 0.286118a98.093176 98.093176 0 0 0 57.359059-19.350588l4.984471-3.960471 4.141176-3.764706 13.869177-13.552941L780.499125 704.496941a80.564706 80.564706 0 0 1-58.081883 30.674824l-5.481411 0.195764H336.956536zM266.978184 343.582118l150.543058 147.06447-0.421647 0.406588L256.482184 663.024941A83.877647 83.877647 0 0 1 256.000301 653.839059L256.572536 383.382588a82.040471 82.040471 0 0 1 7.740236-34.68047l2.665412-5.135059v0.015059z m519.905882 0l2.650353 5.150117c4.126118 8.749176 6.776471 18.371765 7.529412 28.536471l0.225882 6.113882 0.572235 270.411294-0.12047 4.668236-0.376471 4.608-160.572235-172.016942-0.451765-0.406588 150.543059-147.079529v0.015059zM492.243125 506.443294l-3.568941-3.147294L295.002654 314.142118A80.880941 80.880941 0 0 1 337.980536 301.869176h377.825883c13.824 0 26.834824 3.433412 38.204235 9.502118l4.803765 2.770824-193.626353 189.184-3.614118 3.147294a57.133176 57.133176 0 0 1-30.07247 12.242823l-4.592942 0.271059a57.313882 57.313882 0 0 1-34.68047-12.513882l0.015059-0.030118z"
              fill="''' +
            getColor(2, color, colors, '#FFFFFF') +
            '''"
            />
            <path
              d="M858.353242 813.176471m-210.823529 0a210.823529 210.823529 0 1 0 421.647059 0 210.823529 210.823529 0 1 0-421.647059 0Z"
              fill="''' +
            getColor(3, color, colors, '#FFD4B8') +
            '''"
            />
            <path
              d="M892.792772 727.762824l66.469647 71.303529c3.614118 3.885176 5.089882 9.200941 4.427294 14.260706 0.587294 4.969412-0.903529 10.164706-4.457412 13.989647l-66.439529 71.318588a14.923294 14.923294 0 0 1-22.136471 0 17.709176 17.709176 0 0 1 0-23.792941l41.773177-44.845177h-148.525177c-6.008471 0-10.887529-7.529412-10.887529-16.805647 0-9.276235 4.879059-16.805647 10.887529-16.805647h148.525177l-41.788236-44.860235a17.709176 17.709176 0 0 1 0-23.762823 14.923294 14.923294 0 0 1 22.136471 0z"
              fill="''' +
            getColor(4, color, colors, '#FFFFFF') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_line_icon:
        svgXml = '''
          <svg viewBox="0 0 1069 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M331.294118 331.294118m-331.294118 0a331.294118 331.294118 0 1 0 662.588235 0 331.294118 331.294118 0 1 0-662.588235 0Z"
              fill="''' +
            getColor(0, color, colors, '#9BE9BB') +
            '''"
            />
            <path
              d="M527.058824 512m-512 0a512 512 0 1 0 1024 0 512 512 0 1 0-1024 0Z"
              fill="''' +
            getColor(1, color, colors, '#06C755') +
            '''"
              opacity=".95"
            />
            <path
              d="M693.007059 466.221176a14.245647 14.245647 0 0 1 0 28.461177h-39.604706v25.374118h39.604706a14.215529 14.215529 0 1 1 0 28.400941h-53.850353a14.230588 14.230588 0 0 1-14.155294-14.185412v-107.670588c0-7.770353 6.369882-14.215529 14.215529-14.21553h53.850353a14.215529 14.215529 0 1 1-0.075294 28.446118h-39.604706v25.374118h39.604706z m-87.009883 68.050824a14.215529 14.215529 0 0 1-14.230588 14.155294 13.944471 13.944471 0 0 1-11.52-5.647059l-55.115294-74.842353v66.334118a14.215529 14.215529 0 0 1-28.370823 0v-107.670588a14.155294 14.155294 0 0 1 14.08-14.155294c4.397176 0 8.463059 2.334118 11.173647 5.722353l55.567058 75.143529v-66.710588c0-7.770353 6.354824-14.215529 14.200471-14.21553a14.305882 14.305882 0 0 1 14.215529 14.230589v107.655529z m-129.551058 0a14.260706 14.260706 0 0 1-14.230589 14.185412 14.245647 14.245647 0 0 1-14.155294-14.185412v-107.670588c0-7.770353 6.369882-14.215529 14.21553-14.21553 7.815529 0 14.170353 6.445176 14.170353 14.230589v107.655529z m-55.642353 14.185412H366.953412a14.305882 14.305882 0 0 1-14.21553-14.185412v-107.670588a14.305882 14.305882 0 0 1 14.21553-14.21553c7.860706 0 14.215529 6.445176 14.215529 14.230589v93.44h39.634824a14.215529 14.215529 0 0 1 0 28.400941z m376.771764-72.07153c0-121.193412-121.509647-219.828706-270.772705-219.828706C377.524706 256.557176 256 355.192471 256 476.385882c0 108.574118 96.361412 199.529412 226.454588 216.816942 8.824471 1.852235 20.826353 5.827765 23.868236 13.312 2.710588 6.791529 1.792 17.287529 0.858352 24.380235l-3.70447 23.009882c-1.008941 6.791529-5.421176 26.774588 23.67247 14.561883 29.138824-12.167529 156.069647-92.024471 212.931765-157.394824 38.912-42.631529 57.509647-86.287059 57.509647-134.686118z"
              fill="''' +
            getColor(2, color, colors, '#FFFFFF') +
            '''"
            />
            <path
              d="M858.352941 813.176471m-210.823529 0a210.823529 210.823529 0 1 0 421.647059 0 210.823529 210.823529 0 1 0-421.647059 0Z"
              fill="''' +
            getColor(3, color, colors, '#9BE9BB') +
            '''"
            />
            <path
              d="M892.792471 727.762824l66.469647 71.303529c3.614118 3.885176 5.089882 9.200941 4.427294 14.260706 0.587294 4.969412-0.903529 10.164706-4.457412 13.989647l-66.439529 71.318588a14.923294 14.923294 0 0 1-22.136471 0 17.709176 17.709176 0 0 1 0-23.792941l41.773176-44.845177h-148.525176c-6.008471 0-10.887529-7.529412-10.887529-16.805647 0-9.276235 4.879059-16.805647 10.887529-16.805647h148.525176l-41.788235-44.860235a17.709176 17.709176 0 0 1 0-23.762823 14.923294 14.923294 0 0 1 22.136471 0z"
              fill="''' +
            getColor(4, color, colors, '#FFFFFF') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_a_3_d_021:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M389.399273 517.771636L129.117091 376.413091C86.667636 356.538182 51.665455 374.923636 51.293091 417.373091l-2.56 307.153454c-0.372364 42.402909 34.024727 93.463273 76.474182 113.384728l260.282182 141.358545c42.402909 19.921455 77.405091 1.489455 77.777454-40.96l2.606546-307.153454c0.325818-42.402909-34.071273-93.416727-76.474182-113.384728zM917.876364 290.443636c47.941818-32.256 50.688-80.942545 6.050909-108.171636L589.125818 19.642182c-47.150545-24.389818-88.343273-26.344727-145.221818 3.258182L107.566545 184.226909c-47.941818 32.256-50.688 80.989091-6.050909 108.218182l323.258182 174.173091c44.637091 27.275636 110.452364 26.530909 168.354909-3.258182L917.876364 290.443636z m56.645818 121.157819c-0.325818-42.449455-35.374545-60.881455-77.777455-40.96l-280.529454 150.016c-42.356364 19.921455-76.8 70.981818-76.474182 113.384727l2.606545 312.971636c0.325818 42.402909 35.374545 60.834909 77.777455 40.913455l280.482909-150.016c42.449455-19.921455 76.846545-70.981818 76.520727-113.384728l-2.606545-312.92509z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_open_3_d:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M955.733333 0a68.266667 68.266667 0 0 1 68.266667 68.266667v887.466666a68.266667 68.266667 0 0 1-68.266667 68.266667H68.266667a68.266667 68.266667 0 0 1-68.266667-68.266667V68.266667a68.266667 68.266667 0 0 1 68.266667-68.266667h887.466666z m0 68.266667H68.266667v887.466666h887.466666V68.266667z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
            <path
              d="M819.2 477.866667h-68.266667V273.066667h-204.8V204.8h273.066667v273.066667zM204.8 819.2v-273.066667h68.266667v204.8h204.8v68.266667H204.8z"
              fill="''' +
            getColor(1, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_stow_3_d:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M955.733333 0a68.266667 68.266667 0 0 1 68.266667 68.266667v887.466666a68.266667 68.266667 0 0 1-68.266667 68.266667H68.266667a68.266667 68.266667 0 0 1-68.266667-68.266667V68.266667a68.266667 68.266667 0 0 1 68.266667-68.266667h887.466666z m0 68.266667H68.266667v887.466666h887.466666V68.266667z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
            <path
              d="M546.133333 204.8h68.266667v204.8h204.8v68.266667h-273.066667V204.8zM477.866667 546.133333v273.066667h-68.266667v-204.8H204.8v-68.266667h273.066667z"
              fill="''' +
            getColor(1, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_rise_icon:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M555.823218 1023.032889c31.800889 0 53.361778-7.566222 64.739555-22.698667 11.377778-15.132444 17.009778-39.367111 17.009778-72.647111 0-15.132444 0.170667-38.968889 0.568889-71.509333 0.341333-32.540444 0.568889-67.128889 0.568889-103.879111 0-36.693333 0.170667-72.419556 0.568889-107.235556 0.341333-34.816 0.568889-62.464 0.568889-82.887111 0-28.728889 2.844444-51.655111 8.533333-68.664889 5.688889-17.066667 18.716444-25.144889 39.139556-24.462222 14.392889 0 32.142222-0.341333 53.361777-1.137778 21.162667-0.682667 39.310222-1.080889 54.442667-1.080889 26.510222 0 43.349333-6.997333 50.517333-21.048889 7.224889-13.937778 2.104889-32.312889-15.303111-55.011555-18.204444-22.698667-39.367111-49.550222-63.544889-80.611556-24.234667-31.004444-49.379556-62.805333-75.491555-95.345778-26.168889-32.540444-51.655111-64.512-76.629334-95.914666A12577.564444 12577.564444 0 0 1 548.996551 35.498667C531.64544 13.539556 514.806329 2.161778 498.536107 1.422222c-16.270222-0.739556-33.109333 9.443556-50.517334 30.663111A14696.448 14696.448 0 0 0 310.063218 200.647111a40173.226667 40173.226667 0 0 0-74.979556 93.070222C210.564551 324.380444 188.434773 351.800889 168.751218 376.035556c-21.959111 26.453333-30.264889 48.241778-24.974222 65.251555 5.290667 17.066667 21.617778 25.543111 48.810666 25.543111h27.249778a1004.088889 1004.088889 0 0 1 66.389333 2.275556c10.979556 0.739556 20.650667 1.137778 29.013334 1.137778 19.626667 0 31.744 5.688889 36.295111 17.066666 4.551111 11.320889 6.826667 26.794667 6.826666 46.478222 0 21.959111-0.227556 50.688-0.568888 86.300445-0.398222 35.555556-0.568889 72.647111-0.568889 111.217778 0 38.627556-0.227556 76.060444-0.568889 112.412444-0.398222 36.295111-0.568889 65.820444-0.568889 88.519111 0 9.841778 0.739556 20.024889 2.275555 30.663111a67.299556 67.299556 0 0 0 34.076445 50.517334c9.784889 5.688889 23.381333 8.533333 40.789333 8.533333 20.48 0 40.106667 0.170667 59.050667 0.568889 18.887111 0.341333 40.106667 0.568889 63.544889 0.568889z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_decline:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M555.804444 0.967111c31.800889 0 53.361778 7.566222 64.739556 22.698667 11.377778 15.132444 17.009778 39.367111 17.009778 72.647111 0 15.132444 0.170667 38.968889 0.568889 71.509333 0.341333 32.540444 0.568889 67.128889 0.568889 103.879111 0 36.693333 0.170667 72.419556 0.568888 107.235556 0.341333 34.816 0.568889 62.464 0.568889 82.887111 0 28.728889 2.844444 51.655111 8.533334 68.664889 5.688889 17.066667 18.716444 25.144889 39.139555 24.462222 14.392889 0 32.142222 0.341333 53.361778 1.137778 21.162667 0.682667 39.310222 1.080889 54.442667 1.080889 26.510222 0 43.349333 6.997333 50.517333 21.048889 7.224889 13.937778 2.104889 32.312889-15.303111 55.011555-18.204444 22.698667-39.367111 49.550222-63.544889 80.611556-24.234667 31.004444-49.379556 62.805333-75.491556 95.345778-26.168889 32.540444-51.655111 64.512-76.629333 95.914666-25.031111 31.402667-46.933333 59.164444-65.820444 83.399111-17.408 21.959111-34.247111 33.336889-50.517334 34.076445-16.270222 0.739556-33.109333-9.443556-50.517333-30.663111a14696.448 14696.448 0 0 1-137.898667-168.561778 40173.226667 40173.226667 0 0 1-74.979555-93.070222c-24.576-30.663111-46.705778-58.083556-66.389334-82.318223-21.959111-26.453333-30.264889-48.241778-24.974222-65.251555 5.290667-17.066667 21.617778-25.543111 48.810667-25.543111h27.249778a1004.088889 1004.088889 0 0 0 66.389333-2.275556 426.097778 426.097778 0 0 1 29.013333-1.137778c19.626667 0 31.744-5.688889 36.295111-17.066666 4.551111-11.320889 6.826667-26.794667 6.826667-46.478222 0-21.959111-0.227556-50.688-0.568889-86.300445-0.398222-35.555556-0.568889-72.647111-0.568889-111.217778 0-38.627556-0.227556-76.060444-0.568889-112.412444-0.398222-36.295111-0.568889-65.820444-0.568888-88.519111 0-9.841778 0.739556-20.024889 2.275555-30.663111a67.299556 67.299556 0 0 1 34.076445-50.517334c9.784889-5.688889 23.381333-8.533333 40.789333-8.533333 20.48 0 40.106667-0.170667 59.050667-0.568889 18.887111-0.341333 40.106667-0.568889 63.544888-0.568889z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_a_3_d_02:
        svgXml = '''
          <svg viewBox="0 0 2048 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M389.399273 517.771636L129.117091 376.413091C86.667636 356.538182 51.665455 374.923636 51.293091 417.373091l-2.56 307.153454c-0.372364 42.402909 34.024727 93.463273 76.474182 113.384728l260.282182 141.358545c42.402909 19.921455 77.405091 1.489455 77.777454-40.96l2.606546-307.153454c0.325818-42.402909-34.071273-93.416727-76.474182-113.384728zM917.876364 290.443636c47.941818-32.256 50.688-80.942545 6.050909-108.171636L589.125818 19.642182c-47.150545-24.389818-88.343273-26.344727-145.221818 3.258182L107.566545 184.226909c-47.941818 32.256-50.688 80.989091-6.050909 108.218182l323.258182 174.173091c44.637091 27.275636 110.452364 26.530909 168.354909-3.258182L917.876364 290.443636z m56.645818 121.157819c-0.325818-42.449455-35.374545-60.881455-77.777455-40.96l-280.529454 150.016c-42.356364 19.921455-76.8 70.981818-76.474182 113.384727l2.606545 312.971636c0.325818 42.402909 35.374545 60.834909 77.777455 40.913455l280.482909-150.016c42.449455-19.921455 76.846545-70.981818 76.520727-113.384728l-2.606545-312.92509z"
              fill="''' +
            getColor(0, color, colors, '#FFFFFF') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_a_3_d_01:
        svgXml = '''
          <svg viewBox="0 0 2011 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M1704.037303 0H297.939017a150.491429 150.491429 0 0 0-147.382857 120.429714L3.063589 842.496a150.528 150.528 0 0 0 147.382857 180.736h1310.171428c284.233143 0 518.729143-222.756571 533.540572-506.88l10.386285-199.497143c0.256-5.229714 0.365714-10.459429 0.365715-15.689143C2004.947017 134.838857 1870.254446 0 1704.073874 0z"
              fill="''' +
            getColor(0, color, colors, '#FFE1CF') +
            '''"
            />
            <path
              d="M1704.037303 0H297.939017a150.491429 150.491429 0 0 0-147.382857 120.429714L3.063589 842.496a150.528 150.528 0 0 0 147.382857 180.736h1310.171428c284.233143 0 518.729143-222.756571 533.540572-506.88l10.386285-199.497143c0.256-5.229714 0.365714-10.459429 0.365715-15.689143C2004.947017 134.838857 1870.254446 0 1704.073874 0z m0 90.331429a210.724571 210.724571 0 0 1 210.358857 221.842285l-10.386286 199.460572c-12.324571 236.105143-207.177143 421.266286-443.392 421.266285H150.483017a60.196571 60.196571 0 0 1-58.953143-72.301714L238.985874 138.532571A60.196571 60.196571 0 0 1 297.939017 90.331429h1406.098286z"
              fill="''' +
            getColor(1, color, colors, '#FFE1CF') +
            '''"
            />
            <path
              d="M1635.648731 179.931429a182.857143 182.857143 0 0 1 181.723429 203.300571l-14.409143 128a372.955429 372.955429 0 0 1-370.614857 331.300571H1009.509303l88.795428-391.570285h210.578286l-58.624 241.005714h152.246857a205.604571 205.604571 0 0 0 202.861715-172.178286l1.243428-8.521143 7.021714-57.673142a109.714286 109.714286 0 0 0-108.909714-123.026286h-104.082286l0.036572-0.036572h-275.090286l34.194286-150.601142h475.867428zM966.099017 179.931429a73.142857 73.142857 0 0 1 71.277714 89.563428l-118.747428 516.278857a73.142857 73.142857 0 0 1-71.314286 56.758857H273.582446a73.142857 73.142857 0 0 1-71.241143-89.6l27.940571-121.270857H438.885303l-13.897143 60.269715h272.274286a73.142857 73.142857 0 0 0 69.668571-50.870858l1.572572-5.741714 14.774857-63.890286-241.371429 0.036572 13.165714-118.052572a36.571429 36.571429 0 0 1 36.352-32.548571h226.706286l17.554286-75.629714a36.571429 36.571429 0 0 0-35.657143-44.8H515.319589l-20.845715 90.331428H285.797303l35.474286-154.112a73.142857 73.142857 0 0 1 71.314285-56.685714h573.549715z"
              fill="''' +
            getColor(2, color, colors, '#FF6B10') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_see_icon:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M426.690666 0.031999a426.674666 426.674666 0 1 1 0 853.285335A426.674666 426.674666 0 0 1 426.690666 0.031999z m0 56.894222a369.780444 369.780444 0 1 0 0 739.496891 369.780444 369.780444 0 0 0 0-739.496891z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
            <path
              d="M227.592888 398.227555m31.999 0l334.197556 0q31.999 0 31.999 31.999l0 0q0 31.999-31.999 31.999l-334.197556 0q-31.999 0-31.999-31.999l0 0q0-31.999 31.999-31.999Z"
              fill="''' +
            getColor(1, color, colors, '#333333') +
            '''"
            />
            <path
              d="M727.929252 688.778476l237.688572 236.728602a28.415112 28.415112 0 1 1-40.190744 40.190744l-237.75257-236.728602a28.415112 28.415112 0 1 1 40.254742-40.190744z"
              fill="''' +
            getColor(2, color, colors, '#333333') +
            '''"
            />
            <path
              d="M398.211556 227.608887m31.999 0l0 0q31.999 0 31.999 31.999l0 334.197557q0 31.999-31.999 31.999l0 0q-31.999 0-31.999-31.999l0-334.197557q0-31.999 31.999-31.999Z"
              fill="''' +
            getColor(3, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_complete_icon:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M512 0c282.781538 0 512 229.218462 512 512S794.781538 1024 512 1024 0 794.781538 0 512 229.218462 0 512 0z m217.580308 359.620923a38.360615 38.360615 0 0 0-26.978462-11.027692c-10.141538 0-19.830154 3.997538-26.978461 11.067077L448.610462 584.388923l-100.529231-98.953846a38.459077 38.459077 0 0 0-53.720616 0.315077 37.415385 37.415385 0 0 0-0.118153 53.110154l127.527384 125.558154a38.459077 38.459077 0 0 0 53.917539-0.07877L729.6 412.947692c7.168-7.089231 11.165538-16.659692 11.165538-26.663384 0-10.003692-4.036923-19.593846-11.18523-26.663385z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_store_pc:
        svgXml = '''
          <svg viewBox="0 0 3044 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M1020.443676 318.27027c7.195676 0 13.561081-0.678054 19.096216-2.020324 5.535135-1.356108 10.267676-3.348757 14.183784-5.964108 3.929946-2.629189 7.527784-6.227027 10.835027-10.793514 3.293405-4.566486 5.991784-10.336865 8.108973-17.297297 2.103351-6.97427 3.155027-14.972541 3.155027-24.008649 0-10.585946-1.549838-20.009514-4.663352-28.256864a48.363243 48.363243 0 0 0-14.059243-20.313946 40.268108 40.268108 0 0 0-17.435676-8.510271c-4.870919-1.134703-11.914378-1.702054-21.171891-1.702054h-40.932325V318.27027h42.897298z m-1.785081-14.031567H993.28v-90.803892h24.977297c9.354378 0 16.134919 0.802595 20.341622 2.435459 5.853405 2.269405 10.793514 6.739027 14.889513 13.422703 4.082162 6.669838 6.116324 16.217946 6.116325 28.644324 0 8.994595-1.037838 16.605405-3.113514 22.91546-2.075676 6.296216-4.981622 11.305514-8.717838 15.041729-2.656865 2.643027-6.199351 4.704865-10.655135 6.157838-4.469622 1.466811-10.613622 2.186378-18.459675 2.186379z m107.741405 15.982702c7.513946 0 14.446703-1.757405 20.79827-5.272216a35.286486 35.286486 0 0 0 14.515892-14.806486c3.321081-6.351568 4.981622-15.055568 4.981622-26.153514 0-13.671784-3.750054-24.38227-11.264-32.131459-7.513946-7.763027-17.186595-11.637622-29.031784-11.637622-10.655135 0-19.677405 3.182703-27.080649 9.561946-8.856216 7.68-13.284324 19.483676-13.284324 35.424865 0 14.543568 3.708541 25.683027 11.139459 33.418378 7.430919 7.721514 17.172757 11.596108 29.225514 11.596108z m0-12.011243c-7.292541 0-13.353514-2.739892-18.155243-8.219676-4.815568-5.493622-7.223351-13.740973-7.223352-24.769729s2.407784-19.276108 7.223352-24.728216a23.178378 23.178378 0 0 1 18.155243-8.192c7.195676 0 13.201297 2.739892 18.044541 8.219675 4.843243 5.493622 7.251027 13.561081 7.251027 24.216216 0 11.291676-2.407784 19.691243-7.209514 25.212541a22.998486 22.998486 0 0 1-18.086054 8.261189zM1210.810811 318.27027l17.435675-66.241729 3.321082 14.668108 13.699459 51.573621h15.16627l26.914595-86.112865h-14.197622l-14.751135 49.788541-4.940108 16.619243-4.28973-16.467027-12.910702-49.940757h-15.000217l-13.699459 50.438919-4.455784 17.753946-5.12-18.487351-13.699459-49.705514h-15.083244L1195.561514 318.27027H1210.810811z m99.217297 0v-47.020973c0-11.028757 2.255568-18.515027 6.780541-22.458811a23.648865 23.648865 0 0 1 16.093405-5.922594c3.874595 0 7.278703 0.871784 10.170811 2.629189 2.892108 1.757405 4.912432 4.109838 6.047135 7.057297 1.134703 2.947459 1.702054 7.389405 1.702054 13.339676V318.27027h14.585081v-52.943567c0-6.752865-0.276757-11.485405-0.802594-14.197622-0.871784-4.151351-2.380108-7.749189-4.538811-10.779676-2.172541-3.030486-5.424432-5.465946-9.769514-7.334054a35.950703 35.950703 0 0 0-14.322162-2.795243c-11.942054 0-21.075027 4.732541-27.398919 14.183784v-12.246487h-13.145946V318.27027h14.598919z m87.87027 0v-118.867027h-14.585081V318.27027h14.598919z m53.414054 1.937298c7.527784 0 14.460541-1.743568 20.812109-5.258379a35.286486 35.286486 0 0 0 14.515891-14.806486c3.321081-6.351568 4.981622-15.055568 4.981622-26.153514 0-13.671784-3.750054-24.38227-11.264-32.131459-7.513946-7.763027-17.200432-11.637622-29.031784-11.637622-10.655135 0-19.677405 3.182703-27.080648 9.561946-8.856216 7.68-13.298162 19.483676-13.298163 35.424865 0 14.543568 3.708541 25.683027 11.153298 33.418378 7.430919 7.721514 17.158919 11.596108 29.225513 11.596108z m0-11.997406c-7.278703 0-13.339676-2.739892-18.155243-8.219676-4.80173-5.493622-7.209514-13.740973-7.209513-24.769729s2.407784-19.276108 7.209513-24.728216a23.178378 23.178378 0 0 1 18.169081-8.192c7.195676 0 13.201297 2.739892 18.044541 8.219675 4.843243 5.493622 7.251027 13.561081 7.251027 24.216216 0 11.291676-2.407784 19.691243-7.209514 25.212541a22.998486 22.998486 0 0 1-18.086054 8.261189z m77.754811 12.011243a45.111351 45.111351 0 0 0 16.093406-2.836756c4.995459-1.895784 10.198486-5.147676 15.609081-9.741838 0.428973 4.054486 1.397622 7.610811 2.905946 10.627459h15.249297a32.477405 32.477405 0 0 1-3.680865-10.336865c-0.622703-3.597838-0.940973-12.177297-0.940973-25.738378v-19.469838c0-6.476108-0.235243-10.973405-0.719567-13.450378a22.956973 22.956973 0 0 0-4.538811-9.935568c-2.172541-2.629189-5.535135-4.80173-10.143135-6.531459-4.594162-1.72973-10.572108-2.587676-17.92-2.587676-7.403243 0-13.920865 1.010162-19.539027 3.044324-5.618162 2.020324-9.92173 4.912432-12.896865 8.662487-2.961297 3.763892-5.106162 8.690162-6.393081 14.806486l14.252973 1.937298c1.577514-6.102486 3.999135-10.364541 7.264864-12.758487 3.279568-2.407784 8.344216-3.611676 15.207784-3.611675 7.347892 0 12.883027 1.646703 16.619244 4.940108 2.767568 2.435459 4.137514 6.628324 4.137513 12.564756l-0.083027 3.819244c-5.562811 1.937297-14.252973 3.625514-26.015135 5.023135-5.798054 0.691892-10.115459 1.439135-12.979892 2.186378a35.452541 35.452541 0 0 0-10.516757 4.787892 23.828757 23.828757 0 0 0-7.527784 8.38573c-1.923459 3.487135-2.87827 7.334054-2.87827 11.554594 0 7.195676 2.532324 13.104432 7.610811 17.712433 5.092324 4.635676 12.357189 6.946595 21.82227 6.946594z m3.487135-11.443891c-5.673514 0-9.990919-1.286919-12.938378-3.874595a12.426378 12.426378 0 0 1-4.428108-9.741838 12.454054 12.454054 0 0 1 7.790703-11.679135c2.490811-1.079351 6.739027-2.048 12.73081-2.905946 10.599784-1.522162 18.542703-3.362595 23.842595-5.521297v5.355243c0 6.434595-0.788757 11.291676-2.352432 14.585081-2.048 4.275892-5.258378 7.638486-9.644973 10.101622a30.097297 30.097297 0 0 1-15.000217 3.680865z m92.007784 11.443891c10.599784 0 18.62573-4.275892 24.077838-12.813837V318.27027h13.547243v-118.867027h-14.529729v42.648216a28.713514 28.713514 0 0 0-23.759568-11.831351 34.456216 34.456216 0 0 0-19.206919 5.590487c-5.728865 3.736216-10.018595 9.091459-12.883027 16.093405a61.218595 61.218595 0 0 0-4.28973 23.385946c0 8.814703 1.577514 16.605405 4.732541 23.399784 3.168865 6.780541 7.610811 12.066595 13.381189 15.844324 5.756541 3.791568 12.066595 5.673514 18.930162 5.673514z m1.383784-12.011243c-6.323892 0-11.817514-2.726054-16.467027-8.178162-4.649514-5.465946-6.97427-13.699459-6.97427-24.728216 0-11.416216 2.172541-19.760432 6.531459-25.060325 4.345081-5.299892 9.769514-7.942919 16.25946-7.942918 6.642162 0 12.246486 2.75373 16.785297 8.261189 4.538811 5.521297 6.808216 14.169946 6.808216 25.945946 0 10.710486-2.227892 18.681081-6.697513 23.884108-4.455784 5.216865-9.866378 7.818378-16.245622 7.818378z m131.957622 12.011243c7.513946 0 14.446703-1.757405 20.79827-5.272216a35.286486 35.286486 0 0 0 14.52973-14.806486c3.321081-6.351568 4.981622-15.055568 4.981621-26.153514 0-13.671784-3.763892-24.38227-11.277838-32.131459-7.513946-7.763027-17.186595-11.637622-29.031783-11.637622-10.655135 0-19.677405 3.182703-27.080649 9.561946-8.856216 7.68-13.284324 19.483676-13.284324 35.424865 0 14.543568 3.708541 25.683027 11.139459 33.418378 7.430919 7.721514 17.172757 11.596108 29.225514 11.596108z m0-12.011243c-7.292541 0-13.339676-2.739892-18.155244-8.219676-4.815568-5.493622-7.223351-13.740973-7.223351-24.769729s2.407784-19.276108 7.223351-24.728216a23.178378 23.178378 0 0 1 18.155244-8.192c7.195676 0 13.201297 2.739892 18.04454 8.219675 4.843243 5.493622 7.251027 13.561081 7.251027 24.216216 0 11.291676-2.393946 19.691243-7.209513 25.212541a22.998486 22.998486 0 0 1-18.086054 8.261189z m67.846918 10.060108v-47.020973c0-11.028757 2.269405-18.515027 6.780541-22.458811a23.648865 23.648865 0 0 1 16.093405-5.922594c3.888432 0 7.278703 0.871784 10.170811 2.629189 2.905946 1.757405 4.912432 4.109838 6.047135 7.057297 1.134703 2.947459 1.702054 7.389405 1.702054 13.339676V318.27027h14.585082v-52.943567c0-6.752865-0.276757-11.485405-0.802595-14.197622-0.871784-4.151351-2.380108-7.749189-4.538811-10.779676-2.172541-3.030486-5.424432-5.465946-9.769513-7.334054a35.950703 35.950703 0 0 0-14.322163-2.795243c-11.942054 0-21.075027 4.732541-27.398918 14.183784v-12.246487h-13.145946V318.27027h14.598918z m138.544433 1.134703c3.238054 0 6.918919-0.428973 11.028757-1.300757l-2.11719-12.883027a47.463784 47.463784 0 0 1-6.406918 0.553514 9.714162 9.714162 0 0 1-4.981622-1.051676 6.088649 6.088649 0 0 1-2.518487-2.836757c-0.512-1.190054-0.761081-3.860757-0.761081-8.025946v-50.342054h14.668108v-11.347027h-14.668108v-30.083459l-14.515892 8.745513v21.324108h-10.696648v11.347027h10.696648v49.53946c0 8.773189 0.595027 14.515892 1.785082 17.241946 1.190054 2.726054 3.238054 4.92627 6.157837 6.600648s7.029622 2.518486 12.315676 2.518487z m33.625946-1.134703v-47.104c0-6.766703 0.816432-12.052757 2.435459-15.899675 1.619027-3.833081 4.345081-6.877405 8.150487-9.119136a23.662703 23.662703 0 0 1 12.204973-3.362594c5.784216 0 10.253838 1.660541 13.422702 4.981621 3.155027 3.321081 4.732541 8.634811 4.732541 15.94119V318.27027h14.598919v-54.562594c0-8.441081-1.010162-14.875676-3.044324-19.303784a22.140541 22.140541 0 0 0-10.101622-10.419892c-4.704865-2.504649-10.24-3.763892-16.605405-3.763892-10.378378 0-18.985514 3.943784-25.79373 11.831351V199.403243h-14.585081V318.27027h14.585081z m109.775567 1.937298c9.990919 0 18.210595-2.421622 24.631352-7.292541 6.448432-4.857081 10.848865-11.692973 13.228973-20.507676l-15.083243-1.868108c-2.214054 6.157838-5.216865 10.655135-8.994595 13.464216-3.791568 2.809081-8.358054 4.206703-13.69946 4.206703-7.195676 0-13.201297-2.504649-18.003027-7.527784-4.815568-5.036973-7.48627-12.274162-8.025946-21.725405h64.207568c0.055351-1.743568 0.083027-3.044324 0.083027-3.90227 0-14.211459-3.639351-25.240216-10.931892-33.072433-7.306378-7.846054-16.716108-11.762162-28.229189-11.762162-11.900541 0-21.559351 3.999135-29.031784 11.997406-7.458595 7.99827-11.180973 19.234595-11.180973 33.72281 0 14.003892 3.680865 24.880432 11.070271 32.64346 7.375568 7.749189 17.366486 11.623784 29.958918 11.623784z m22.943136-53.261838h-48.086487c0.484324-7.513946 3.016649-13.519568 7.583135-17.989189 4.566486-4.497297 10.198486-6.739027 16.909838-6.739027 7.403243 0 13.422703 2.809081 18.072216 8.441081 3.044324 3.611676 4.870919 9.049946 5.521298 16.287135zM993.072432 774.918919l32.629622-90.001297h124.263784L1184.615784 774.918919h44.806919l-121.634595-297.167568h-42.343784L951.296 774.918919h41.762595z m144.729946-122.022054h-100.739459l32.629622-87.178379a378.810811 378.810811 0 0 0 16.010378-56.735135c4.594162 16.06573 11.623784 36.614919 21.075027 61.606054l31.024432 82.30746z m154.859244 204.523243v-104.793946a74.544432 74.544432 0 0 0 23.814919 19.456c9.658811 5.133838 20.576865 7.707676 32.740324 7.707676 16.619243 0 32.463568-4.704865 47.532973-14.100757 15.069405-9.382054 26.554811-22.901622 34.456216-40.544865 7.915243-17.629405 11.859027-37.459027 11.859027-59.488865 0-20.535351-3.584-39.424-10.738162-56.652108-7.168-17.228108-17.767784-30.581622-31.827027-40.032865-14.059243-9.451243-30.263351-14.183784-48.653838-14.183783-14.045405 0-26.015135 2.739892-35.867676 8.205837-9.866378 5.479784-18.722595 13.685622-26.568648 24.631352v-27.980108h-33.238487v297.776432h36.490379z m54.119783-107.630703c-15.941189 0-29.529946-6.628324-40.738594-19.871135s-16.826811-33.708973-16.826811-61.412324 5.977946-48.819892 17.933838-63.349622c11.96973-14.52973 25.710703-21.794595 41.250594-21.794594 15.67827 0 29.156324 6.822054 40.448 20.48 11.277838 13.644108 16.923676 34.179459 16.923676 61.619892 0 28.782703-5.784216 50.037622-17.338811 63.750919-11.554595 13.713297-25.433946 20.576865-41.651892 20.576864z m176.764541 107.630703v-104.793946a74.544432 74.544432 0 0 0 23.801081 19.456c9.672649 5.133838 20.590703 7.707676 32.754162 7.707676 16.605405 0 32.463568-4.704865 47.532973-14.100757 15.055568-9.382054 26.554811-22.901622 34.456216-40.544865 7.901405-17.629405 11.859027-37.459027 11.859027-59.488865 0-20.535351-3.584-39.424-10.752-56.652108-7.154162-17.228108-17.767784-30.581622-31.827027-40.032865-14.045405-9.451243-30.263351-14.183784-48.64-14.183783-14.059243 0-26.015135 2.739892-35.881513 8.205837-9.866378 5.479784-18.708757 13.685622-26.554811 24.631352v-27.980108h-33.238486v297.776432h36.490378z m54.105946-107.630703c-15.941189 0-29.516108-6.628324-40.738595-19.871135-11.208649-13.242811-16.812973-33.708973-16.812973-61.412324s5.977946-48.819892 17.933838-63.349622c11.955892-14.52973 25.710703-21.794595 41.236757-21.794594 15.692108 0 29.170162 6.822054 40.448 20.48 11.291676 13.644108 16.923676 34.179459 16.923676 61.619892 0 28.782703-5.770378 50.037622-17.324973 63.750919-11.554595 13.713297-25.433946 20.576865-41.651892 20.576864z m373.593946 30.194163c21.213405 0 40.295784-3.874595 57.260973-11.65146 16.965189-7.776865 29.972757-18.653405 39.022703-32.629622 9.049946-13.990054 13.574919-28.893405 13.574918-44.696216 0-15.955027-4.123676-30.028108-12.357189-42.274594-8.247351-12.218811-21.019676-22.320432-38.316973-30.304865-11.900541-5.396757-33.819676-11.720649-65.771243-18.957838-31.965405-7.223351-51.725838-14.280649-59.295135-21.171892-7.707676-6.891243-11.554595-15.67827-11.554595-26.347243 0-12.301838 5.43827-22.804757 16.328649-31.522595 10.862703-8.717838 28.201514-13.076757 51.988757-13.076757 22.832432 0 40.102054 4.80173 51.781189 14.391352 11.692973 9.589622 18.542703 23.787243 20.576865 42.565189l37.708108-2.836757c-0.691892-17.435676-5.535135-33.044757-14.598919-46.827243-9.049946-13.782486-22.002162-24.216216-38.815135-31.315027-16.826811-7.084973-36.255135-10.641297-58.284973-10.641297-19.995676 0-38.164757 3.376432-54.521081 10.143135-16.356324 6.752865-28.782703 16.646919-37.292973 29.696-8.524108 13.035243-12.772324 27.052973-12.772325 42.067027 0 13.63027 3.473297 25.973622 10.43373 36.974703 6.960432 11.014919 17.532541 20.244757 31.730162 27.675675 10.931892 5.811892 30.069622 11.997405 57.357838 18.542703 27.302054 6.559135 44.931459 11.388541 52.902054 14.502054 12.440216 4.718703 21.351784 10.572108 26.762379 17.532541 5.396757 6.960432 8.108973 15.097081 8.108973 24.423783 0 9.188324-2.809081 17.670919-8.413406 25.433946-5.604324 7.776865-14.156108 13.893189-25.641513 18.348973-11.485405 4.455784-24.728216 6.683676-39.728433 6.683676-16.882162 0-32.103784-2.933622-45.609513-8.814703-13.50573-5.881081-23.482811-13.574919-29.88973-23.109189-6.420757-9.520432-10.516757-21.725405-12.274162-36.587243l-37.085406 3.251892c0.539676 19.857297 5.977946 37.666595 16.314811 53.414054 10.336865 15.733622 24.589838 27.537297 42.758919 35.369513 18.182919 7.832216 40.710919 11.762162 67.611676 11.762162z m216.285405-2.214054c8.108973 0 17.297297-1.093189 27.564973-3.251892l-5.272216-32.242163a118.687135 118.687135 0 0 1-16.010378 1.425298c-5.396757 0-9.561946-0.871784-12.467892-2.629189a15.193946 15.193946 0 0 1-6.282379-7.098811c-1.286919-2.975135-1.937297-9.658811-1.937297-20.064865v-125.882811h36.697946v-28.367567h-36.684108v-75.208649l-36.282811 21.891459v53.303352h-26.762378v28.381405h26.762378v123.848649c0 21.891459 1.480649 36.255135 4.455784 43.077189 2.975135 6.822054 8.108973 12.329514 15.401513 16.522378 7.292541 4.192865 17.574054 6.282378 30.816865 6.282379z m145.338811 2.020324c18.777946 0 36.116757-4.400432 51.988757-13.18746a88.243892 88.243892 0 0 0 36.282811-36.98854c8.302703-15.872 12.454054-37.666595 12.454054-65.369946 0-34.179459-9.382054-60.983351-28.16-80.370162-18.791784-19.400649-42.980324-29.087135-72.565622-29.087135-26.624 0-49.193514 7.970595-67.70854 23.911783-22.168216 19.193081-33.238486 48.709189-33.238487 88.589838 0 36.352 9.285189 64.179892 27.869405 83.511352 18.584216 19.317622 42.938811 28.99027 73.063784 28.99027z m0-30.000433c-18.252108 0-33.376865-6.863568-45.415784-20.576864-12.025081-13.713297-18.030703-34.359351-18.030702-61.924325 0-27.578811 6.005622-48.183351 18.030702-61.827459 12.038919-13.644108 27.163676-20.48 45.415784-20.48 17.961514 0 33.003243 6.863568 45.097514 20.576865 12.09427 13.713297 18.127568 33.888865 18.127567 60.512864 0 28.229189-6.005622 49.262703-18.030703 63.031352-12.025081 13.796324-27.094486 20.687568-45.194378 20.687567zM2492.457514 774.918919v-112.709189c0-15.401514 2.034162-29.585297 6.088648-42.565189 2.698378-8.51027 7.223351-15.16627 13.574919-19.968 6.351568-4.787892 13.519568-7.195676 21.490162-7.195676 8.911568 0 17.836973 2.629189 26.748541 7.915243l12.578594-33.861189c-12.703135-7.832216-25.212541-11.762162-37.50054-11.762162-8.524108 0-16.328649 2.449297-23.413622 7.306378-7.098811 4.870919-14.834162 14.944865-23.219892 30.208v-32.643459h-32.837189V774.918919h36.490379z m192.567351 4.870919c25.004973 0 45.540324-6.088649 61.619892-18.252108 16.079568-12.163459 27.094486-29.253189 33.044757-51.283027l-37.708109-4.663352c-5.535135 15.415351-13.035243 26.624-22.500324 33.653622-9.451243 7.029622-20.867459 10.544432-34.248649 10.544432-17.975351 0-32.975568-6.296216-45.000648-18.860973-12.038919-12.564757-18.722595-30.678486-20.064865-54.313513h160.532757c0.138378-4.331243 0.207568-7.569297 0.207567-9.741838 0-35.535568-9.132973-63.100541-27.371243-82.694919-18.23827-19.594378-41.748757-29.391568-70.531459-29.391567-29.737514 0-53.926054 9.990919-72.565622 30.000432-18.653405 19.995676-27.980108 48.100324-27.980108 84.327784 0 34.995892 9.229838 62.187243 27.675675 81.587892 18.445838 19.372973 43.409297 29.087135 74.890379 29.087135z m57.371676-133.175352h-120.209298c1.21773-18.791784 7.541622-33.792 18.957838-45.000648 11.416216-11.222486 25.503135-16.826811 42.260757-16.826811 18.515027 0 33.584432 7.029622 45.208216 21.075027 7.555459 9.049946 12.149622 22.638703 13.782487 40.752432z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
            <path
              d="M2878.27027 0c91.703351 0 166.054054 74.350703 166.054054 166.054054v691.891892c0 91.703351-74.350703 166.054054-166.054054 166.054054H166.054054C74.350703 1024 0 949.649297 0 857.945946V166.054054C0 74.350703 74.350703 0 166.054054 0h2712.216216z m0 13.837838H166.054054C83.317622 13.837838 16.010378 79.844324 13.893189 162.068757L13.837838 166.054054v691.891892c0 82.736432 66.006486 150.043676 148.230919 152.160865L166.054054 1010.162162h2712.216216c82.736432 0 150.043676-66.006486 152.160865-148.230919L3030.486486 857.945946V166.054054c0-82.736432-66.006486-150.043676-148.230918-152.160865L2878.27027 13.837838z"
              fill="''' +
            getColor(1, color, colors, '#333333') +
            '''"
            />
            <path
              d="M675.00973 575.833946c15.955027 22.555676 34.234811 37.140757 54.853189 43.755243-8.953081 27.620324-23.150703 56.403027-42.592865 86.348108-29.958919 45.111351-59.516541 67.680865-88.70054 67.680865-10.876541 0-27.025297-3.694703-48.418595-11.07027-19.843459-7.403243-37.154595-11.097946-51.933405-11.097946s-31.107459 3.888432-49.013622 11.665297c-18.667243 7.403243-34.041081 11.097946-46.08 11.097946-35.00973 0-69.43827-29.765189-103.285622-89.28173C266.004757 626.203676 249.081081 568.430703 249.081081 511.640216c0-52.500757 12.841514-95.481081 38.510703-128.940973 26.444108-33.459892 59.115243-50.176 98.013405-50.176 8.565622 0 18.099892 1.065514 28.602811 3.210379 10.502919 2.131027 21.393297 6.116324 32.657297 11.955892 12.066595 6.614486 22.002162 11.180973 29.765189 13.699459 7.776865 2.546162 13.810162 3.805405 18.086055 3.805405 5.064649 0 12.841514-1.162378 23.344432-3.500973 10.502919-2.338595 21.005838-6.614486 31.508757-12.827675 11.277838-6.227027 21.005838-10.904216 29.170162-14.01773a69.964108 69.964108 0 0 1 25.088-4.663351c27.232865 0 51.739676 7.389405 73.520432 22.168216 11.665297 7.790703 23.524324 19.26227 35.590919 34.42854-17.892324 15.55373-30.927568 29.170162-39.091892 40.849298-15.16627 21.780757-22.749405 45.512649-22.749405 71.181838 0 28.395243 7.970595 54.064432 23.911784 77.021405zM557.734054 303.353081c-13.616432 12.827676-26.056649 21.199568-37.334486 25.088-3.90227 1.162378-8.856216 2.227892-14.889514 3.210378-6.019459 0.968649-12.924541 1.840432-20.701405 2.62919 0.387459-34.234811 9.326703-63.792432 26.845405-88.700541 17.491027-24.89427 46.27373-42.011676 86.348108-51.338378 0.774919 3.874595 1.356108 6.614486 1.743568 8.164324v6.420757c0 14.003892-3.321081 29.751351-9.92173 47.256216-7.001946 17.117405-17.698595 32.878703-32.089946 47.270054z"
              fill="''' +
            getColor(2, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_a_google_pc_2_x:
        svgXml = '''
          <svg viewBox="0 0 3044 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M1020.443676 318.27027c7.195676 0 13.561081-0.678054 19.096216-2.020324 5.535135-1.356108 10.267676-3.348757 14.183784-5.964108 3.929946-2.629189 7.527784-6.227027 10.835027-10.793514 3.293405-4.566486 5.991784-10.336865 8.108973-17.297297 2.103351-6.97427 3.155027-14.972541 3.155027-24.008649 0-10.585946-1.549838-20.009514-4.663352-28.256864a48.363243 48.363243 0 0 0-14.059243-20.313946 40.268108 40.268108 0 0 0-17.435676-8.510271c-4.870919-1.134703-11.914378-1.702054-21.171891-1.702054h-40.932325V318.27027h42.897298z m-1.785081-14.031567H993.28v-90.803892h24.977297c9.354378 0 16.134919 0.802595 20.341622 2.435459 5.853405 2.269405 10.793514 6.739027 14.889513 13.422703 4.082162 6.669838 6.116324 16.217946 6.116325 28.644324 0 8.994595-1.037838 16.605405-3.113514 22.91546-2.075676 6.296216-4.981622 11.305514-8.717838 15.041729-2.656865 2.643027-6.199351 4.704865-10.655135 6.157838-4.469622 1.466811-10.613622 2.186378-18.459675 2.186379z m107.741405 15.982702c7.513946 0 14.446703-1.757405 20.79827-5.272216a35.286486 35.286486 0 0 0 14.515892-14.806486c3.321081-6.351568 4.981622-15.055568 4.981622-26.153514 0-13.671784-3.750054-24.38227-11.264-32.131459-7.513946-7.763027-17.186595-11.637622-29.031784-11.637622-10.655135 0-19.677405 3.182703-27.080649 9.561946-8.856216 7.68-13.284324 19.483676-13.284324 35.424865 0 14.543568 3.708541 25.683027 11.139459 33.418378 7.430919 7.721514 17.172757 11.596108 29.225514 11.596108z m0-12.011243c-7.292541 0-13.353514-2.739892-18.155243-8.219676-4.815568-5.493622-7.223351-13.740973-7.223352-24.769729s2.407784-19.276108 7.223352-24.728216a23.178378 23.178378 0 0 1 18.155243-8.192c7.195676 0 13.201297 2.739892 18.044541 8.219675 4.843243 5.493622 7.251027 13.561081 7.251027 24.216216 0 11.291676-2.407784 19.691243-7.209514 25.212541a22.998486 22.998486 0 0 1-18.086054 8.261189zM1210.810811 318.27027l17.435675-66.241729 3.321082 14.668108 13.699459 51.573621h15.16627l26.914595-86.112865h-14.197622l-14.751135 49.788541-4.940108 16.619243-4.28973-16.467027-12.910702-49.940757h-15.000217l-13.699459 50.438919-4.455784 17.753946-5.12-18.487351-13.699459-49.705514h-15.083244L1195.561514 318.27027H1210.810811z m99.217297 0v-47.020973c0-11.028757 2.255568-18.515027 6.780541-22.458811a23.648865 23.648865 0 0 1 16.093405-5.922594c3.874595 0 7.278703 0.871784 10.170811 2.629189 2.892108 1.757405 4.912432 4.109838 6.047135 7.057297 1.134703 2.947459 1.702054 7.389405 1.702054 13.339676V318.27027h14.585081v-52.943567c0-6.752865-0.276757-11.485405-0.802594-14.197622-0.871784-4.151351-2.380108-7.749189-4.538811-10.779676-2.172541-3.030486-5.424432-5.465946-9.769514-7.334054a35.950703 35.950703 0 0 0-14.322162-2.795243c-11.942054 0-21.075027 4.732541-27.398919 14.183784v-12.246487h-13.145946V318.27027h14.598919z m87.87027 0v-118.867027h-14.585081V318.27027h14.598919z m53.414054 1.937298c7.527784 0 14.460541-1.743568 20.812109-5.258379a35.286486 35.286486 0 0 0 14.515891-14.806486c3.321081-6.351568 4.981622-15.055568 4.981622-26.153514 0-13.671784-3.750054-24.38227-11.264-32.131459-7.513946-7.763027-17.200432-11.637622-29.031784-11.637622-10.655135 0-19.677405 3.182703-27.080648 9.561946-8.856216 7.68-13.298162 19.483676-13.298163 35.424865 0 14.543568 3.708541 25.683027 11.153298 33.418378 7.430919 7.721514 17.158919 11.596108 29.225513 11.596108z m0-11.997406c-7.278703 0-13.339676-2.739892-18.155243-8.219676-4.80173-5.493622-7.209514-13.740973-7.209513-24.769729s2.407784-19.276108 7.209513-24.728216a23.178378 23.178378 0 0 1 18.169081-8.192c7.195676 0 13.201297 2.739892 18.044541 8.219675 4.843243 5.493622 7.251027 13.561081 7.251027 24.216216 0 11.291676-2.407784 19.691243-7.209514 25.212541a22.998486 22.998486 0 0 1-18.086054 8.261189z m77.754811 12.011243a45.111351 45.111351 0 0 0 16.093406-2.836756c4.995459-1.895784 10.198486-5.147676 15.609081-9.741838 0.428973 4.054486 1.397622 7.610811 2.905946 10.627459h15.249297a32.477405 32.477405 0 0 1-3.680865-10.336865c-0.622703-3.597838-0.940973-12.177297-0.940973-25.738378v-19.469838c0-6.476108-0.235243-10.973405-0.719567-13.450378a22.956973 22.956973 0 0 0-4.538811-9.935568c-2.172541-2.629189-5.535135-4.80173-10.143135-6.531459-4.594162-1.72973-10.572108-2.587676-17.92-2.587676-7.403243 0-13.920865 1.010162-19.539027 3.044324-5.618162 2.020324-9.92173 4.912432-12.896865 8.662487-2.961297 3.763892-5.106162 8.690162-6.393081 14.806486l14.252973 1.937298c1.577514-6.102486 3.999135-10.364541 7.264864-12.758487 3.279568-2.407784 8.344216-3.611676 15.207784-3.611675 7.347892 0 12.883027 1.646703 16.619244 4.940108 2.767568 2.435459 4.137514 6.628324 4.137513 12.564756l-0.083027 3.819244c-5.562811 1.937297-14.252973 3.625514-26.015135 5.023135-5.798054 0.691892-10.115459 1.439135-12.979892 2.186378a35.452541 35.452541 0 0 0-10.516757 4.787892 23.828757 23.828757 0 0 0-7.527784 8.38573c-1.923459 3.487135-2.87827 7.334054-2.87827 11.554594 0 7.195676 2.532324 13.104432 7.610811 17.712433 5.092324 4.635676 12.357189 6.946595 21.82227 6.946594z m3.487135-11.443891c-5.673514 0-9.990919-1.286919-12.938378-3.874595a12.426378 12.426378 0 0 1-4.428108-9.741838 12.454054 12.454054 0 0 1 7.790703-11.679135c2.490811-1.079351 6.739027-2.048 12.73081-2.905946 10.599784-1.522162 18.542703-3.362595 23.842595-5.521297v5.355243c0 6.434595-0.788757 11.291676-2.352432 14.585081-2.048 4.275892-5.258378 7.638486-9.644973 10.101622a30.097297 30.097297 0 0 1-15.000217 3.680865z m92.007784 11.443891c10.599784 0 18.62573-4.275892 24.077838-12.813837V318.27027h13.547243v-118.867027h-14.529729v42.648216a28.713514 28.713514 0 0 0-23.759568-11.831351 34.456216 34.456216 0 0 0-19.206919 5.590487c-5.728865 3.736216-10.018595 9.091459-12.883027 16.093405a61.218595 61.218595 0 0 0-4.28973 23.385946c0 8.814703 1.577514 16.605405 4.732541 23.399784 3.168865 6.780541 7.610811 12.066595 13.381189 15.844324 5.756541 3.791568 12.066595 5.673514 18.930162 5.673514z m1.383784-12.011243c-6.323892 0-11.817514-2.726054-16.467027-8.178162-4.649514-5.465946-6.97427-13.699459-6.97427-24.728216 0-11.416216 2.172541-19.760432 6.531459-25.060325 4.345081-5.299892 9.769514-7.942919 16.25946-7.942918 6.642162 0 12.246486 2.75373 16.785297 8.261189 4.538811 5.521297 6.808216 14.169946 6.808216 25.945946 0 10.710486-2.227892 18.681081-6.697513 23.884108-4.455784 5.216865-9.866378 7.818378-16.245622 7.818378z m131.957622 12.011243c7.513946 0 14.446703-1.757405 20.79827-5.272216a35.286486 35.286486 0 0 0 14.52973-14.806486c3.321081-6.351568 4.981622-15.055568 4.981621-26.153514 0-13.671784-3.763892-24.38227-11.277838-32.131459-7.513946-7.763027-17.186595-11.637622-29.031783-11.637622-10.655135 0-19.677405 3.182703-27.080649 9.561946-8.856216 7.68-13.284324 19.483676-13.284324 35.424865 0 14.543568 3.708541 25.683027 11.139459 33.418378 7.430919 7.721514 17.172757 11.596108 29.225514 11.596108z m0-12.011243c-7.292541 0-13.339676-2.739892-18.155244-8.219676-4.815568-5.493622-7.223351-13.740973-7.223351-24.769729s2.407784-19.276108 7.223351-24.728216a23.178378 23.178378 0 0 1 18.155244-8.192c7.195676 0 13.201297 2.739892 18.04454 8.219675 4.843243 5.493622 7.251027 13.561081 7.251027 24.216216 0 11.291676-2.393946 19.691243-7.209513 25.212541a22.998486 22.998486 0 0 1-18.086054 8.261189z m67.846918 10.060108v-47.020973c0-11.028757 2.269405-18.515027 6.780541-22.458811a23.648865 23.648865 0 0 1 16.093405-5.922594c3.888432 0 7.278703 0.871784 10.170811 2.629189 2.905946 1.757405 4.912432 4.109838 6.047135 7.057297 1.134703 2.947459 1.702054 7.389405 1.702054 13.339676V318.27027h14.585082v-52.943567c0-6.752865-0.276757-11.485405-0.802595-14.197622-0.871784-4.151351-2.380108-7.749189-4.538811-10.779676-2.172541-3.030486-5.424432-5.465946-9.769513-7.334054a35.950703 35.950703 0 0 0-14.322163-2.795243c-11.942054 0-21.075027 4.732541-27.398918 14.183784v-12.246487h-13.145946V318.27027h14.598918z m138.544433 1.134703c3.238054 0 6.918919-0.428973 11.028757-1.300757l-2.11719-12.883027a47.463784 47.463784 0 0 1-6.406918 0.553514 9.714162 9.714162 0 0 1-4.981622-1.051676 6.088649 6.088649 0 0 1-2.518487-2.836757c-0.512-1.190054-0.761081-3.860757-0.761081-8.025946v-50.342054h14.668108v-11.347027h-14.668108v-30.083459l-14.515892 8.745513v21.324108h-10.696648v11.347027h10.696648v49.53946c0 8.773189 0.595027 14.515892 1.785082 17.241946 1.190054 2.726054 3.238054 4.92627 6.157837 6.600648s7.029622 2.518486 12.315676 2.518487z m33.625946-1.134703v-47.104c0-6.766703 0.816432-12.052757 2.435459-15.899675 1.619027-3.833081 4.345081-6.877405 8.150487-9.119136a23.662703 23.662703 0 0 1 12.204973-3.362594c5.784216 0 10.253838 1.660541 13.422702 4.981621 3.155027 3.321081 4.732541 8.634811 4.732541 15.94119V318.27027h14.598919v-54.562594c0-8.441081-1.010162-14.875676-3.044324-19.303784a22.140541 22.140541 0 0 0-10.101622-10.419892c-4.704865-2.504649-10.24-3.763892-16.605405-3.763892-10.378378 0-18.985514 3.943784-25.79373 11.831351V199.403243h-14.585081V318.27027h14.585081z m109.775567 1.937298c9.990919 0 18.210595-2.421622 24.631352-7.292541 6.448432-4.857081 10.848865-11.692973 13.228973-20.507676l-15.083243-1.868108c-2.214054 6.157838-5.216865 10.655135-8.994595 13.464216-3.791568 2.809081-8.358054 4.206703-13.69946 4.206703-7.195676 0-13.201297-2.504649-18.003027-7.527784-4.815568-5.036973-7.48627-12.274162-8.025946-21.725405h64.207568c0.055351-1.743568 0.083027-3.044324 0.083027-3.90227 0-14.211459-3.639351-25.240216-10.931892-33.072433-7.306378-7.846054-16.716108-11.762162-28.229189-11.762162-11.900541 0-21.559351 3.999135-29.031784 11.997406-7.458595 7.99827-11.180973 19.234595-11.180973 33.72281 0 14.003892 3.680865 24.880432 11.070271 32.64346 7.375568 7.749189 17.366486 11.623784 29.958918 11.623784z m22.943136-53.261838h-48.086487c0.484324-7.513946 3.016649-13.519568 7.583135-17.989189 4.566486-4.497297 10.198486-6.739027 16.909838-6.739027 7.403243 0 13.422703 2.809081 18.072216 8.441081 3.044324 3.611676 4.870919 9.049946 5.521298 16.287135zM1061.777297 779.651459c20.189405 0 39.852973-3.625514 59.032217-10.87654 19.179243-7.251027 37.777297-18.072216 55.808-32.44973v-102.925838l-117.483244 0.19373v32.546595h81.546379v51.64281c-7.818378 6.932757-19.303784 13.464216-34.442379 19.580541a123.156757 123.156757 0 0 1-46.536648 9.174487 115.103135 115.103135 0 0 1-51.836541-12.108109c-16.273297-8.067459-28.658162-20.424649-37.18227-37.085405-8.51027-16.646919-12.758486-37.320649-12.758487-62.048865 0-20.064865 3.528649-38.649081 10.585946-55.808 4.165189-9.963243 10.004757-19.096216 17.504865-27.426594 7.500108-8.330378 17.366486-15.04173 29.612973-20.16173 12.232649-5.106162 26.734703-7.652324 43.506162-7.652325 14.003892 0 26.734703 2.421622 38.220108 7.278703 11.485405 4.857081 20.300108 11.319351 26.485622 19.386811 6.171676 8.081297 11.347027 19.179243 15.498378 33.307676l33.127784-9.09146c-4.80173-18.653405-11.803676-33.792-21.005838-45.388108-9.202162-11.623784-21.919135-20.659892-38.123243-27.163676-16.204108-6.503784-34.331676-9.741838-54.382703-9.741837-27.634162 0-52.03027 5.673514-73.229837 17.02054-21.171892 11.360865-37.417514 28.741189-48.70919 52.127135-11.291676 23.399784-16.937514 48.598486-16.937513 75.582271 0 27.246703 5.673514 51.891892 17.02054 73.977081 11.360865 22.071351 28.173838 38.939676 50.425081 50.604973 22.265081 11.665297 47.020973 17.504865 74.253838 17.504864z m221.239352-0.193729a98.594595 98.594595 0 0 0 48.515459-12.301838 82.362811 82.362811 0 0 0 33.875027-34.525406c7.749189-14.806486 11.623784-35.148108 11.623784-61.011027 0-31.910054-8.759351-56.915027-26.291892-75.001081-17.532541-18.11373-40.102054-27.163676-67.722378-27.163675-24.852757 0-45.913946 7.444757-63.197406 22.33427-20.687568 17.906162-31.024432 45.457297-31.024432 82.667243 0 33.930378 8.676324 59.917838 26.015135 77.948541s40.074378 27.052973 68.206703 27.052973z m0-27.993946c-17.020541 0-31.162811-6.406919-42.385298-19.206919-11.222486-12.8-16.840649-32.06227-16.840648-57.800649 0-25.738378 5.618162-44.972973 16.840648-57.703784 11.222486-12.730811 25.350919-19.096216 42.385298-19.096216 16.771459 0 30.803027 6.393081 42.094702 19.193081 11.277838 12.8 16.923676 31.633297 16.923676 56.472217 0 26.361081-5.604324 45.969297-16.840649 58.838486-11.208649 12.869189-25.28173 19.303784-42.177729 19.303784z m190.574702 27.993946a98.594595 98.594595 0 0 0 48.529298-12.301838 82.362811 82.362811 0 0 0 33.861189-34.525406c7.749189-14.806486 11.623784-35.148108 11.623784-61.011027 0-31.910054-8.759351-56.915027-26.291892-75.001081-17.532541-18.11373-40.102054-27.163676-67.722379-27.163675-24.852757 0-45.913946 7.444757-63.197405 22.33427-20.67373 17.906162-31.024432 45.457297-31.024432 82.667243 0 33.930378 8.676324 59.917838 26.015135 77.948541s40.074378 27.052973 68.206702 27.052973z m0-27.993946c-17.020541 0-31.148973-6.406919-42.385297-19.206919-11.208649-12.8-16.826811-32.06227-16.826811-57.800649 0-25.738378 5.604324-44.972973 16.826811-57.703784 11.236324-12.730811 25.350919-19.096216 42.385297-19.096216 16.771459 0 30.803027 6.393081 42.094703 19.193081 11.291676 12.8 16.923676 31.633297 16.923676 56.472217 0 26.361081-5.604324 45.969297-16.826811 58.838486-11.236324 12.869189-25.295568 19.303784-42.205405 19.303784z m182.244325 105.001513c20.189405 0 37.18227-3.791568 50.992432-11.347027 13.810162-7.583135 23.897946-17.892324 30.277189-30.941405 6.365405-13.049081 9.548108-35.217297 9.548108-66.504649v-173.664865h-31.411891v24.216217c-15.373838-19.179243-34.926703-28.768865-58.644757-28.768865-17.781622 0-33.266162 4.428108-46.439784 13.242811-13.187459 8.828541-23.247568 21.351784-30.166487 37.555891-6.946595 16.204108-10.419892 33.902703-10.419891 53.068109 0 27.883243 7.569297 51.781189 22.694054 71.707675 15.152432 19.926486 36.531892 29.88973 64.152216 29.88973 22.195892 0 40.738595-8.759351 55.628108-26.291892 0.110703 22.195892-0.70573 36.767135-2.476973 43.699892-3.016649 11.347027-8.828541 20.175568-17.394162 26.485622-8.579459 6.310054-20.756757 9.451243-36.531892 9.451243-14.612757 0-26.153514-3.141189-34.608432-9.451243-6.310054-4.663351-10.156973-12.108108-11.540757-22.320433l-33.113946-4.92627c-0.498162 21.69773 6.628324 37.929514 21.379459 48.709189 14.764973 10.793514 34.124108 16.19027 58.091244 16.19027z m3.791567-109.734054c-15.775135 0-28.879568-6.060973-39.354811-18.169081-10.461405-12.108108-15.705946-31.342703-15.705946-57.703784 0-24.216216 5.299892-42.468324 15.899676-54.770162 10.599784-12.288 23.455135-18.445838 38.59373-18.445838 15.387676 0 28.533622 6.254703 39.437838 18.736433 10.918054 12.48173 16.370162 31.024432 16.370162 55.628108 0 25.724541-5.299892 44.613189-15.885838 56.652108-10.599784 12.038919-23.718054 18.072216-39.354811 18.072216zM1806.502054 774.918919V497.567135h-34.041081V774.918919h34.041081z m112.252541 4.538811c23.330595 0 42.509838-5.673514 57.510054-17.020541 15.014054-11.347027 25.295568-27.315892 30.84454-47.878919l-35.189621-4.345081c-5.175351 14.391351-12.177297 24.852757-21.005838 31.411892s-19.483676 9.824865-31.965406 9.824865c-16.771459 0-30.775351-5.853405-41.997838-17.574054-11.236324-11.734486-17.477189-28.644324-18.736432-50.715676h149.836108c0.138378-4.040649 0.19373-7.057297 0.19373-9.077621 0-33.169297-8.51027-58.907676-25.544649-77.18746-17.020541-18.293622-38.967351-27.440432-65.840432-27.440432-27.744865 0-50.314378 9.340541-67.722379 28.007783s-26.112 44.903784-26.112 78.695784c0 32.671135 8.607135 58.04973 25.821406 76.149622 17.228108 18.099892 40.517189 27.149838 69.908757 27.149838z m53.552432-124.29146h-112.197189c1.134703-17.532541 7.029622-31.536432 17.684757-41.997838 10.655135-10.475243 23.801081-15.705946 39.437837-15.705946 17.297297 0 31.356541 6.559135 42.205406 19.677406 7.057297 8.441081 11.347027 21.116541 12.869189 38.026378zM2148.739459 774.918919v-112.750703h71.140325c39.23027 0 66.352432-8.164324 81.366486-24.492973 15.000216-16.342486 22.500324-36.310486 22.500325-59.890162 0-13.754811-2.795243-26.361081-8.413406-37.832649-5.618162-11.485405-13.021405-20.410811-22.223567-26.776216-9.216-6.365405-20.618378-10.696649-34.248649-12.966054-9.714162-1.757405-23.773405-2.643027-42.191568-2.643027h-104.614054V774.918919h36.697946z m71.721514-145.491027h-71.707676v-99.13427h70.946595c16.646919 0 28.063135 0.83027 34.234811 2.463135a41.126054 41.126054 0 0 1 23.178378 16.370162c5.867243 8.261189 8.800865 18.182919 8.800865 29.792865 0 16.010378-4.981622 28.436757-14.944865 37.265297-9.963243 8.828541-26.803892 13.242811-50.508108 13.242811zM2374.517622 774.918919V497.567135h-34.041081V774.918919h34.041081z m85.005837 4.538811c13.381189 0 25.890595-2.214054 37.555892-6.614487 11.665297-4.428108 23.801081-11.983568 36.42119-22.707892 1.010162 9.465081 3.279568 17.712432 6.808216 24.783568h35.563243a75.776 75.776 0 0 1-8.593297-24.119351c-1.452973-8.38573-2.186378-28.409081-2.186379-60.070054v-45.401946c0-15.138595-0.553514-25.6-1.702054-31.411892-2.020324-9.326703-5.535135-17.062054-10.585946-23.178379-5.050811-6.116324-12.938378-11.180973-23.662702-15.221621-10.710486-4.040649-24.645189-6.060973-41.790271-6.060973-17.297297 0-32.491243 2.36627-45.609513 7.098811-13.11827 4.732541-23.136865 11.485405-30.08346 20.244756-6.918919 8.759351-11.900541 20.272432-14.944864 34.525406l33.307675 4.53881c3.653189-14.252973 9.299027-24.188541 16.923676-29.792864 7.638486-5.618162 19.456-8.427243 35.480216-8.427244 17.158919 0 30.083459 3.846919 38.773622 11.540757 6.434595 5.673514 9.658811 15.456865 9.658811 29.336216 0 1.245405-0.069189 4.220541-0.19373 8.883892-12.99373 4.538811-33.238486 8.441081-60.73427 11.734487-13.491892 1.632865-23.579676 3.334919-30.263352 5.106162a82.736432 82.736432 0 0 0-24.492973 11.167135 55.600432 55.600432 0 0 0-17.60173 19.580541 54.97773 54.97773 0 0 0-6.711351 26.956108c0 16.771459 5.922595 30.553946 17.781622 41.333621 11.845189 10.793514 28.810378 16.19027 50.881729 16.190271z m8.136649-26.679352c-13.242811 0-23.302919-3.016649-30.166486-9.077621a29.004108 29.004108 0 0 1-10.30919-22.694054c0-5.936432 1.563676-11.333189 4.718703-16.190271a29.612973 29.612973 0 0 1 13.436541-11.07027c5.811892-2.518486 15.705946-4.787892 29.709838-6.794378 24.714378-3.542486 43.257081-7.832216 55.628108-12.869189v12.481729c0 15.014054-1.840432 26.361081-5.493622 34.054919-4.80173 9.963243-12.315676 17.823135-22.514162 23.552-10.226162 5.742703-21.891459 8.607135-35.00973 8.607135z m145.740108 103.686919c10.848865 0 20.189405-2.629189 28.007784-7.859892 7.818378-5.230703 14.751135-13.464216 20.812108-24.686702 4.538811-8.330378 10.904216-23.524324 19.096216-45.595676l76.440217-204.329513h-34.041082l-42.952648 117.109621a458.184649 458.184649 0 0 0-14.003892 45.789406 516.441946 516.441946 0 0 0-14.571243-46.536649l-41.804108-116.362378h-36.711784l76.246486 201.299027c-1.383784 3.667027-2.393946 6.434595-3.030486 8.330378-4.787892 13.491892-8.261189 21.946811-10.406054 25.350919-2.905946 4.538811-6.614486 8.067459-11.153298 10.599784-4.538811 2.518486-10.599784 3.77773-18.169081 3.777729-5.535135 0-12.038919-1.010162-19.483675-3.030486l3.777729 31.965405c8.081297 2.781405 15.387676 4.179027 21.946811 4.179027z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
            <path
              d="M2878.27027 0c91.703351 0 166.054054 74.350703 166.054054 166.054054v691.891892c0 91.703351-74.350703 166.054054-166.054054 166.054054H166.054054C74.350703 1024 0 949.649297 0 857.945946V166.054054C0 74.350703 74.350703 0 166.054054 0h2712.216216z m0 13.837838H166.054054C83.317622 13.837838 16.010378 79.844324 13.893189 162.068757L13.837838 166.054054v691.891892c0 82.736432 66.006486 150.043676 148.230919 152.160865L166.054054 1010.162162h2712.216216c82.736432 0 150.043676-66.006486 152.160865-148.230919L3030.486486 857.945946V166.054054c0-82.736432-66.006486-150.043676-148.230918-152.160865L2878.27027 13.837838z"
              fill="''' +
            getColor(1, color, colors, '#333333') +
            '''"
            />
            <path
              d="M605.903568 486.261622l-262.503784-263.23719 333.990054 191.737082-71.48627 71.48627zM274.902486 207.567568C259.417946 215.648865 249.081081 230.4 249.081081 249.551568v524.896864c0 19.151568 10.350703 33.902703 25.807568 41.984l305.207351-304.487783L274.888649 207.567568z m505.73146 268.329513l-70.060973-40.544865-78.14227 76.703135 78.14227 76.716973 71.48627-40.544865c21.407135-17.020541 21.407135-55.323676-1.425297-72.330378z m-437.234162 325.189189l333.990054-191.737081-71.48627-71.472432-262.503784 263.209513z"
              fill="''' +
            getColor(2, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_a_1_pc:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M230.4 0h563.2v691.4432a25.6 25.6 0 0 1-9.9328 20.2496l-256 198.0672a25.6 25.6 0 0 1-31.3344 0l-256-198.0672A25.6 25.6 0 0 1 230.4 691.4432V0z"
              fill="''' +
            getColor(0, color, colors, '#F35555') +
            '''"
            />
            <path
              d="M565.504 537.6V234.0352h-44.6208c-18.9952 24.4992-46.8096 40.6912-83.4304 48.5632v35.4432h7.5008c17.4976 0 28.7744 1.216 33.8432 3.648 5.056 2.432 8.1536 6.0416 9.28 10.7904 1.1264 4.736 1.6896 18.8672 1.6896 42.368V537.6h75.7504z"
              fill="''' +
            getColor(1, color, colors, '#FFFFFF') +
            '''"
            />
            <path
              d="M793.6 0l25.6 38.4h-25.6zM230.4 0v38.4H204.8z"
              fill="''' +
            getColor(2, color, colors, '#EA7F81') +
            '''"
            />
            <path
              d="M255.9232 812.9024a16 16 0 0 1 20.9152-4.3392l1.4592 0.96 233.152 172.0064 207.9744-171.4688a16 16 0 0 1 21.3376 0.8704l1.1776 1.28a16 16 0 0 1-0.8704 21.3504l-1.28 1.1776-217.6 179.4432a16 16 0 0 1-18.176 1.5232l-1.5104-0.9984-243.2-179.4304a16 16 0 0 1-3.3792-22.3744z"
              fill="''' +
            getColor(3, color, colors, '#F35555') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_a_2_pc:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M230.4 0h563.2v691.4432a25.6 25.6 0 0 1-9.9328 20.2496l-256 198.0672a25.6 25.6 0 0 1-31.3344 0l-256-198.0672A25.6 25.6 0 0 1 230.4 691.4432V0z"
              fill="''' +
            getColor(0, color, colors, '#FE8A54') +
            '''"
            />
            <path
              d="M586.4064 537.6v-51.7504h-83.0592c42.496-62.8736 68.096-104 76.7872-123.3792 8.6784-19.3664 13.0304-37.7472 13.0304-55.1168 0-22.8736-7.7184-41.7792-23.168-56.7168-15.424-14.9376-38.208-22.4-68.3392-22.4-15.36 0-28.5568 2.432-39.552 7.296-11.008 4.8768-19.9424 12.0704-26.816 21.568-6.8736 9.4976-11.1872 19.1616-12.928 28.9664-1.7664 9.8176-2.6368 23.2192-2.6368 40.2176v11.0592h67.8784V308.48c0-13.376 1.408-22.3232 4.224-26.816 2.816-4.5056 7.0912-6.7456 12.8384-6.7456 5.7472 0 10.0224 2.0224 12.8384 6.0928 2.816 4.0576 4.224 10.2144 4.224 18.4576 0 10.752-4.6592 25.728-13.9776 44.9152-9.3056 19.1872-38.656 69.1584-88.0256 149.9008V537.6h166.6816z"
              fill="''' +
            getColor(1, color, colors, '#FFFFFF') +
            '''"
            />
            <path
              d="M793.6 0l25.6 38.4h-25.6zM230.4 0v38.4H204.8z"
              fill="''' +
            getColor(2, color, colors, '#EA7F81') +
            '''"
            />
            <path
              d="M255.9232 812.9024a16 16 0 0 1 20.9152-4.3392l1.4592 0.96 233.152 172.0064 207.9744-171.4688a16 16 0 0 1 21.3376 0.8704l1.1776 1.28a16 16 0 0 1-0.8704 21.3504l-1.28 1.1776-217.6 179.4432a16 16 0 0 1-18.176 1.5232l-1.5104-0.9984-243.2-179.4304a16 16 0 0 1-3.3792-22.3744z"
              fill="''' +
            getColor(3, color, colors, '#FE8A54') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_a_3_pc:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M230.4 0h563.2v691.4432a25.6 25.6 0 0 1-9.9328 20.2496l-256 198.0672a25.6 25.6 0 0 1-31.3344 0l-256-198.0672A25.6 25.6 0 0 1 230.4 691.4432V0z"
              fill="''' +
            getColor(0, color, colors, '#FFA226') +
            '''"
            />
            <path
              d="M510.848 543.6032c21.12 0 38.4384-3.4688 51.9424-10.4064 13.4912-6.9376 23.0016-17.0624 28.4928-30.3744 5.504-13.312 8.256-32.0384 8.256-56.1536 0-32.512-2.816-53.1584-8.448-61.9776-5.6192-8.8064-14.1824-15.1552-25.6768-19.0336 11.6224-6.2464 19.7504-13.1456 24.3712-20.7104 4.6208-7.5648 6.9376-19.84 6.9376-36.8512 0-25.1264-6.4384-44.7488-19.3152-58.88-12.8768-14.1184-37.376-21.184-73.4976-21.184-28.8768 0-49.9328 5.0944-63.1808 15.2832-13.2608 10.1888-19.8784 29.7856-19.8784 58.7904v25.8688h75.7504v-24.9344c0-11.6224 0.9728-19.2256 2.9056-22.784 1.9328-3.5584 5.5296-5.3376 10.7776-5.3376 4.6336 0 8.0384 1.6768 10.2272 5.056 2.176 3.3792 3.2768 10.368 3.2768 20.992v16.8832c0 9.8816-0.9344 17.1264-2.816 21.76-1.8688 4.608-4.9408 7.616-9.1904 8.9856-4.2496 1.3824-15.36 2.0736-33.3696 2.0736v44.0576c14.7456 0.256 24.6912 1.216 29.824 2.9056 5.12 1.6896 8.9856 5.2224 11.6096 10.5984 2.624 5.376 3.9424 13.8752 3.9424 25.4976l-0.0128 24.4736c-0.1152 16.96-1.0368 27.5584-2.8032 31.7696-1.8688 4.5056-5.7472 6.7584-11.6224 6.7584-5.376 0-8.832-1.792-10.4064-5.3504-1.5616-3.5584-2.3424-11.904-2.3424-25.024V417.024h-75.7504v24c0 28.8768 2.1504 49.152 6.464 60.8384 4.3136 11.6992 13.312 21.568 27.008 29.632 13.6832 8.064 32.5248 12.096 56.5248 12.096z"
              fill="''' +
            getColor(1, color, colors, '#FFFFFF') +
            '''"
            />
            <path
              d="M793.6 0l25.6 38.4h-25.6zM230.4 0v38.4H204.8z"
              fill="''' +
            getColor(2, color, colors, '#EA7F81') +
            '''"
            />
            <path
              d="M255.9232 812.9024a16 16 0 0 1 20.9152-4.3392l1.4592 0.96 233.152 172.0064 207.9744-171.4688a16 16 0 0 1 21.3376 0.8704l1.1776 1.28a16 16 0 0 1-0.8704 21.3504l-1.28 1.1776-217.6 179.4432a16 16 0 0 1-18.176 1.5232l-1.5104-0.9984-243.2-179.4304a16 16 0 0 1-3.3792-22.3744z"
              fill="''' +
            getColor(3, color, colors, '#FFA226') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_recharge_pc:
        svgXml = '''
          <svg viewBox="0 0 1097 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M545.792 16.822857c34.157714 0 61.878857 27.794286 61.878857 61.952v371.346286h371.346286a61.878857 61.878857 0 1 1 0 123.757714H607.597714v371.346286a61.878857 61.878857 0 0 1-123.757714 0V573.878857H112.493714a61.878857 61.878857 0 1 1 0-123.757714h371.346286V78.774857c0-34.157714 27.794286-61.878857 61.952-61.878857z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_buy_pc:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M871.343361 299.350408a127.843761 127.843761 0 0 1 129.087093 127.84376 121.40769 121.40769 0 0 1 0 17.040959l-62.605412 468.809215A127.843761 127.843761 0 0 1 809.908144 1023.92028h-618.009026a127.843761 127.843761 0 0 1-127.843761-110.802801l-62.678548-468.809214a127.843761 127.843761 0 0 1 24.720361-95.955958 125.28396 125.28396 0 0 1 85.277932-49.001899c5.558424-0.438823 11.116849-0.438823 16.602136 0h119.359849a255.760659 255.760659 0 1 1 504.646424 0h119.35985zM499.587162 86.228715a170.482727 170.482727 0 0 0-164.924302 213.121693h329.848605a170.482727 170.482727 0 0 0-164.924303-213.121693zM269.058825 537.631284a63.92188 63.92188 0 1 0 127.916898 0 63.92188 63.92188 0 0 0-127.916898 0z m355.080926 0a63.92188 63.92188 0 1 0 127.84376 0 63.92188 63.92188 0 0 0-127.84376 0z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_news_pc:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M609.499429 91.209143C609.499429 41.106286 565.833143 0.292571 512 0.292571c-53.76 0-97.499429 40.740571-97.499429 90.916572 0 5.12 0.438857 10.166857 1.316572 15.067428-134.582857 43.666286-245.174857 178.102857-245.174857 337.042286v125.074286s0 180.150857-47.469715 181.76c-28.306286 0-50.029714 20.260571-50.029714 45.348571 0 25.234286 21.796571 45.421714 48.713143 45.421715h780.288c27.062857 0 48.713143-20.333714 48.713143-45.348572 0-25.380571-21.796571-45.421714-48.713143-45.421714-48.786286 0-48.786286-180.516571-48.786286-180.516572V443.172571c0-159.012571-103.277714-293.449143-245.174857-337.188571a87.04 87.04 0 0 0 1.316572-14.774857z m48.713142 795.062857C658.139429 961.536 593.261714 1022.537143 512 1022.537143c-80.676571 0-146.139429-60.854857-146.285714-136.411429h292.571428z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_sell_pc:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M479.085714 225.28v127.780571a95.817143 95.817143 0 0 0 191.707429 0V225.28h269.604571a63.853714 63.853714 0 0 1 61.952 79.36l-63.853714 255.634286a63.926857 63.926857 0 0 1-61.952 48.420571H305.371429a63.341714 63.341714 0 0 1-23.990858-4.681143l9.581715 68.534857h587.556571a47.908571 47.908571 0 0 1 0 95.817143h-607.085714a48.274286 48.274286 0 0 1-15.945143-2.706285 47.908571 47.908571 0 0 1-53.906286-40.813715l-52.589714-374.052571c-6.729143-47.177143-13.824-94.354286-21.284571-141.531429a39.497143 39.497143 0 0 0-4.827429-13.970285 95.963429 95.963429 0 0 0-81.188571-65.389715l0.146285-0.804571A47.908571 47.908571 0 1 1 63.341714 36.205714a191.780571 191.780571 0 0 1 160.182857 189.074286H479.085714zM255.488 1024a95.817143 95.817143 0 1 1 0-191.634286 95.817143 95.817143 0 0 1 0 191.634286z m607.085714 0a95.817143 95.817143 0 1 1 0-191.634286 95.817143 95.817143 0 0 1 0 191.634286z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
            <path
              d="M606.939429 112.274286l34.230857 34.230857a31.963429 31.963429 0 0 0 45.202285-45.202286L595.968 10.971429a31.890286 31.890286 0 0 0-29.696-8.557715 31.817143 31.817143 0 0 0-18.139429 9.069715L457.728 101.814857a31.963429 31.963429 0 1 0 45.202286 45.202286l40.082285-40.082286v251.538286a31.963429 31.963429 0 1 0 63.926858 0V112.274286z"
              fill="''' +
            getColor(1, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_a_fill_11:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M998.074182 154.996364A90.205091 90.205091 0 0 0 870.4 27.508364l-357.562182 357.003636L155.275636 27.461818A90.205091 90.205091 0 1 0 27.554909 154.996364L385.070545 512l-357.46909 357.003636a90.205091 90.205091 0 1 0 127.674181 127.534546l357.515637-357.003637 357.562182 357.003637a90.251636 90.251636 0 0 0 127.674181-127.534546L640.558545 512l357.515637-357.003636z"
              fill="''' +
            getColor(0, color, colors, '#FFFFFF') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_jiexi:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M426.690666 0.031999a426.674666 426.674666 0 1 1 0 853.285335A426.674666 426.674666 0 0 1 426.690666 0.031999z m0 56.894222a369.780444 369.780444 0 1 0 0 739.496891 369.780444 369.780444 0 0 0 0-739.496891z"
              fill="''' +
            getColor(0, color, colors, '#FFFFFF') +
            '''"
            />
            <path
              d="M227.592888 398.227555m31.999 0l334.197556 0q31.999 0 31.999 31.999l0 0q0 31.999-31.999 31.999l-334.197556 0q-31.999 0-31.999-31.999l0 0q0-31.999 31.999-31.999Z"
              fill="''' +
            getColor(1, color, colors, '#FFFFFF') +
            '''"
            />
            <path
              d="M727.929252 688.778476l237.688572 236.728602a28.415112 28.415112 0 1 1-40.190744 40.190744l-237.75257-236.728602a28.415112 28.415112 0 1 1 40.254742-40.190744z"
              fill="''' +
            getColor(2, color, colors, '#FFFFFF') +
            '''"
            />
            <path
              d="M398.211556 227.608887m31.999 0l0 0q31.999 0 31.999 31.999l0 334.197557q0 31.999-31.999 31.999l0 0q-31.999 0-31.999-31.999l0-334.197557q0-31.999 31.999-31.999Z"
              fill="''' +
            getColor(3, color, colors, '#FFFFFF') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_bianzu:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M521.194077 177.826573l422.137091 301.173582 0 120.452396-421.96672 421.625978L99.73847 599.452551 99.73847 479.000155z"
              fill="''' +
            getColor(0, color, colors, '#E4A97A') +
            '''"
            />
            <path
              d="M521.216 57.344l422.128941 421.647059-421.948235 421.647059-421.647059-421.647059z"
              fill="''' +
            getColor(1, color, colors, '#EB7315') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_tuijian:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M841.1648 390.2464h-174.6944s83.6096-293.2224-87.1936-297.472c-42.7008-1.0752-74.7008 35.2256-81.152 92.8768-2.816 25.1392-6.656 65.4336-22.272 106.1888-30.0032 78.2848-106.3424 129.024-190.1568 129.024H188.16c-44.1856 0-80.0256 35.84-80.0256 80.0256v346.624c0 44.1856 35.84 80.0256 80.0256 80.0256h583.2192c69.7344 0 91.0848-34.1504 105.3184-108.1856 14.2336-74.0352 52.6848-267.5712 59.8016-310.272 7.168-42.7008 1.4848-118.8352-95.3344-118.8352z"
              fill="''' +
            getColor(0, color, colors, '#F9E230') +
            '''"
            />
            <path
              d="M825.9584 487.3728H651.264s12.3392-43.4688 17.8688-97.1264h-2.6112s1.6384-5.8368 3.9936-15.616c6.0416-83.1488-7.5776-182.272-106.3936-184.7296-42.7008-1.0752-74.7008 35.2256-81.152 92.8768-2.816 25.1392-6.656 65.4336-22.3232 106.1888-30.0032 78.2336-106.3424 129.024-190.1568 129.024H134.1952c-9.8816 0-18.944 3.4816-26.0608 9.2672v320.3072c0 44.1856 35.84 80.0256 80.0256 80.0256h583.2192c69.7344 0 91.0848-34.1504 105.3184-108.1856 10.0352-52.1216 32.0512-163.4816 46.6944-239.7696-0.256-41.7792-18.688-92.2624-97.4336-92.2624z"
              fill="''' +
            getColor(1, color, colors, '#F6DB2D') +
            '''"
            />
            <path
              d="M503.7056 927.5904h267.7248c69.7344 0 91.0848-34.1504 105.3184-108.1856 6.7584-35.0208 18.8928-96.8704 30.6176-156.8256-4.3008-38.1952-26.624-78.08-96.6656-78.08h-174.6944s83.6096-293.2224-87.1936-297.472c-42.7008-1.0752-74.7008 35.2256-81.152 92.8768-2.816 25.1392-6.656 65.4336-22.3232 106.24-30.0032 78.2336-106.3424 128.9728-190.1056 128.9728H118.9376c-3.7376 0-7.3728 0.5632-10.8032 1.4848v230.9632c0 44.1856 35.84 80.0256 80.0256 80.0256h315.5456z"
              fill="''' +
            getColor(2, color, colors, '#F5D228') +
            '''"
            />
            <path
              d="M795.4432 681.6256h-174.6944s83.6096-293.2224-87.1936-297.472c-42.7008-1.0752-74.7008 35.2256-81.152 92.8768-2.816 25.1392-6.656 65.4336-22.3232 106.1888-30.0032 78.2336-106.3424 129.024-190.1056 129.024H108.1344v135.2704c0 44.1856 35.84 80.0256 80.0256 80.0256h583.2192c69.7344 0 91.0848-34.1504 105.3184-108.1856 3.4304-17.7664 8.2432-42.496 13.6704-70.2976-7.1168-34.6112-31.3856-67.4304-94.9248-67.4304z"
              fill="''' +
            getColor(3, color, colors, '#F2C824') +
            '''"
            />
            <path
              d="M503.7056 927.5904h267.7248c63.7952 0 87.0912-28.7232 101.4784-90.2656-9.4208-31.1296-34.6624-58.5216-92.7232-58.5216h-174.6944s83.6096-293.2224-87.1936-297.472c-42.7008-1.0752-74.7008 35.2256-81.152 92.8768-2.816 25.1392-6.656 65.3824-22.272 106.1888-30.0032 78.2848-106.3424 129.024-190.1568 129.024H108.1344v38.144c0 44.1856 35.84 80.0256 80.0256 80.0256h315.5456z"
              fill="''' +
            getColor(4, color, colors, '#F0BF21') +
            '''"
            />
            <path
              d="M245.6576 870.656c-22.6304 0-40.96-18.3296-40.96-40.96v-307.0464c0-22.6304 18.3296-40.96 40.96-40.96s40.96 18.3296 40.96 40.96v307.0464c0 22.6304-18.3296 40.96-40.96 40.96z"
              fill="''' +
            getColor(5, color, colors, '#FFFFFF') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_a_2_d_pc_2:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M938.666667 0a85.333333 85.333333 0 0 1 85.333333 85.333333v853.333334a85.333333 85.333333 0 0 1-85.333333 85.333333H85.333333a85.333333 85.333333 0 0 1-85.333333-85.333333V85.333333a85.333333 85.333333 0 0 1 85.333333-85.333333z m-17.066667 102.4H102.4v819.2h819.2V102.4zM281.514667 550.144a38.4 38.4 0 0 1 38.4 38.4v115.2h115.2a38.4 38.4 0 0 1 37.802666 31.402667l0.597334 6.912a38.4 38.4 0 0 1-38.4 38.485333h-192v-192c0-21.248 17.152-38.4 38.4-38.4z m498.688 230.4h-192a38.4 38.4 0 1 1 0-76.8h115.2v-115.2c0-18.858667 13.568-34.474667 31.573333-37.717333l6.826667-0.682667a38.4 38.4 0 0 1 38.4 38.4v192zM435.882667 243.456a38.4 38.4 0 1 1 0 76.8H320.597333v115.2a38.4 38.4 0 0 1-31.402666 37.802667l-6.826667 0.597333a38.4 38.4 0 0 1-38.570667-38.4v-192z m345.088 0v192a38.4 38.4 0 1 1-76.8 0v-115.2H588.8a38.314667 38.314667 0 0 1-37.717333-31.488l-0.597334-6.826667a38.4 38.4 0 0 1 38.314667-38.4h192.085333z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_a_3_d_pc_2:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M475.889239 11.915358a59.942291 59.942291 0 0 1 78.802182 6.28663L551.621206 15.424175l0.146201 0.0731L549.939898 13.889067l357.241433 213.087534 0.950304 0.731003 6.579032 3.874319c19.298494 11.622956 32.091056 31.433152 34.94197 53.58256l0.657903 9.576146v437.286321c0 26.023726-13.523566 50.000642-35.672973 63.304907l-366.013475 217.912157a72.07695 72.07695 0 0 1-73.831358 0L108.633058 795.331857A73.685157 73.685157 0 0 1 73.106286 732.02695V294.740629c0-8.041039 1.315806-15.935877 3.801218-23.392113a60.965696 60.965696 0 0 1 16.813082-30.117346l6.871433-5.336326L474.06173 13.377365zM145.548737 357.460734v374.566216l329.8288 196.493753v-395.472918l-1.462008-1.023405-0.731003-0.584803L145.621837 357.460734z m732.246251-16.44758L548.33169 531.731979v396.569423l329.390198-195.982051 0.0731-391.306197zM511.562212 76.755372l-347.957687 207.166405 347.592185 184.505295 333.630018-193.131137-156.434758-93.276052-176.756658-105.264511z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_follow_1_pc:
        svgXml = '''
          <svg viewBox="0 0 1102 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M634.328615 86.016c107.126154-114.688 280.891077-114.688 388.017231 0 107.204923 114.688 107.204923 300.740923 0 415.428923L661.740308 887.729231a52.224 52.224 0 0 1-1.890462 2.126769l-43.559384 46.710154a87.512615 87.512615 0 0 1-129.732924 0L80.344615 501.76c-107.126154-114.688-107.126154-300.740923 0-415.428923 107.204923-114.688 280.891077-114.688 388.096 0l82.707693 88.536615z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_collection_1_pc:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M771.925333 1024c-16.298667 0-30.293333-4.650667-44.288-11.648l-214.485333-118.698667-214.442667 118.698667c-30.293333 16.298667-67.626667 13.994667-97.92-4.650667-30.293333-20.906667-44.288-58.154667-39.637333-95.402666l41.941333-251.349334v-2.346666L28.288 481.749333A94.762667 94.762667 0 0 1 4.949333 384c11.648-34.901333 39.68-58.197333 74.624-62.848L322.005333 281.6l107.221334-228.053333C445.568 20.906667 478.208 0 513.152 0c37.290667 0 67.626667 20.906667 83.925333 53.546667L704.341333 281.6l240.085334 37.248c34.986667 4.650667 62.976 30.250667 74.624 62.848 11.648 34.901333 2.304 72.106667-23.338667 97.706667l-174.848 176.896v2.304l41.984 251.349333c6.997333 37.248-9.344 72.149333-39.637333 95.445333a81.578667 81.578667 0 0 1-51.285334 18.602667zM513.152 93.098667L405.930667 321.152c-13.994667 27.946667-39.637333 48.896-69.973334 53.546667L93.568 409.6v4.693333l174.848 176.853334c20.992 20.906667 30.293333 53.504 25.642667 83.754666l-41.941334 251.349334v2.346666l214.485334-118.698666a86.4 86.4 0 0 1 88.576 0l214.442666 118.698666v-2.346666l-41.941333-251.306667c-4.693333-30.293333 4.693333-60.544 25.642667-83.797333l174.848-176.896V409.6l-240.128-37.248c-30.293333-4.650667-55.936-23.253333-69.930667-53.504l-104.917333-225.749333z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_follow_2_pc:
        svgXml = '''
          <svg viewBox="0 0 1102 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M645.12 654.178462c0-26.230154 21.267692-47.497846 47.497846-47.497847h282.387692a47.497846 47.497846 0 0 1 0 94.995693H692.617846a47.497846 47.497846 0 0 1-47.497846-47.497846z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
            <path
              d="M786.274462 795.411692V512.945231a47.497846 47.497846 0 0 1 95.074461 0v282.466461a47.497846 47.497846 0 0 1-95.074461 0zM80.344615 501.76c-107.126154-114.609231-107.126154-300.662154 0-415.350154 107.204923-114.688 280.891077-114.688 388.096 0L581.238154 207.163077a51.593846 51.593846 0 0 1 0 69.474461 43.795692 43.795692 0 0 1-64.905846 0L403.534769 155.963077a174.237538 174.237538 0 0 0-258.284307 0c-71.286154 76.406154-71.286154 200.073846 0 276.48L551.384615 867.170462l43.638154-46.710154a43.795692 43.795692 0 0 1 64.827077 0 51.593846 51.593846 0 0 1 0 69.474461l-43.559384 46.710154a87.512615 87.512615 0 0 1-129.732924 0L80.344615 501.76z"
              fill="''' +
            getColor(1, color, colors, '#333333') +
            '''"
            />
            <path
              d="M634.328615 86.409846c107.126154-114.688 280.891077-114.688 388.096 0 107.126154 114.688 107.126154 300.740923 0 415.428923l-12.760615 13.627077a43.795692 43.795692 0 0 1-64.905846 0 51.593846 51.593846 0 0 1 0-69.474461l12.760615-13.627077c71.286154-76.406154 71.286154-200.073846 0-276.48a174.237538 174.237538 0 0 0-258.363077 0L583.916308 279.394462a43.795692 43.795692 0 0 1-64.905846 0 51.593846 51.593846 0 0 1 0-69.474462l115.396923-123.510154z"
              fill="''' +
            getColor(2, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_drop_down_pc:
        svgXml = '''
          <svg viewBox="0 0 1792 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M1619.5072 1.792c39.168 0 70.912 7.424 95.232 22.272a108.032 108.032 0 0 1 48.64 58.88 141.056 141.056 0 0 1 0 81.92 220.16 220.16 0 0 1-52.736 90.112c-109.312 121.6-214.784 240.64-315.904 356.608-101.376 116.224-199.424 225.024-293.888 326.144A279.04 279.04 0 0 1 904.2432 1024c-36.352 0.768-71.68-4.864-105.216-16.896a205.568 205.568 0 0 1-85.248-56.832c-52.736-58.112-107.52-117.76-163.84-178.432l-174.592-182.272a22671.36 22671.36 0 0 0-168.96-179.2c-56.32-58.88-108.544-115.968-157.184-171.52A187.136 187.136 0 0 1 4.6592 158.72 131.072 131.072 0 0 1 6.7072 82.688 111.104 111.104 0 0 1 53.2992 26.112 161.28 161.28 0 0 1 142.3872 3.84L337.9712 2.56C421.1712 2.048 512.0512 1.792 610.6112 1.792h1008.896z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_switch_pc:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M136.630857 361.325714c11.849143 29.988571 40.96 49.737143 73.142857 49.590857h722.505143a79.506286 79.506286 0 0 0 0-159.085714H392.338286l113.225143-113.152A79.506286 79.506286 0 1 0 392.996571 26.697143L151.259429 268.434286a78.262857 78.262857 0 0 0-14.628572 92.891428z m864.987429 228.937143a79.506286 79.506286 0 0 0-73.728-49.590857H206.628571a79.506286 79.506286 0 0 0 0 159.012571h539.940572l-113.225143 113.225143a79.506286 79.506286 0 0 0 112.64 111.908572l242.322286-241.664c23.990857-24.868571 29.330286-62.317714 13.312-92.891429z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_collection_2_pc:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M771.925333 1024c-16.298667 0-30.293333-4.650667-44.288-11.648l-214.485333-118.698667-214.442667 118.698667c-30.293333 16.298667-67.626667 13.994667-97.92-4.650667-30.293333-20.906667-44.288-58.154667-39.637333-95.402666l41.941333-251.349334v-2.346666L28.288 481.749333A94.762667 94.762667 0 0 1 4.949333 384c11.648-34.901333 39.68-58.197333 74.624-62.848L322.005333 281.6l107.221334-228.053333C445.568 20.906667 478.208 0 513.152 0c37.290667 0 67.626667 20.906667 83.925333 53.546667L704.341333 281.6l240.085334 37.248c34.986667 4.650667 62.976 30.250667 74.624 62.848 11.648 34.901333 2.304 72.106667-23.338667 97.706667l-174.848 176.896v2.304l41.984 251.349333c6.997333 37.248-9.344 72.149333-39.637333 95.445333a81.578667 81.578667 0 0 1-51.285334 18.602667z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_a_fill_1:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M379.830857 0C354.011429 0 332.507429 20.699429 329.508571 48.128L329.142857 54.491429v914.944c0 48.274286 53.613714 71.826286 85.065143 40.009142l3.949714-4.461714L682.422857 675.547429a57.490286 57.490286 0 0 0-2.852571-74.605715 48.128 48.128 0 0 0-69.412572-1.462857l-4.388571 4.827429-175.396572 218.624V54.491429c0-27.648-19.236571-50.907429-44.690285-54.125715L379.830857 0z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_a_fill_2:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M379.830857 1024c-25.746286 0-47.323429-20.699429-50.322286-48.128L329.142857 969.508571V54.564571C329.142857 6.290286 382.756571-17.261714 414.208 14.628571l3.949714 4.461715L682.422857 348.452571a57.490286 57.490286 0 0 1-2.852571 74.605715 48.128 48.128 0 0 1-69.412572 1.462857l-4.388571-4.827429-175.396572-218.624v768.438857c0 27.648-19.236571 50.907429-44.690285 54.125715L379.830857 1024z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_plus_1:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M0 438.857143h1024v146.285714H0z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
            <path
              d="M585.142857 0v1024H438.857143V0z"
              fill="''' +
            getColor(1, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_reduce_1:
        svgXml = '''
          <svg viewBox="0 0 7168 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M0 0h7168v1024H0z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_refresh:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M697.051429 984.795429l-130.925715-134.290286c170.788571-22.381714 307.419429-162.230857 307.419429-330.093714 0-162.304-125.220571-302.153143-290.377143-330.166858L463.579429 72.777143h51.2C776.777143 72.777143 987.428571 274.212571 987.428571 520.411429c0 167.862857-102.473143 318.902857-244.809142 391.68V1024l-45.568-39.204571z m-125.293715-22.381715c-17.042286 0-39.862857 5.632-62.610285 5.632-261.851429 0-472.576-201.435429-472.576-447.634285C36.571429 352.548571 139.044571 201.508571 281.380571 128.731429V0l187.977143 184.685714c-176.566857 16.822857-313.197714 162.230857-313.197714 335.725715 0 167.862857 130.925714 307.712 301.714286 330.093714l113.883428 111.908571z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_shop_off:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M817.268364 69.818182H250.018909a104.261818 104.261818 0 0 0-97.675636 66.699636L58.949818 375.412364a182.248727 182.248727 0 0 0 17.035637 165.399272c31.557818 48.500364 82.385455 77.777455 139.636363 80.360728a185.483636 185.483636 0 0 0 156.090182-72.331637 185.669818 185.669818 0 0 0 147.665455 72.564364 186.577455 186.577455 0 0 0 149.504-75.333818 186.600727 186.600727 0 0 0 149.504 75.333818 184.459636 184.459636 0 0 0 113.873454-38.842182c57.344-44.381091 81.361455-121.995636 59.810909-193.163636L917.643636 144.267636A104.261818 104.261818 0 0 0 817.268364 69.818182m0 83.781818a20.48 20.48 0 0 1 20.200727 14.987636l74.379636 245.108364c11.589818 38.120727-0.861091 79.36-30.813091 102.562909a100.165818 100.165818 0 0 1-62.650181 21.341091 103.005091 103.005091 0 0 1-82.269091-41.541818l-67.234909-90.368-67.23491 90.368a103.051636 103.051636 0 0 1-82.26909 41.541818 101.352727 101.352727 0 0 1-81.175273-39.749818l-66.490182-86.737455-66.490182 86.737455A101.376 101.376 0 0 1 224.023273 537.6c-1.210182 0-2.443636 0-4.608-0.116364-30.347636-1.373091-56.32-16.430545-73.216-42.379636a98.257455 98.257455 0 0 1-9.216-89.181091L230.353455 167.051636a20.503273 20.503273 0 0 1 19.665454-13.451636h567.249455"
              fill="''' +
            getColor(0, color, colors, '#303135') +
            '''"
            />
            <path
              d="M256 256m41.890909 0l451.490909 0q41.890909 0 41.890909 41.890909l0 0q0 41.890909-41.890909 41.890909l-451.490909 0q-41.890909 0-41.890909-41.890909l0 0q0-41.890909 41.890909-41.890909Z"
              fill="''' +
            getColor(1, color, colors, '#85889C') +
            '''"
            />
            <path
              d="M816.570182 960.698182H229.864727a128.861091 128.861091 0 0 1-128.721454-128.698182v-161.396364c0-17.221818 13.986909-31.208727 31.208727-31.208727 17.175273 0 31.162182 13.963636 31.162182 31.185455v161.419636a66.397091 66.397091 0 0 0 66.350545 66.327273h586.705455a66.397091 66.397091 0 0 0 66.327273-66.327273v-161.396364a31.185455 31.185455 0 1 1 62.347636 0v161.396364c0 70.958545-57.716364 128.698182-128.674909 128.698182"
              fill="''' +
            getColor(2, color, colors, '#303135') +
            '''"
            />
            <path
              d="M132.352 649.867636a20.712727 20.712727 0 0 0-20.712727 20.736V832a118.341818 118.341818 0 0 0 118.225454 118.225455h586.705455a118.318545 118.318545 0 0 0 118.202182-118.225455V670.603636a20.712727 20.712727 0 1 0-41.425455 0V832a76.869818 76.869818 0 0 1-76.8 76.823273H229.864727c-42.356364 0-76.8-34.443636-76.8-76.8V670.580364a20.712727 20.712727 0 0 0-20.712727-20.712728M816.570182 971.170909H229.864727a139.357091 139.357091 0 0 1-139.170909-139.170909V670.580364c0-22.993455 18.711273-41.658182 41.658182-41.658182 22.993455 0 41.658182 18.664727 41.658182 41.658182V832a55.947636 55.947636 0 0 0 55.854545 55.877818h586.705455c30.836364 0 55.854545-25.088 55.854545-55.854545V670.580364c0-22.993455 18.711273-41.658182 41.658182-41.658182 22.993455 0 41.658182 18.664727 41.658182 41.658182V832A139.333818 139.333818 0 0 1 816.570182 971.170909"
              fill="''' +
            getColor(3, color, colors, '#303135') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_a_turemoney:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M0.037236 0m93.090909 0l837.818182 0q93.090909 0 93.090909 93.090909l0 837.818182q0 93.090909-93.090909 93.090909l-837.818182 0q-93.090909 0-93.090909-93.090909l0-837.818182q0-93.090909 93.090909-93.090909Z"
              fill="''' +
            getColor(0, color, colors, '#F0F0F0') +
            '''"
            />
            <path
              d="M132.389236 281.553455h197.306182c12.241455 0 22.970182 8.122182 26.321455 19.874909l111.941818 392.913454H256.549236c-13.079273 0-24.622545-8.610909-28.392727-21.131636L117.099055 302.103273A15.965091 15.965091 0 0 1 132.389236 281.553455"
              fill="''' +
            getColor(1, color, colors, '#9D0B0F') +
            '''"
            />
            <path
              d="M132.365964 281.553455h197.352727c12.218182 0 22.946909 8.098909 26.298182 19.851636l26.368 92.509091L283.731782 673.326545a29.649455 29.649455 0 0 1-56.343273-1.396363L117.052509 302.08A15.965091 15.965091 0 0 1 132.389236 281.553455"
              fill="''' +
            getColor(2, color, colors, '#EC1D24') +
            '''"
            />
            <path
              d="M392.438691 393.309091h198.213818c12.427636 0 23.296 8.378182 26.461091 20.386909l7.912727 30.184727-97.233454 280.901818a29.649455 29.649455 0 0 1-56.366546-1.070545l-94.254545-309.806545a15.965091 15.965091 0 0 1 15.266909-20.619637"
              fill="''' +
            getColor(3, color, colors, '#FFCD02') +
            '''"
            />
            <path
              d="M891.429236 327.168H683.580509c-11.636364 0-21.992727 7.354182-25.832727 18.315636-83.735273 239.150545-127.930182 364.450909-132.561455 375.947637-4.747636 11.776-12.846545 19.362909-24.273454 22.714182h245.364363c12.567273 0 23.808-7.936 27.973819-19.781819L906.486691 348.439273a15.965091 15.965091 0 0 0-15.057455-21.271273"
              fill="''' +
            getColor(4, color, colors, '#F58320') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_steam_complete_1:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M611.290531 391.586909a48.081455 48.081455 0 1 1 96.162909 0 48.081455 48.081455 0 0 1-96.162909 0z m127.394909-79.336727a112.174545 112.174545 0 0 0-190.347636 63.301818L445.867985 530.874182a101.352727 101.352727 0 0 0-40.02909 10.519273L326.78144 479.604364a42.077091 42.077091 0 0 0-51.781818 66.280727l78.056727 61.044364a101.166545 101.166545 0 1 0 197.655273 7.307636l124.695273-111.639273a112.174545 112.174545 0 0 0 63.301818-190.347636h-0.023273zM451.034531 699.392a67.467636 67.467636 0 0 1-67.444364-67.467636l0.046546-1.047273 33.512727 26.181818a42.053818 42.053818 0 0 0 51.781818-66.280727l-31.790545-24.878546a67.467636 67.467636 0 1 1 13.917091 133.492364z m208.314182-227.700364a80.128 80.128 0 1 1 0-160.232727 80.128 80.128 0 0 1 0 160.232727z"
              fill="''' +
            getColor(0, color, colors, '#85889C') +
            '''"
            />
            <path
              d="M527.555258 23.272727c263.493818 0 477.090909 213.597091 477.090909 477.090909S791.049076 977.454545 527.555258 977.454545s-477.090909-213.597091-477.090909-477.090909S264.06144 23.272727 527.555258 23.272727z m0 83.781818c-217.227636 0-393.309091 176.081455-393.309091 393.309091s176.081455 393.309091 393.309091 393.309091c217.204364 0 393.309091-176.081455 393.309091-393.309091S744.759622 107.054545 527.555258 107.054545z"
              fill="''' +
            getColor(1, color, colors, '#121735') +
            '''"
            />
            <path
              d="M768.032349 744.727273m-232.727273 0a232.727273 232.727273 0 1 0 465.454546 0 232.727273 232.727273 0 1 0-465.454546 0Z"
              fill="''' +
            getColor(2, color, colors, '#FFFFFF') +
            '''"
            />
            <path
              d="M768.032349 744.727273m-186.181818 0a186.181818 186.181818 0 1 0 372.363636 0 186.181818 186.181818 0 1 0-372.363636 0Z"
              fill="''' +
            getColor(3, color, colors, '#F43040') +
            '''"
            />
            <path
              d="M855.514531 657.221818a19.037091 19.037091 0 0 0-26.926546 0l-60.532363 60.555637-60.555637-60.532364-1.047272-0.977455a19.037091 19.037091 0 0 0-25.856 27.880728L741.152349 744.727273 680.596713 805.236364l-0.977455 1.024A19.037091 19.037091 0 0 0 707.523258 832.162909l60.555637-60.555636 60.532363 60.555636 1.047273 0.977455A19.013818 19.013818 0 0 0 855.537804 805.236364l-60.555637-60.555637 60.555637-60.555636 0.954181-1.047273a19.037091 19.037091 0 0 0-0.954181-25.856z"
              fill="''' +
            getColor(4, color, colors, '#FFFFFF') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_facebook_2:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M512 0c282.774588 0 512 229.225412 512 512s-229.225412 512-512 512S0 794.774588 0 512 229.225412 0 512 0z m0 30.117647C245.850353 30.117647 30.117647 245.850353 30.117647 512s215.732706 481.882353 481.882353 481.882353 481.882353-215.732706 481.882353-481.882353S778.149647 30.117647 512 30.117647z"
              fill="''' +
            getColor(0, color, colors, '#B7B7B7') +
            '''"
            />
            <path
              d="M642.861176 244.856471v85.985882h-51.139764c-18.672941 0-31.292235 3.915294-37.797647 11.715765-6.505412 7.830588-9.758118 19.546353-9.758118 35.207529v61.560471h95.472941l-12.739764 96.466823h-82.733177V783.058824h-99.689412v-247.265883H361.411765v-96.466823h83.06447V368.338824c0-40.387765 11.294118-71.740235 33.912471-93.997177C500.976941 252.054588 531.064471 240.941176 568.621176 240.941176c31.924706 0 56.651294 1.295059 74.24 3.915295z"
              fill="''' +
            getColor(1, color, colors, '#B7B7B7') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_line_1:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M512 0c282.774588 0 512 229.225412 512 512s-229.225412 512-512 512S0 794.774588 0 512 229.225412 0 512 0z m0 30.117647C245.850353 30.117647 30.117647 245.850353 30.117647 512s215.732706 481.882353 481.882353 481.882353 481.882353-215.732706 481.882353-481.882353S778.149647 30.117647 512 30.117647z"
              fill="''' +
            getColor(0, color, colors, '#B7B7B7') +
            '''"
            />
            <path
              d="M696.380235 474.503529a15.811765 15.811765 0 0 1 0 31.62353H652.348235v28.220235h43.971765a15.811765 15.811765 0 1 1 0 31.563294h-59.813647a15.811765 15.811765 0 0 1-15.721412-15.781647V430.501647c0-8.643765 7.077647-15.781647 15.811765-15.781647h59.813647a15.781647 15.781647 0 1 1-0.060235 31.593412H652.348235v28.190117h43.971765z m-96.677647 75.625412a15.781647 15.781647 0 0 1-15.811764 15.721412 15.480471 15.480471 0 0 1-12.8-6.264471L509.891765 476.400941v73.728a15.811765 15.811765 0 0 1-31.533177 0V430.501647c0-8.643765 6.987294-15.691294 15.661177-15.751529 4.879059 0 9.396706 2.620235 12.40847 6.384941l61.741177 83.486117v-74.089411c0-8.673882 7.047529-15.811765 15.781647-15.811765 8.643765 0 15.781647 7.137882 15.781647 15.781647v119.627294z m-143.962353 0a15.841882 15.841882 0 0 1-15.781647 15.781647 15.811765 15.811765 0 0 1-15.721412-15.781647V430.501647c0-8.643765 7.047529-15.781647 15.781648-15.781647 8.673882 0 15.751529 7.137882 15.751529 15.781647v119.627294z m-61.801411 15.781647H334.095059a15.902118 15.902118 0 0 1-15.781647-15.781647V430.501647c0-8.643765 7.137882-15.781647 15.781647-15.781647 8.734118 0 15.811765 7.137882 15.811765 15.781647v103.845647H393.938824a15.811765 15.811765 0 0 1 0 31.563294z m418.635294-80.112941c0-134.625882-135.017412-244.254118-300.875294-244.254118C345.840941 241.543529 210.823529 351.171765 210.823529 485.797647c0 120.651294 107.068235 221.726118 251.602824 240.941177 9.818353 2.048 23.160471 6.445176 26.533647 14.757647 3.011765 7.559529 1.987765 19.215059 0.963765 27.105882l-4.126118 25.569882c-1.114353 7.529412-6.023529 29.726118 26.322824 16.173177 32.346353-13.522824 173.387294-102.249412 236.574117-174.893177 43.218824-47.344941 63.879529-95.864471 63.87953-149.62447z"
              fill="''' +
            getColor(1, color, colors, '#B7B7B7') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_mail:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M512 0c282.774588 0 512 229.225412 512 512s-229.225412 512-512 512S0 794.774588 0 512 229.225412 0 512 0z m0 30.117647C245.850353 30.117647 30.117647 245.850353 30.117647 512s215.732706 481.882353 481.882353 481.882353 481.882353-215.732706 481.882353-481.882353S778.149647 30.117647 512 30.117647z"
              fill="''' +
            getColor(0, color, colors, '#B7B7B7') +
            '''"
            />
            <path
              d="M782.576941 670.358588c0 11.866353-3.343059 22.889412-8.734117 32.587294l-170.977883-191.337411 169.140706-147.998118c6.595765 10.450824 10.541176 22.708706 10.541177 35.960471v270.787764zM511.759059 546.334118L747.128471 340.389647A66.800941 66.800941 0 0 0 714.872471 331.896471H308.645647c-11.745882 0-22.618353 3.252706-32.225882 8.523294L511.728941 546.334118z m65.596235-12.438589L522.902588 581.571765a16.896 16.896 0 0 1-22.287059 0l-54.512941-47.676236-173.17647 193.746824a66.861176 66.861176 0 0 0 35.719529 10.420706h406.226824c13.131294 0 25.298824-3.915294 35.689411-10.420706l-173.17647-193.746824zM251.482353 363.610353C244.916706 374.061176 240.941176 386.319059 240.941176 399.570824v270.787764c0 11.866353 3.312941 22.889412 8.704 32.587294l170.977883-191.367529L251.482353 363.610353z"
              fill="''' +
            getColor(1, color, colors, '#B7B7B7') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_guanbi:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M997.903723 155.113334A90.136242 90.136242 0 0 0 870.371738 27.808679L513.12305 384.318546 155.988026 27.751846a90.136242 90.136242 0 1 0-127.588817 127.304656L385.591065 511.736866 28.399209 868.360398a90.136242 90.136242 0 1 0 127.531985 127.361487l357.191856-356.566699 357.191856 356.623532a90.136242 90.136242 0 0 0 127.531985-127.41832L640.768699 511.736866l357.191857-356.623532z"
              fill="''' +
            getColor(0, color, colors, '#FFFFFF') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_tongzhi:
        svgXml = '''
          <svg viewBox="0 0 1170 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M643.657143 18.432L334.360381 202.313143v585.142857l309.296762 183.929905c58.514286 33.450667 108.690286 8.338286 108.690286-58.514286V76.946286c0-66.852571-50.176-100.303238-108.690286-58.514286zM0 327.728762v334.360381c0 66.852571 58.514286 125.366857 125.366857 125.366857h125.415619v-585.142857H125.318095C58.514286 202.361905 0 260.87619 0 327.728762z m1128.496762 125.366857h-167.204572c-25.063619 0-41.788952 16.725333-41.788952 41.788952 0 25.112381 16.725333 41.837714 41.788952 41.837715h167.204572c25.063619 0 41.788952-16.725333 41.788952-41.837715 0-25.063619-16.725333-41.788952-41.788952-41.788952z m-25.063619 426.325333l-142.140953-83.577904c-16.725333-8.387048-41.788952-8.387048-58.514285 16.725333-8.338286 16.725333-8.338286 41.788952 16.725333 58.514286l142.092191 83.577904c16.725333 8.338286 41.837714 8.338286 58.514285-16.725333 8.387048-16.725333 0-50.127238-16.676571-58.514286zM952.953905 193.974857l142.09219-83.577905c16.725333-8.387048 25.063619-33.450667 16.725334-58.514285-8.338286-16.725333-33.450667-25.112381-50.176-16.725334l-142.092191 83.577905c-16.725333 8.387048-25.063619 33.450667-16.725333 58.514286 8.387048 16.725333 33.450667 25.063619 50.176 16.725333z"
              fill="''' +
            getColor(0, color, colors, '#FFFFFF') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_steam_1:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M510.976 0.979478C253.417739 0.979478 42.25113 199.590957 22.26087 452.073739l262.900869 108.633044a138.462609 138.462609 0 0 1 78.135652-24.130783c2.582261 0 5.12 0.178087 7.702261 0.26713l116.914087-169.316173v-2.404174a185.07687 185.07687 0 0 1 184.898783-184.898783 185.210435 185.210435 0 0 1 184.898782 185.032348 185.121391 185.121391 0 0 1-184.898782 184.943304h-4.274087l-166.600348 118.962087c0 2.137043 0.133565 4.274087 0.133565 6.500174a138.640696 138.640696 0 0 1-138.551652 138.818783 139.442087 139.442087 0 0 1-136.102957-111.482435L39.17913 625.085217c58.323478 205.868522 247.273739 356.797217 471.79687 356.797218 270.825739 0 490.406957-219.625739 490.406957-490.451478 0-270.870261-219.625739-490.451478-490.406957-490.451479zM329.549913 745.20487l-60.237913-24.932174c10.685217 22.216348 29.206261 40.870957 53.737739 51.110956a104.269913 104.269913 0 0 0 136.370087-135.835826 104.091826 104.091826 0 0 0-133.030956-57.789217l62.241391 25.778087a76.755478 76.755478 0 0 1-59.035826 141.668174h-0.044522z m466.543304-380.215653a123.236174 123.236174 0 1 0-246.472347 0 123.236174 123.236174 0 0 0 246.472347 0z m-215.485217-0.178087a92.605217 92.605217 0 1 1 185.121391 0 92.605217 92.605217 0 0 1-185.165913 0z"
              fill="''' +
            getColor(0, color, colors, '#656B70') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_download_1:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M512 512m-512 0a512 512 0 1 0 1024 0 512 512 0 1 0-1024 0Z"
              fill="''' +
            getColor(0, color, colors, '#73C1E5') +
            '''"
            />
            <path
              d="M715.666286 703.804952H306.005333a25.61219 25.61219 0 1 0 0 51.248762h409.721905a25.61219 25.61219 0 1 0-0.060952-51.248762z m-222.96381-67.510857a25.660952 25.660952 0 0 0 36.254476 0L673.840762 491.398095a25.539048 25.539048 0 0 0 0-36.181333 25.539048 25.539048 0 0 0-36.193524 0l-101.180952 101.180952V294.15619a25.61219 25.61219 0 1 0-51.260953 0v262.265905l-101.12-101.180952a25.539048 25.539048 0 0 0-36.193523 0 25.539048 25.539048 0 0 0 0 36.181333l144.822857 144.88381z"
              fill="''' +
            getColor(1, color, colors, '#FFFFFF') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_more_1:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M512 512m-512 0a512 512 0 1 0 1024 0 512 512 0 1 0-1024 0Z"
              fill="''' +
            getColor(0, color, colors, '#CCCCCC') +
            '''"
            />
            <path
              d="M316.952381 512m-48.761905 0a48.761905 48.761905 0 1 0 97.52381 0 48.761905 48.761905 0 1 0-97.52381 0Z"
              fill="''' +
            getColor(1, color, colors, '#FFFFFF') +
            '''"
            />
            <path
              d="M512 512m-48.761905 0a48.761905 48.761905 0 1 0 97.52381 0 48.761905 48.761905 0 1 0-97.52381 0Z"
              fill="''' +
            getColor(2, color, colors, '#FFFFFF') +
            '''"
            />
            <path
              d="M707.047619 512m-48.761905 0a48.761905 48.761905 0 1 0 97.52381 0 48.761905 48.761905 0 1 0-97.52381 0Z"
              fill="''' +
            getColor(3, color, colors, '#FFFFFF') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_facebook_1:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M512 512m-512 0a512 512 0 1 0 1024 0 512 512 0 1 0-1024 0Z"
              fill="''' +
            getColor(0, color, colors, '#1877F3') +
            '''"
            />
            <path
              d="M643.730286 259.705905v81.188571h-48.323048c-17.639619 0-29.537524 3.705905-35.681524 11.081143s-9.216 18.456381-9.216 33.231238v58.172953h90.148572l-12.007619 91.087238h-78.140953V768h-94.159238V534.467048H377.904762V443.367619h78.445714v-67.072c0-38.144 10.678857-67.730286 32.024381-88.758857 21.333333-21.028571 49.737143-31.548952 85.211429-31.548952 30.147048 0 53.51619 1.231238 70.144 3.705904z"
              fill="''' +
            getColor(1, color, colors, '#FFFFFF') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_share_icon:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M609.445161 975.673806h-227.394064C180.488258 975.673806 16.516129 811.73471 16.516129 610.171871v-227.427097C16.516129 181.181935 180.488258 17.209806 382.051097 17.209806h63.653161v81.226323h-63.653161c-156.771097 0-284.308645 127.537548-284.308645 284.308645v227.427097c0 156.738065 127.537548 284.275613 284.308645 284.275613h227.427097c156.738065 0 284.275613-127.504516 284.275612-284.275613v-65.965419h81.259355v65.965419c0 201.562839-164.005161 365.501935-365.534967 365.501935"
              fill="''' +
            getColor(0, color, colors, '#000000') +
            '''"
            />
            <path
              d="M975.013161 398.03871h-81.259355V97.511226H607.793548V16.251871h367.252646z"
              fill="''' +
            getColor(1, color, colors, '#000000') +
            '''"
            />
            <path
              d="M965.070452 81.19329L528.582194 517.714581l-57.443097-57.443097L907.660387 23.783226z"
              fill="''' +
            getColor(2, color, colors, '#000000') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_line:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M512 512m-512 0a512 512 0 1 0 1024 0 512 512 0 1 0-1024 0Z"
              fill="''' +
            getColor(0, color, colors, '#06C755') +
            '''"
            />
            <path
              d="M676.181333 463.981714a14.09219 14.09219 0 0 1 0 28.16h-39.18019v25.112381h39.18019a14.06781 14.06781 0 1 1 0 28.111238h-53.272381a14.09219 14.09219 0 0 1-14.006857-14.043428v-106.520381c0-7.704381 6.302476-14.06781 14.06781-14.06781h53.272381a14.06781 14.06781 0 1 1-0.060953 28.135619h-39.18019v25.112381h39.18019z m-86.064762 67.340191a14.06781 14.06781 0 0 1-14.09219 14.006857 13.799619 13.799619 0 0 1-11.398095-5.583238L510.086095 465.67619v65.633524a14.06781 14.06781 0 0 1-28.062476 0v-106.520381a13.994667 13.994667 0 0 1 13.933714-14.019047c4.352 0 8.374857 2.31619 11.044572 5.668571l54.979047 74.361905v-66.011429c0-7.704381 6.290286-14.06781 14.055619-14.067809a14.140952 14.140952 0 0 1 14.06781 14.067809v106.520381z m-128.195047 0a14.104381 14.104381 0 0 1-14.08 14.043428 14.09219 14.09219 0 0 1-14.006857-14.043428v-106.520381c0-7.704381 6.302476-14.06781 14.067809-14.06781 7.728762 0 14.019048 6.363429 14.019048 14.06781v106.520381z m-55.052191 14.043428h-53.272381a14.153143 14.153143 0 0 1-14.067809-14.043428v-106.520381a14.140952 14.140952 0 0 1 14.067809-14.06781c7.765333 0 14.055619 6.363429 14.055619 14.06781v92.464762h39.216762a14.06781 14.06781 0 0 1 0 28.099047z m372.796953-71.314285C779.666286 354.133333 659.431619 256.560762 511.744 256.560762 364.04419 256.548571 243.809524 354.133333 243.809524 474.063238c0 107.410286 95.329524 197.412571 224.060952 214.51581 8.728381 1.828571 20.601905 5.753905 23.612953 13.165714 2.681905 6.729143 1.767619 17.115429 0.853333 24.124952l-3.657143 22.77181c-1.01181 6.716952-5.36381 26.477714 23.405714 14.396952 28.830476-12.032 154.428952-91.050667 210.688-155.733333 38.497524-42.179048 56.892952-85.382095 56.892953-133.241905z"
              fill="''' +
            getColor(1, color, colors, '#FFFFFF') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_copy:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M512.006095 512m-512 0a512 512 0 1 0 1024 0 512 512 0 1 0-1024 0Z"
              fill="''' +
            getColor(0, color, colors, '#FB8270') +
            '''"
            />
            <path
              d="M572.239238 456.326095a116.126476 116.126476 0 0 0-11.800381-10.203428h-0.01219a23.466667 23.466667 0 1 0-28.464762 36.961523c2.218667 1.828571 4.388571 3.620571 6.424381 5.656381l1.926095 1.938286c24.32 24.295619 17.066667 66.145524-7.253333 90.465524l-103.801905 103.765333a62.464 62.464 0 0 1-88.185905 0l-1.950476-1.950476a62.378667 62.378667 0 0 1 0-88.161524l45.860571-45.83619a25.490286 25.490286 0 1 0-30.159238-41.057524l-0.036571-0.073143-0.487619 0.451048a25.624381 25.624381 0 0 0-4.85181 4.534857l-47.664762 44.592762c-44.78781 44.824381-44.78781 118.125714 0 162.889143l1.950477 1.950476c44.78781 44.739048 118.064762 44.739048 162.864761 0l103.753143-103.801905c44.739048-44.78781 48.518095-115.44381 3.791238-160.219428l-1.901714-1.901715z"
              fill="''' +
            getColor(1, color, colors, '#FFFFFF') +
            '''"
            />
            <path
              d="M721.80419 304.128l-1.926095-1.938286c-44.8-44.8-118.076952-44.8-162.864762 0l-103.765333 103.789715c-44.8 44.8-47.262476 109.470476-2.462476 154.307047l1.901714 1.865143c2.03581 2.03581 4.144762 3.961905 6.302476 5.790476 1.560381 1.743238 3.388952 3.242667 5.424762 4.412953l0.048762 0.048762a22.150095 22.150095 0 0 0 30.976-28.854858c-2.925714-6.582857-8.411429-10.581333-12.190476-14.384762l-1.901714-1.865142c-24.33219-24.33219-15.09181-59.66019 9.22819-83.992381l103.826286-103.753143a62.354286 62.354286 0 0 1 88.137143 0l1.950476 1.901714a62.427429 62.427429 0 0 1 0 88.198095l-45.714286 45.738667a25.283048 25.283048 0 1 0 28.281905 41.862095l0.085333 0.146286 0.707048-0.658286c2.194286-1.462857 4.132571-3.254857 5.766095-5.302857l48.152381-44.446476c44.836571-44.8 44.836571-118.076952 0.036571-162.864762z"
              fill="''' +
            getColor(2, color, colors, '#FFFFFF') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_shop_off_1:
        svgXml = '''
          <svg viewBox="0 0 1070 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M840.541091 69.818182H273.291636a104.261818 104.261818 0 0 0-97.675636 66.699636L82.222545 375.412364a182.248727 182.248727 0 0 0 17.035637 165.399272c31.557818 48.500364 82.385455 77.777455 139.636363 80.360728a185.483636 185.483636 0 0 0 156.090182-72.331637 185.669818 185.669818 0 0 0 147.665455 72.564364 186.577455 186.577455 0 0 0 149.504-75.333818 186.600727 186.600727 0 0 0 149.504 75.333818 184.459636 184.459636 0 0 0 113.873454-38.842182c57.344-44.381091 81.361455-121.995636 59.810909-193.163636L940.916364 144.267636A104.261818 104.261818 0 0 0 840.541091 69.818182m0 83.781818a20.48 20.48 0 0 1 20.200727 14.987636l74.379637 245.108364c11.589818 38.120727-0.861091 79.36-30.813091 102.562909a100.165818 100.165818 0 0 1-62.650182 21.341091 103.005091 103.005091 0 0 1-82.269091-41.541818l-67.234909-90.368-67.234909 90.368a103.051636 103.051636 0 0 1-82.269091 41.541818 101.352727 101.352727 0 0 1-81.175273-39.749818l-66.490182-86.737455-66.490182 86.737455A101.376 101.376 0 0 1 247.296 537.6c-1.210182 0-2.443636 0-4.608-0.116364-30.347636-1.373091-56.32-16.430545-73.216-42.379636a98.257455 98.257455 0 0 1-9.216-89.181091L253.626182 167.051636a20.503273 20.503273 0 0 1 19.665454-13.451636h567.249455"
              fill="''' +
            getColor(0, color, colors, '#303135') +
            '''"
            />
            <path
              d="M279.272727 256m41.890909 0l451.490909 0q41.890909 0 41.89091 41.890909l0 0q0 41.890909-41.89091 41.890909l-451.490909 0q-41.890909 0-41.890909-41.890909l0 0q0-41.890909 41.890909-41.890909Z"
              fill="''' +
            getColor(1, color, colors, '#85889C') +
            '''"
            />
            <path
              d="M839.842909 960.698182H253.137455a128.861091 128.861091 0 0 1-128.721455-128.698182v-161.396364c0-17.221818 13.986909-31.208727 31.208727-31.208727 17.175273 0 31.162182 13.963636 31.162182 31.185455v161.419636a66.397091 66.397091 0 0 0 66.350546 66.327273h586.705454a66.397091 66.397091 0 0 0 66.327273-66.327273v-161.396364a31.185455 31.185455 0 1 1 62.347636 0v161.396364c0 70.958545-57.716364 128.698182-128.674909 128.698182"
              fill="''' +
            getColor(2, color, colors, '#303135') +
            '''"
            />
            <path
              d="M155.624727 649.867636a20.712727 20.712727 0 0 0-20.712727 20.736V832a118.341818 118.341818 0 0 0 118.225455 118.225455h586.705454a118.318545 118.318545 0 0 0 118.202182-118.225455V670.603636a20.712727 20.712727 0 1 0-41.425455 0V832a76.869818 76.869818 0 0 1-76.8 76.823273H253.137455c-42.356364 0-76.8-34.443636-76.8-76.8V670.580364a20.712727 20.712727 0 0 0-20.712728-20.712728M839.842909 971.170909H253.137455a139.357091 139.357091 0 0 1-139.17091-139.170909V670.580364c0-22.993455 18.711273-41.658182 41.658182-41.658182 22.993455 0 41.658182 18.664727 41.658182 41.658182V832a55.947636 55.947636 0 0 0 55.854546 55.877818h586.705454c30.836364 0 55.854545-25.088 55.854546-55.854545V670.580364c0-22.993455 18.711273-41.658182 41.658181-41.658182 22.993455 0 41.658182 18.664727 41.658182 41.658182V832A139.333818 139.333818 0 0 1 839.842909 971.170909"
              fill="''' +
            getColor(3, color, colors, '#303135') +
            '''"
            />
            <path
              d="M302.545455 628.363636m69.818181 0l558.545455 0q69.818182 0 69.818182 69.818182l0 232.727273q0 69.818182-69.818182 69.818182l-558.545455 0q-69.818182 0-69.818181-69.818182l0-232.727273q0-69.818182 69.818181-69.818182Z"
              fill="''' +
            getColor(4, color, colors, '#FFFFFF') +
            '''"
            />
            <path
              d="M386.304 661.341091h532.782545a46.545455 46.545455 0 0 1 46.545455 46.545454v212.549819a46.545455 46.545455 0 0 1-46.545455 46.545454H386.304a46.545455 46.545455 0 0 1-46.545455-46.545454V707.886545a46.545455 46.545455 0 0 1 46.545455-46.545454z"
              fill="''' +
            getColor(5, color, colors, '#BABABA') +
            '''"
            />
            <path
              d="M502.481455 907.636364c25.181091 0 45.358545-8.238545 60.555636-24.738909 15.36-16.64 23.04-39.307636 23.04-68.00291 0-28.369455-7.610182-50.594909-22.807273-66.699636-15.197091-16.058182-35.444364-24.133818-60.788363-24.133818-25.320727 0-45.591273 8.005818-60.788364 24.017454C426.496 764.090182 418.909091 786.385455 418.909091 814.894545c0 28.695273 7.633455 51.339636 22.923636 67.886546C457.076364 899.351273 477.323636 907.636364 502.458182 907.636364z m0-36.608c-11.915636 0-21.410909-5.073455-28.416-15.220364-6.865455-10.146909-10.309818-23.784727-10.309819-40.913455 0-17.105455 3.444364-30.487273 10.309819-40.052363 6.865455-9.588364 16.337455-14.382545 28.416-14.382546 12.101818 0 21.620364 4.817455 28.555636 14.498909 6.958545 9.658182 10.426182 22.993455 10.426182 39.936 0 17.128727-3.514182 30.766545-10.542546 40.913455-7.028364 10.146909-16.523636 15.220364-28.439272 15.220364z m161.28 33.28V836.770909h62.254545V801.349818h-62.254545V762.600727h72.564363V727.156364h-104.657454L614.004364 721.454545l5.888 17.128728v165.725091h43.869091z m148.06109 0V836.770909h62.254546V801.349818h-62.254546V762.600727H884.363636V727.156364h-104.657454L762.065455 721.454545l5.864727 17.128728v165.725091h43.892363z"
              fill="''' +
            getColor(6, color, colors, '#FFFFFF') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_shop_on:
        svgXml = '''
          <svg viewBox="0 0 1097 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M870.974761 0.001021H248.72958a114.370165 114.370165 0 0 0-107.145442 73.166271L39.136041 335.223039a199.918028 199.918028 0 0 0 18.687268 181.434992c34.617398 53.20255 90.372854 85.318101 153.174329 88.151826a203.466566 203.466566 0 0 0 171.22337-79.344302 203.670799 203.670799 0 0 0 161.981852 79.599593 204.666432 204.666432 0 0 0 163.998648-82.63755 204.691961 204.691961 0 0 0 163.998648 82.63755 202.343288 202.343288 0 0 0 124.913665-42.607992c62.903591-48.683907 89.249575-133.823305 65.60967-211.891155L981.081574 81.668467A114.370165 114.370165 0 0 0 870.974761 0.001021m0 91.904597a22.465568 22.465568 0 0 1 22.15922 16.440712l81.590859 268.872004c12.713469 41.816592-0.944575 87.054077-33.800469 112.506545a109.877052 109.877052 0 0 1-68.724215 23.410143 112.991596 112.991596 0 0 1-90.245209-45.569363l-73.753439-99.12932-73.753439 99.12932a113.042654 113.042654 0 0 1-90.245209 45.569363 111.179033 111.179033 0 0 1-89.045343-43.603626l-72.936509-95.146787-72.93651 95.146787A111.204563 111.204563 0 0 1 220.213626 513.135022c-1.327511 0-2.680551 0-5.054753-0.127645-33.289887-1.506214-61.780313-18.023513-80.314406-46.488409a107.783669 107.783669 0 0 1-10.109505-97.827338L227.157529 106.661412a22.491097 22.491097 0 0 1 21.572051-14.755794h622.245181"
              fill="''' +
            getColor(0, color, colors, '#303135') +
            '''"
            />
            <path
              d="M255.290548 204.233459m45.952298 0l495.263662 0q45.952299 0 45.952299 45.952299l0 0q0 45.952299-45.952299 45.952298l-495.263662 0q-45.952299 0-45.952298-45.952298l0 0q0-45.952299 45.952298-45.952299Z"
              fill="''' +
            getColor(1, color, colors, '#85889C') +
            '''"
            />
            <path
              d="M870.208889 977.253237H226.621419a141.354376 141.354376 0 0 1-141.201202-141.175673v-177.043994c0-18.891501 15.342962-34.234462 34.234463-34.234463 18.840442 0 34.183404 15.317433 34.183404 34.208934v177.069523a72.834393 72.834393 0 0 0 72.783335 72.757807h643.58747a72.834393 72.834393 0 0 0 72.757807-72.757807v-177.043994a34.208933 34.208933 0 1 1 68.392337 0v177.043994c0 77.838088-63.312056 141.175673-141.150144 141.175673"
              fill="''' +
            getColor(2, color, colors, '#303135') +
            '''"
            />
            <path
              d="M119.65468 636.287182a22.720859 22.720859 0 0 0-22.720859 22.746388V836.077564a129.815243 129.815243 0 0 0 129.687598 129.687599h643.58747a129.789714 129.789714 0 0 0 129.66207-129.687599V659.03357a22.720859 22.720859 0 1 0-45.441718 0V836.077564a84.322468 84.322468 0 0 1-84.245881 84.27141H226.621419c-46.46288 0-84.245881-37.783001-84.245881-84.24588V659.008041a22.720859 22.720859 0 0 0-22.720858-22.720859M870.208889 988.741312H226.621419a152.86798 152.86798 0 0 1-152.663747-152.663748V659.008041c0-25.222706 20.52536-45.697008 45.697008-45.697008 25.222706 0 45.697008 20.474302 45.697008 45.697008V836.077564a61.371848 61.371848 0 0 0 61.269731 61.295261h643.58747c33.825998 0 61.269731-27.520321 61.269732-61.269731V659.008041c0-25.222706 20.52536-45.697008 45.697008-45.697008 25.222706 0 45.697008 20.474302 45.697008 45.697008V836.077564A152.842451 152.842451 0 0 1 870.208889 988.741312"
              fill="''' +
            getColor(3, color, colors, '#303135') +
            '''"
            />
            <path
              d="M357.406767 612.698335m76.587164 0l561.639205 0q76.587164 0 76.587164 76.587165l0 255.290547q0 76.587164-76.587164 76.587164l-561.639205 0q-76.587164 0-76.587164-76.587164l0-255.290547q0-76.587164 76.587164-76.587165Z"
              fill="''' +
            getColor(4, color, colors, '#FFFFFF') +
            '''"
            />
            <path
              d="M433.993931 638.22739h538.663055a51.05811 51.05811 0 0 1 51.05811 51.05811v233.156857a51.05811 51.05811 0 0 1-51.05811 51.058109H433.993931a51.05811 51.05811 0 0 1-51.05811-51.058109V689.2855a51.05811 51.05811 0 0 1 51.05811-51.05811z"
              fill="''' +
            getColor(5, color, colors, '#30AF50') +
            '''"
            />
            <path
              d="M911.872307 919.046992l-6.841787-18.534093V720.992586h-48.35203v63.618404c0 10.977494 2.297615 34.591869 6.841787 70.817598l-68.851861-123.356393-1.991266-16.74706-17.615048 5.667451H750.55421L730.130966 714.814554l6.816258 18.534094v179.520313h48.352029V849.250557c0-6.867316-0.357407-14.168625-1.123278-21.8784a572.871989 572.871989 0 0 0-2.859254-28.08196l-2.552906-20.857238 68.545512 123.356392 2.297615 16.49177 17.359758-5.41216h24.431305l20.499831 6.178031z m-304.306333-2.552905c29.205239 0 52.640911-8.935169 70.281488-26.805508 17.81928-18.023513 26.72892-42.582463 26.72892-73.651323 0-30.736982-8.833053-54.810881-26.4481-72.247224-17.640577-17.436344-41.152836-26.141752-70.562308-26.141753-29.358413 0-52.896201 8.679879-70.536778 26.014107C519.414148 761.022143 510.581095 785.121571 510.581095 816.037256c0 31.06886 8.858582 55.576752 26.601275 73.523678 17.717164 17.946925 41.203894 26.907624 70.383604 26.907624z m0-39.672151c-13.836748 0-24.83977-5.514276-32.983539-16.49177-7.965065-10.977494-11.947598-25.758816-11.947597-44.29291 0-18.559623 3.982533-33.009068 11.947597-43.399393 7.965065-10.390325 18.968088-15.572723 32.983539-15.572723 14.04098 0 25.095061 5.233456 33.136713 15.700369 8.067181 10.466912 12.100772 24.890828 12.100772 43.271747 0 18.534094-4.084649 33.289887-12.253946 44.29291-8.118239 10.977494-19.146791 16.491769-32.983539 16.49177z"
              fill="''' +
            getColor(6, color, colors, '#FFFFFF') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_gaiming_01:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M512 512m-512 0a512 512 0 1 0 1024 0 512 512 0 1 0-1024 0Z"
              fill="''' +
            getColor(0, color, colors, '#000000') +
            '''"
              fill-opacity=".5"
            />
            <path
              d="M572.928 744.8064a56.064 56.064 0 1 1-112.128 0V488.448a56.0128 56.0128 0 1 1 112.128 0v256.3584zM572.928 328.0896a56.0128 56.0128 0 1 1-112.128 0v-16.0256a56.0128 56.0128 0 1 1 112.128 0v16.0256z"
              fill="''' +
            getColor(1, color, colors, '#FF6B10') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_gaiming_02:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M512 512m-472.615385 0a472.615385 472.615385 0 1 0 945.23077 0 472.615385 472.615385 0 1 0-945.23077 0Z"
              fill="''' +
            getColor(0, color, colors, '#FF6B10') +
            '''"
            />
            <path
              d="M568.280615 726.921846a51.712 51.712 0 1 1-103.542153 0v-236.701538a51.712 51.712 0 1 1 103.542153 0v236.701538zM568.280615 342.252308a51.712 51.712 0 1 1-103.542153 0v-14.808616a51.712 51.712 0 1 1 103.542153 0v14.808616z"
              fill="''' +
            getColor(1, color, colors, '#FFFFFF') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_riqi:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M888.9 1024H135.1c-74.4 0-135-60.6-135-135V225c0-74.4 60.6-135 135-135h753.7c74.4 0 135 60.6 135 135v664c0.1 74.4-60.5 135-134.9 135zM135.1 180c-24.8 0-45 20.2-45 45v664c0 24.8 20.2 45 45 45h753.7c24.8 0 45-20.2 45-45V225c0-24.8-20.2-45-45-45H135.1z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
            <path
              d="M302.5 271c-24.9 0-45-20.1-45-45V47c0-24.9 20.1-45 45-45s45 20.1 45 45v179c0 24.9-20.1 45-45 45zM721.5 271c-24.9 0-45-20.1-45-45V47c0-24.9 20.1-45 45-45s45 20.1 45 45v179c0 24.9-20.1 45-45 45zM45 336h934v90H45z"
              fill="''' +
            getColor(1, color, colors, '#333333') +
            '''"
            />
            <path
              d="M538 661h-52c-24.9 0-45-20.1-45-45s20.1-45 45-45h52c24.9 0 45 20.1 45 45s-20.1 45-45 45zM778.5 661h-52c-24.9 0-45-20.1-45-45s20.1-45 45-45h52c24.9 0 45 20.1 45 45s-20.1 45-45 45zM297.5 661h-52c-24.9 0-45-20.1-45-45s20.1-45 45-45h52c24.9 0 45 20.1 45 45s-20.1 45-45 45zM538 811h-52c-24.9 0-45-20.1-45-45s20.1-45 45-45h52c24.9 0 45 20.1 45 45s-20.1 45-45 45zM778.5 811h-52c-24.9 0-45-20.1-45-45s20.1-45 45-45h52c24.9 0 45 20.1 45 45s-20.1 45-45 45zM297.5 811h-52c-24.9 0-45-20.1-45-45s20.1-45 45-45h52c24.9 0 45 20.1 45 45s-20.1 45-45 45z"
              fill="''' +
            getColor(2, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_kuaisushengjix:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M512 832.32a32 32 0 0 1 32 32v64a32 32 0 1 1-64 0v-64a32 32 0 0 1 32-32z m128 0a32 32 0 0 1 32 32v64a32 32 0 1 1-64 0v-64a32 32 0 0 1 32-32z m-256 0a32 32 0 0 1 32 32v64a32 32 0 1 1-64 0v-64a32 32 0 0 1 32-32zM512 64c126.88 0 252.672 126.336 252.672 362.048v4.608c61.44 30.816 99.328 91.04 99.328 158.944 0 65.152-30.624 117.28-91.872 156.352a32 32 0 0 1-47.168-15.68l-4.096-10.88a31.68 31.68 0 0 0-51.84-11.488l-42.368 41.6a64 64 0 0 1-44.8 18.272H442.24a64 64 0 0 1-44.96-18.464l-42.016-41.504a30.752 30.752 0 0 0-50.592 11.584l-3.68 10.336a32 32 0 0 1-47.104 16.384C191.296 707.008 160 654.848 160 589.6c0-67.552 37.568-129.152 96.32-158.976v-4.64C256.32 161.792 385.12 64 512 64z m0 64c-112.256 0-191.68 94.976-191.68 297.984v43.904l-35.04 17.792C248 506.592 224 546.144 224 589.6c0 31.968 11.008 58.112 35.616 80.992a94.752 94.752 0 0 1 140.64-8.32l42.016 41.504h139.584l42.368-41.568a95.68 95.68 0 0 1 141.44 8.16c23.68-22.72 34.336-48.832 34.336-80.768 0-43.392-23.936-81.632-64-101.728l-35.328-17.696v-44.128C700.672 240.64 613.376 128 512 128z m0 96c70.592 0 128 57.408 128 128s-57.408 128-128 128-128-57.408-128-128 57.408-128 128-128z m0 64c-35.264 0-64 28.736-64 64 0 35.264 28.736 64 64 64 35.264 0 64-28.736 64-64 0-35.264-28.736-64-64-64z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_jinzhi:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M258.4 332.8c-99.6 140.1-66.8 334.4 73.2 434 108 76.8 252.8 76.8 360.8 0l-434-434z m73.2-73.3l434 434c99.6-140.1 66.9-334.4-73.2-434-108-76.8-252.8-76.8-360.8 0zM512 928.1c-229.2 0-414.9-185.8-414.9-414.9s185.7-415 414.9-415 414.9 185.8 414.9 415S741.2 928.1 512 928.1z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_chenggong:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M512 32c265.104 0 480 214.896 480 480 0 265.104-214.896 480-480 480C246.896 992 32 777.104 32 512 32 246.896 246.896 32 512 32z m229.856 318.944a43.632 43.632 0 0 0-61.696-0.16l-237.44 236.16-105.584-105.552-2.768-2.56a43.648 43.648 0 0 0-58.944 64.272l136.352 136.352 2.768 2.56c17.12 14.4 42.72 13.6 58.88-2.48l268.272-266.88 2.56-2.768a43.648 43.648 0 0 0-2.4-58.944z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_shibai:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M512 32c265.104 0 480 214.896 480 480 0 265.104-214.896 480-480 480C246.896 992 32 777.104 32 512 32 246.896 246.896 32 512 32z m200.56 279.44a43.632 43.632 0 0 0-61.712 0L512 450.272l-138.832-138.832-2.4-2.224a43.632 43.632 0 0 0-59.312 63.936l138.848 138.832-138.848 138.88-2.224 2.368a43.632 43.632 0 0 0 63.936 59.328L512 573.696l138.848 138.88 2.4 2.208a43.632 43.632 0 0 0 59.312-63.936L573.712 512l138.848-138.848 2.224-2.4a43.632 43.632 0 0 0-2.224-59.312z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_more_2:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M119.466667 529.066667m-119.466667 0a119.466667 119.466667 0 1 0 238.933333 0 119.466667 119.466667 0 1 0-238.933333 0Z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
            <path
              d="M512 529.066667m-119.466667 0a119.466667 119.466667 0 1 0 238.933334 0 119.466667 119.466667 0 1 0-238.933334 0Z"
              fill="''' +
            getColor(1, color, colors, '#333333') +
            '''"
            />
            <path
              d="M904.533333 529.066667m-119.466666 0a119.466667 119.466667 0 1 0 238.933333 0 119.466667 119.466667 0 1 0-238.933333 0Z"
              fill="''' +
            getColor(2, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_steam_unfinished:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M611.290531 391.586909a48.081455 48.081455 0 1 1 96.162909 0 48.081455 48.081455 0 0 1-96.162909 0z m127.394909-79.336727a112.174545 112.174545 0 0 0-190.347636 63.301818L445.867985 530.874182a101.352727 101.352727 0 0 0-40.02909 10.519273L326.78144 479.604364a42.077091 42.077091 0 0 0-51.781818 66.280727l78.056727 61.044364a101.166545 101.166545 0 1 0 197.655273 7.307636l124.695273-111.639273a112.174545 112.174545 0 0 0 63.301818-190.347636h-0.023273zM451.034531 699.392a67.467636 67.467636 0 0 1-67.444364-67.467636l0.046546-1.047273 33.512727 26.181818a42.053818 42.053818 0 0 0 51.781818-66.280727l-31.790545-24.878546a67.467636 67.467636 0 1 1 13.917091 133.492364z m208.314182-227.700364a80.128 80.128 0 1 1 0-160.232727 80.128 80.128 0 0 1 0 160.232727z"
              fill="''' +
            getColor(0, color, colors, '#85889C') +
            '''"
            />
            <path
              d="M527.555258 23.272727c263.493818 0 477.090909 213.597091 477.090909 477.090909S791.049076 977.454545 527.555258 977.454545s-477.090909-213.597091-477.090909-477.090909S264.06144 23.272727 527.555258 23.272727z m0 83.781818c-217.227636 0-393.309091 176.081455-393.309091 393.309091s176.081455 393.309091 393.309091 393.309091c217.204364 0 393.309091-176.081455 393.309091-393.309091S744.759622 107.054545 527.555258 107.054545z"
              fill="''' +
            getColor(1, color, colors, '#121735') +
            '''"
            />
            <path
              d="M768.032349 744.727273m-232.727273 0a232.727273 232.727273 0 1 0 465.454546 0 232.727273 232.727273 0 1 0-465.454546 0Z"
              fill="''' +
            getColor(2, color, colors, '#FFFFFF') +
            '''"
            />
            <path
              d="M768.032349 744.727273m-186.181818 0a186.181818 186.181818 0 1 0 372.363636 0 186.181818 186.181818 0 1 0-372.363636 0Z"
              fill="''' +
            getColor(3, color, colors, '#FF6B10') +
            '''"
            />
            <path
              d="M787.651258 780.567273c-1.326545 14.615273-10.612364 21.434182-19.781818 21.434182-6.795636 0 0 0 0 0-8.680727-1.629091-15.453091-5.352727-18.408727-20.107637l-11.985455-138.007273c0-13.870545 16.872727-26.158545 31.185455-26.158545 14.312727 0 29.719273 12.846545 29.719272 26.693818l-10.705454 136.145455z m-19.712 39.493818a25.925818 25.925818 0 1 0 0 51.851636 25.925818 25.925818 0 0 0 0-51.851636z"
              fill="''' +
            getColor(4, color, colors, '#FFFFFF') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_phone:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M814.545455 46.545455a69.818182 69.818182 0 0 1 69.818181 69.818181v814.545455a69.818182 69.818182 0 0 1-69.818181 69.818182H209.454545a69.818182 69.818182 0 0 1-69.818181-69.818182V116.363636a69.818182 69.818182 0 0 1 69.818181-69.818181h605.09091z m-13.963637 83.781818H223.418182v786.618182h577.163636V130.327273z"
              fill="''' +
            getColor(0, color, colors, '#121735') +
            '''"
            />
            <path
              d="M418.909091 814.545455m34.909091 0l116.363636 0q34.909091 0 34.909091 34.90909l0 0q0 34.909091-34.909091 34.909091l-116.363636 0q-34.909091 0-34.909091-34.909091l0 0q0-34.909091 34.909091-34.90909Z"
              fill="''' +
            getColor(1, color, colors, '#878A9D') +
            '''"
            />
            <path
              d="M162.909091 698.181818h698.181818v83.781818H162.909091z"
              fill="''' +
            getColor(2, color, colors, '#121734') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_help_31:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M517.934545 42.356364c263.493818 0 477.090909 213.597091 477.09091 477.090909s-213.597091 477.090909-477.09091 477.090909-477.090909-213.597091-477.090909-477.090909 213.597091-477.090909 477.090909-477.090909z m0 83.781818c-217.204364 0-393.309091 176.104727-393.30909 393.309091 0 217.227636 176.104727 393.309091 393.30909 393.309091 217.227636 0 393.309091-176.081455 393.309091-393.309091 0-217.204364-176.081455-393.309091-393.309091-393.309091z"
              fill="''' +
            getColor(0, color, colors, '#121735') +
            '''"
            />
            <path
              d="M410.833455 341.457455a131.304727 131.304727 0 0 0-38.4 97.396363h90.530909s4.096-45.265455 45.265454-45.265454a45.288727 45.288727 0 0 1 45.265455 45.265454c0 41.681455-90.530909 65.186909-90.530909 135.796364v29.905454a15.36 15.36 0 0 0 15.36 15.36h59.810909a15.36 15.36 0 0 0 15.36-15.36v-29.905454c0-42.496 90.530909-56.576 90.530909-135.796364a124.416 124.416 0 0 0-135.726546-135.726545 131.165091 131.165091 0 0 0-97.396363 38.4l-0.069818-0.069818zM530.850909 665.134545h-45.265454a22.621091 22.621091 0 0 0-22.644364 22.644364v45.265455c0 12.497455 10.146909 22.621091 22.644364 22.621091h45.265454a22.644364 22.644364 0 0 0 22.621091-22.621091v-45.265455a22.644364 22.644364 0 0 0-23.970909-22.644364h1.349818z"
              fill="''' +
            getColor(1, color, colors, '#000000') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_steam_complete:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M611.290531 391.586909a48.081455 48.081455 0 1 1 96.162909 0 48.081455 48.081455 0 0 1-96.162909 0z m127.394909-79.336727a112.174545 112.174545 0 0 0-190.347636 63.301818L445.867985 530.874182a101.352727 101.352727 0 0 0-40.02909 10.519273L326.78144 479.604364a42.077091 42.077091 0 0 0-51.781818 66.280727l78.056727 61.044364a101.166545 101.166545 0 1 0 197.655273 7.307636l124.695273-111.639273a112.174545 112.174545 0 0 0 63.301818-190.347636h-0.023273zM451.034531 699.392a67.467636 67.467636 0 0 1-67.444364-67.467636l0.046546-1.047273 33.512727 26.181818a42.053818 42.053818 0 0 0 51.781818-66.280727l-31.790545-24.878546a67.467636 67.467636 0 1 1 13.917091 133.492364z m208.314182-227.700364a80.128 80.128 0 1 1 0-160.232727 80.128 80.128 0 0 1 0 160.232727z"
              fill="''' +
            getColor(0, color, colors, '#85889C') +
            '''"
            />
            <path
              d="M527.555258 23.272727c263.493818 0 477.090909 213.597091 477.090909 477.090909S791.049076 977.454545 527.555258 977.454545s-477.090909-213.597091-477.090909-477.090909S264.06144 23.272727 527.555258 23.272727z m0 83.781818c-217.227636 0-393.309091 176.081455-393.309091 393.309091s176.081455 393.309091 393.309091 393.309091c217.204364 0 393.309091-176.081455 393.309091-393.309091S744.759622 107.054545 527.555258 107.054545z"
              fill="''' +
            getColor(1, color, colors, '#121735') +
            '''"
            />
            <path
              d="M768.032349 744.727273m-232.727273 0a232.727273 232.727273 0 1 0 465.454546 0 232.727273 232.727273 0 1 0-465.454546 0Z"
              fill="''' +
            getColor(2, color, colors, '#FFFFFF') +
            '''"
            />
            <path
              d="M768.032349 744.727273m-186.181818 0a186.181818 186.181818 0 1 0 372.363636 0 186.181818 186.181818 0 1 0-372.363636 0Z"
              fill="''' +
            getColor(3, color, colors, '#30AF50') +
            '''"
            />
            <path
              d="M686.97344 730.530909L651.668713 764.276364a304.011636 304.011636 0 0 1 92.532363 78.196363c21.783273-40.96 88.901818-124.741818 121.576728-132.189091-5.259636-21.131636-8.261818-60.741818 0-81.92-39.889455 26.298182-76.660364 76.730182-99.886546 113.245091-15.778909 24.785455-25.297455 43.147636-25.297454 43.147637L686.97344 730.530909z"
              fill="''' +
            getColor(4, color, colors, '#FFFFFF') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_fuzhi:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M512.048762 512m-512 0a512 512 0 1 0 1024 0 512 512 0 1 0-1024 0Z"
              fill="''' +
            getColor(0, color, colors, '#FB8270') +
            '''"
            />
            <path
              d="M591.481905 371.992381H329.045333A60.854857 60.854857 0 0 0 268.190476 432.859429v259.291428a60.854857 60.854857 0 0 0 60.854857 60.879238h262.436572a60.867048 60.867048 0 0 0 60.854857-60.867047V432.859429A60.854857 60.854857 0 0 0 591.481905 371.992381zM526.677333 588.604952h-39.302095v39.302096a27.111619 27.111619 0 0 1-27.111619 27.111619 27.001905 27.001905 0 0 1-27.111619-27.111619V588.617143h-39.314286a27.026286 27.026286 0 0 1-27.099428-27.111619c0-14.969905 12.129524-27.111619 27.099428-27.111619h39.314286v-39.314286a27.026286 27.026286 0 0 1 27.111619-27.111619c14.969905 0 27.111619 12.141714 27.111619 27.111619v39.314286H526.677333c14.982095 0 27.111619 12.141714 27.111619 27.111619a27.026286 27.026286 0 0 1-27.111619 27.111619z"
              fill="''' +
            getColor(1, color, colors, '#FFFFFF') +
            '''"
            />
            <path
              d="M692.955429 268.190476H443.099429a27.12381 27.12381 0 0 0 0 54.223238h249.880381c4.778667 0 8.655238 3.888762 8.667428 8.667429v252.464762a27.12381 27.12381 0 0 0 54.223238 0v-252.464762A62.96381 62.96381 0 0 0 692.955429 268.190476z"
              fill="''' +
            getColor(2, color, colors, '#FFFFFF') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_facebook:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M512 512m-512 0a512 512 0 1 0 1024 0 512 512 0 1 0-1024 0Z"
              fill="''' +
            getColor(0, color, colors, '#1877F3') +
            '''"
            />
            <path
              d="M643.730286 259.705905v81.188571h-48.323048c-17.639619 0-29.537524 3.705905-35.681524 11.081143s-9.216 18.456381-9.216 33.231238v58.172953h90.148572l-12.007619 91.087238h-78.140953V768h-94.159238V534.467048H377.904762V443.367619h78.445714v-67.072c0-38.144 10.678857-67.730286 32.024381-88.758857 21.333333-21.028571 49.737143-31.548952 85.211429-31.548952 30.147048 0 53.51619 1.231238 70.144 3.705904z"
              fill="''' +
            getColor(1, color, colors, '#FFFFFF') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_act_qingchu_full:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M512 1024C229.218462 1024 0 794.781538 0 512S229.218462 0 512 0s512 229.218462 512 512-229.218462 512-512 512z m0-565.326769l-141.390769-141.390769a38.084923 38.084923 0 1 0-53.838769 53.878153l141.390769 141.39077-141.390769 141.390769A38.084923 38.084923 0 1 0 370.609231 707.741538L512 566.350769l141.390769 141.390769a38.084923 38.084923 0 1 0 53.838769-53.838769l-141.390769-141.390769 141.390769-141.390769a38.084923 38.084923 0 0 0-53.838769-53.838769L512 458.673231z"
              fill="''' +
            getColor(0, color, colors, '#88898F') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_shezhi:
        svgXml = '''
          <svg viewBox="0 0 1109 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M1062.6688 647.111111l-139.548444 241.777778A270.279111 270.279111 0 0 1 689.022578 1024h-279.125334a270.279111 270.279111 0 0 1-234.040888-135.111111l-139.576889-241.777778a270.279111 270.279111 0 0 1 0-270.222222l139.576889-241.777778A270.279111 270.279111 0 0 1 409.925689 0h279.125333a270.279111 270.279111 0 0 1 234.069334 135.111111l139.548444 241.777778a270.279111 270.279111 0 0 1 0 270.222222z m-87.751111-50.631111a168.931556 168.931556 0 0 0 2.730667-164.010667l-2.730667-4.920889-139.576889-241.749333a168.931556 168.931556 0 0 0-140.8-84.366222l-5.489778-0.085333h-279.125333a168.931556 168.931556 0 0 0-143.473778 79.758222l-2.816 4.693333-139.548444 241.749333a168.931556 168.931556 0 0 0-2.759111 163.982223l2.759111 4.920889 139.548444 241.749333a168.931556 168.931556 0 0 0 140.8 84.366222l5.489778 0.085333h279.125333a168.931556 168.931556 0 0 0 143.473778-79.758222l2.844444-4.693333 139.548445-241.749333z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
            <path
              d="M549.502578 309.304889a202.695111 202.695111 0 1 1 0 405.390222 202.695111 202.695111 0 0 1 0-405.390222z m0 101.347555a101.347556 101.347556 0 1 0 0 202.695112 101.347556 101.347556 0 0 0 0-202.695112z"
              fill="''' +
            getColor(1, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_xiaoxi:
        svgXml = '''
          <svg viewBox="0 0 1052 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M240.440889 384.711111m48.099555 0l256.455112 0q48.099556 0 48.099555 48.099556l0-0.028445q0 48.099556-48.099555 48.099556l-256.455112 0q-48.099556 0-48.099555-48.099556l0 0.028445q0-48.099556 48.099555-48.099556Z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
            <path
              d="M721.322667 368.668444a64.113778 64.113778 0 1 1 0 128.227556 64.113778 64.113778 0 0 1 0-128.227556z"
              fill="''' +
            getColor(1, color, colors, '#333333') +
            '''"
            />
            <path
              d="M801.450667 0a224.426667 224.426667 0 0 1 224.426666 224.426667v384.682666a224.426667 224.426667 0 0 1-224.426666 224.426667h-146.261334l-246.215111 172.970667a96.170667 96.170667 0 0 1-151.466666-78.677334v-94.321777H224.426667A224.426667 224.426667 0 0 1 0 609.080889V224.426667A224.426667 224.426667 0 0 1 224.426667 0h577.024z m0 96.170667H224.426667A128.227556 128.227556 0 0 0 96.227556 220.444444l-0.056889 3.982223v384.711111A128.227556 128.227556 0 0 0 220.444444 737.28l3.982223 0.056889h33.109333a96.170667 96.170667 0 0 1 96.113778 92.558222l0.056889 3.612445v94.321777l246.243555-172.999111a96.170667 96.170667 0 0 1 50.716445-17.379555l4.551111-0.113778h146.261333a128.227556 128.227556 0 0 0 128.170667-124.245333l0.056889-3.982223V224.398222a128.227556 128.227556 0 0 0-124.216889-128.170666l-3.982222-0.056889z"
              fill="''' +
            getColor(2, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_gengduo:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M512 512m-512 0a512 512 0 1 0 1024 0 512 512 0 1 0-1024 0Z"
              fill="''' +
            getColor(0, color, colors, '#CCCCCC') +
            '''"
            />
            <path
              d="M316.952381 512m-48.761905 0a48.761905 48.761905 0 1 0 97.52381 0 48.761905 48.761905 0 1 0-97.52381 0Z"
              fill="''' +
            getColor(1, color, colors, '#FFFFFF') +
            '''"
            />
            <path
              d="M512 512m-48.761905 0a48.761905 48.761905 0 1 0 97.52381 0 48.761905 48.761905 0 1 0-97.52381 0Z"
              fill="''' +
            getColor(2, color, colors, '#FFFFFF') +
            '''"
            />
            <path
              d="M707.047619 512m-48.761905 0a48.761905 48.761905 0 1 0 97.52381 0 48.761905 48.761905 0 1 0-97.52381 0Z"
              fill="''' +
            getColor(3, color, colors, '#FFFFFF') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_tianjia:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M0 455.111111m56.888889 0l910.222222 0q56.888889 0 56.888889 56.888889l0 0q0 56.888889-56.888889 56.888889l-910.222222 0q-56.888889 0-56.888889-56.888889l0 0q0-56.888889 56.888889-56.888889Z"
              fill="''' +
            getColor(0, color, colors, '#666666') +
            '''"
            />
            <path
              d="M455.111111 0m56.888889 0l0 0q56.888889 0 56.888889 56.888889l0 910.222222q0 56.888889-56.888889 56.888889l0 0q-56.888889 0-56.888889-56.888889l0-910.222222q0-56.888889 56.888889-56.888889Z"
              fill="''' +
            getColor(1, color, colors, '#666666') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_a_promptpay:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M0 0m93.090909 0l837.818182 0q93.090909 0 93.090909 93.090909l0 837.818182q0 93.090909-93.090909 93.090909l-837.818182 0q-93.090909 0-93.090909-93.090909l0-837.818182q0-93.090909 93.090909-93.090909Z"
              fill="''' +
            getColor(0, color, colors, '#1B3663') +
            '''"
            />
            <path
              d="M305.291636 209.454545H639.301818a142.382545 142.382545 0 0 1 142.359273 142.382546v275.874909L977.105455 814.545455H305.291636A142.382545 142.382545 0 0 1 162.909091 672.162909V351.837091A142.382545 142.382545 0 0 1 305.291636 209.454545z"
              fill="''' +
            getColor(1, color, colors, '#FFFFFF') +
            '''"
            />
            <path
              d="M340.875636 547.607273v57.832727c0 19.269818 15.36 34.978909 34.490182 35.560727l1.093818 0.023273h53.410909v102.330182h-129.047272a71.191273 71.191273 0 0 1-71.168-71.191273V547.607273h111.243636z m253.835637 0l-0.139637 0.069818 186.507637 195.677091H501.038545v-102.330182h57.856a35.607273 35.607273 0 0 0 35.560728-34.490182l0.023272-1.093818v-57.856h0.232728z m35.374545-266.961455c39.307636 0 71.168 31.883636 71.168 71.191273v124.485818l-0.116363 0.093091h-106.65891v-57.856a35.607273 35.607273 0 0 0-35.607272-35.607273H501.061818V280.669091h129.047273z m-200.215273 102.330182h-53.410909a35.607273 35.607273 0 0 0-35.560727 34.490182V476.392727h-111.243636v-124.578909c0-39.330909 31.883636-71.214545 71.168-71.214545h129.047272v102.353454z"
              fill="''' +
            getColor(2, color, colors, '#1B3663') +
            '''"
            />
            <path
              d="M594.711273 547.584l-0.139637 0.093091 186.507637 195.677091H501.061818v-102.330182h57.832727a35.607273 35.607273 0 0 0 35.584-34.466909V547.584h0.232728z"
              fill="''' +
            getColor(3, color, colors, '#54A699') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_yinhangqia:
        svgXml = '''
          <svg viewBox="0 0 1299 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M838.301538 792.300308h274.707693v-185.186462h-274.707693z"
              fill="''' +
            getColor(0, color, colors, '#B4B4B4') +
            '''"
            />
            <path
              d="M1204.184615 0a95.704615 95.704615 0 0 1 95.704616 95.704615v832.59077a95.704615 95.704615 0 0 1-95.704616 95.704615H95.704615a95.704615 95.704615 0 0 1-95.704615-95.704615V95.704615A95.704615 95.704615 0 0 1 95.665231 0z m1.181539 419.958154H92.790154v511.606154h1112.576v-511.606154z m0-326.813539H92.790154v139.657847h1112.576V93.144615z"
              fill="''' +
            getColor(1, color, colors, '#B4B4B4') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_balance:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M0 0m93.090909 0l837.818182 0q93.090909 0 93.090909 93.090909l0 837.818182q0 93.090909-93.090909 93.090909l-837.818182 0q-93.090909 0-93.090909-93.090909l0-837.818182q0-93.090909 93.090909-93.090909Z"
              fill="''' +
            getColor(0, color, colors, '#14191E') +
            '''"
            />
            <path
              d="M645.632 256c98.071273 0 155.997091 56.459636 155.997091 153.088h-120.366546v0.977455c-55.854545 0-101.143273 44.125091-101.143272 98.606545 0 54.458182 45.288727 98.629818 101.143272 98.629818h120.366546v8.843637c0 95.394909-57.925818 151.854545-155.997091 151.854545h-256.930909C290.653091 768 232.727273 711.540364 232.727273 616.168727v-208.337454C232.727273 312.459636 290.629818 256 388.724364 256h256.907636z m134.749091 195.490909c11.729455 0 21.248 9.262545 21.248 20.689455v71.982545a21.224727 21.224727 0 0 1-21.271273 20.712727h-96.791273c-28.276364 0.372364-53.015273-18.478545-59.415272-45.381818a56.389818 56.389818 0 0 1 12.334545-46.964363 59.508364 59.508364 0 0 1 44.8-21.061819h99.072z m-85.457455 33.28h-9.355636a21.783273 21.783273 0 0 0-15.36 6.050909 20.712727 20.712727 0 0 0-6.376727 14.894546c0 11.752727 9.681455 21.341091 21.736727 21.457454h9.355636a21.480727 21.480727 0 0 0 21.736728-21.201454 21.480727 21.480727 0 0 0-21.736728-21.224728z m-166.865454-118.062545h-160.581818a21.480727 21.480727 0 0 0-21.736728 20.945454c0 11.729455 9.704727 21.317818 21.76 21.434182h160.535273a21.480727 21.480727 0 0 0 21.76-21.224727 21.457455 21.457455 0 0 0-21.76-21.178182z"
              fill="''' +
            getColor(1, color, colors, '#FFFFFF') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_time_1:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M511.488 1024C229.0176 1024 0 794.9824 0 512.512 0 229.9904 229.0176 1.024 511.488 1.024c282.5216 0 511.488 228.9664 511.488 511.488 0 282.4704-228.9664 511.488-511.488 511.488z m176.4864-394.24l-132.5056-101.376V225.792a43.9808 43.9808 0 0 0-87.9104 0v346.112l167.0144 127.6928a43.9808 43.9808 0 0 0 53.4016-69.8368z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_qiehuan_3:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M68.292871 393.845851H962.55926c6.852918 0 13.627066 0 20.479984-6.852918 6.852918 0 6.852918-6.852918 13.627066-6.852918 13.705836-13.705836 27.332902-34.264589 27.332902-54.902111a62.385183 62.385183 0 0 0-20.479984-48.049194s0-6.774149-6.852918-6.774149L750.906499 23.473213C696.319464-31.507668 614.399527 16.541526 614.399527 98.934078v157.695878H68.292871c-34.18582 0-68.292871 34.343358-68.292871 68.607948C0 359.581262 34.107051 393.845851 68.292871 393.845851z m887.413471 236.30751H61.439953c-6.852918 0-13.627066 0-20.479985 6.852918-6.852918 0-6.852918 6.852918-13.627066 6.852918C13.627066 657.565033 0 678.202555 0 698.761309c0 20.558753 6.852918 34.264589 20.479984 48.049193 0 0 0 6.774149 6.852918 6.774149l245.759811 246.941349c54.587035 54.902112 136.506972 6.852918 136.506972-75.460865V767.369256h546.106657c34.18582 0 68.292871-34.343358 68.29287-68.607947 0-34.343358-34.107051-68.607947-68.29287-68.607948z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_reduce:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M955.733333 0a68.266667 68.266667 0 0 1 68.266667 68.266667v887.466666a68.266667 68.266667 0 0 1-68.266667 68.266667H68.266667a68.266667 68.266667 0 0 1-68.266667-68.266667V68.266667a68.266667 68.266667 0 0 1 68.266667-68.266667h887.466666z m0 68.266667H68.266667v887.466666h887.466666V68.266667z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
            <path
              d="M204.8 477.866667m34.133333 0l546.133334 0q34.133333 0 34.133333 34.133333l0 0q0 34.133333-34.133333 34.133333l-546.133334 0q-34.133333 0-34.133333-34.133333l0 0q0-34.133333 34.133333-34.133333Z"
              fill="''' +
            getColor(1, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_brightness:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M366.458546 924.093217a33.680696 33.680696 0 0 1-8.370087-66.337391l284.961391-73.149217a33.702957 33.702957 0 0 1 16.762435 65.268869L374.850894 923.024696c-2.738087 0.712348-5.565217 1.068522-8.392348 1.068521z m0-104.225391a33.702957 33.702957 0 0 1-8.370087-66.337391l262.477913-67.383652c8.681739-63.599304 26.045217-100.173913 26.846609-101.888a33.613913 33.613913 0 0 1 11.798261-13.490087 273.786435 273.786435 0 0 0 123.547826-229.175653c0-151.195826-122.991304-274.209391-274.209391-274.209391-151.195826 0-274.209391 123.013565-274.209392 274.209391 0 102.310957 56.32 195.428174 147.010783 242.999653a33.680696 33.680696 0 1 1-31.321044 59.65913A340.902957 340.902957 0 0 1 166.956633 341.615304C166.956633 153.243826 320.200459 0 508.549677 0c188.371478 0 341.615304 153.243826 341.615304 341.593043 0 111.705043-54.02713 215.373913-145.096348 279.440696-5.253565 14.06887-15.782957 46.970435-20.101565 94.987131a33.680696 33.680696 0 0 1-25.154783 29.606956L374.850894 818.799304c-2.738087 0.712348-5.565217 1.068522-8.392348 1.068522zM505.477677 1024a152.442435 152.442435 0 0 1-96.656696-34.637913 33.680696 33.680696 0 0 1 42.829913-52.023652 83.767652 83.767652 0 0 0 53.826783 19.277913c19.923478 0 38.578087-6.678261 53.915826-19.344696a33.702957 33.702957 0 0 1 42.874434 51.979131A152.442435 152.442435 0 0 1 505.477677 1024zM462.781329 210.498783c-0.111304 0-0.178087-0.066783-0.289392-0.066783v1.513739c-48.038957 7.078957-85.036522 48.083478-85.036521 98.103652 0 4.897391 0.75687 9.572174 1.446956 14.224696h-1.446956a28.42713 28.42713 0 1 1-56.898783 0c0-1.691826 0.667826-3.116522 0.934957-4.719304-0.400696-3.161043-0.934957-6.255304-0.934957-9.505392 0-76.710957 55.652174-139.241739 128.578783-152.464695 4.118261-2.31513 8.614957-3.984696 13.645913-3.984696a28.42713 28.42713 0 1 1 0 56.898783z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_plus:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M955.733333 0a68.266667 68.266667 0 0 1 68.266667 68.266667v887.466666a68.266667 68.266667 0 0 1-68.266667 68.266667H68.266667a68.266667 68.266667 0 0 1-68.266667-68.266667V68.266667a68.266667 68.266667 0 0 1 68.266667-68.266667h887.466666z m0 68.266667H68.266667v887.466666h887.466666V68.266667z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
            <path
              d="M204.8 477.866667m34.133333 0l546.133334 0q34.133333 0 34.133333 34.133333l0 0q0 34.133333-34.133333 34.133333l-546.133334 0q-34.133333 0-34.133333-34.133333l0 0q0-34.133333 34.133333-34.133333Z"
              fill="''' +
            getColor(1, color, colors, '#333333') +
            '''"
            />
            <path
              d="M546.133333 204.8m0 34.133333l0 546.133334q0 34.133333-34.133333 34.133333l0 0q-34.133333 0-34.133333-34.133333l0-546.133334q0-34.133333 34.133333-34.133333l0 0q34.133333 0 34.133333 34.133333Z"
              fill="''' +
            getColor(2, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_rotate:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M654.202435 716.688696l4.608 0.422956h0.222608a25.577739 25.577739 0 0 1 20.257392 30.163478l-3.094261 16.161392C643.717565 927.98887 584.347826 1024 511.510261 1024c-34.281739 0-83.901217-21.993739-126.352696-125.840696a25.689043 25.689043 0 1 1 47.571478-19.433739l4.496696 10.752c22.706087 52.379826 50.242783 83.366957 74.284522 83.366957 36.285217 0 88.486957-73.149217 117.626435-235.297392a25.577739 25.577739 0 0 1 29.673739-20.435478l-4.608-0.422956z m163.684174-329.015653a26.713043 26.713043 0 0 1 33.257739-17.875478l13.245217 4.296348c103.936 34.949565 158.497391 82.365217 156.048696 135.835826 0 121.766957-263.41287 187.725913-511.488 187.725913h-70.077218l-5.632 82.365218-177.485913-119.696696 194.871653-91.558957-5.632 80.317218h66.515478c285.406609 0 460.354783-79.805217 460.354782-136.570435 0-25.065739-35.84-62.419478-136.080695-91.581217a26.690783 26.690783 0 0 1-17.897739-33.235479z m-349.339826-61.885217c13.913043 0.26713 25.266087 11.197217 26.067478 25.088l-0.311652 4.585739a25.577739 25.577739 0 0 1-24.754087 21.481739l-16.673392 0.512c-237.590261 9.416348-401.719652 78.135652-401.719652 135.056696 0 25.555478 36.819478 63.933217 140.666435 95.120696l0.489739-2.048a25.889391 25.889391 0 0 1-7.657739 51.155478H176.973913C61.373217 621.456696 0 571.837217 0 512.489739c0-119.162435 242.44313-180.535652 468.546783-186.679652z m42.963478-324.786087c102.288696 0 163.661913 185.655652 183.117913 379.547826l81.830956-5.654261-94.118956 192.333913-119.696696-177.485913 79.293218-5.632c-18.921739-205.623652-79.293217-331.954087-130.448696-331.954087-24.531478 0-51.133217 32.723478-75.686957 88.998957a25.6 25.6 0 0 1-33.769739 13.289739l-1.157565-0.512-1.135304-0.512a25.577739 25.577739 0 0 1-11.50887-34.281739l5.053218-11.353044C434.020174 19.812174 479.588174 1.024 511.488 1.024z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_s_3_d:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M318.493257 916.6848c-139.293257-66.121143-239.323429-201.581714-254.507886-362.027886H0C21.767314 817.503086 241.488457 1024 509.864229 1024c9.596343 0 18.783086-0.877714 28.174628-1.492114l-162.581943-162.786743-56.963657 56.963657z m37.975772-278.381714c-8.104229 0-15.5648-1.082514-22.381715-3.627886a50.205257 50.205257 0 0 1-17.086171-10.0352 44.6464 44.6464 0 0 1-10.8544-15.5648 51.697371 51.697371 0 0 1-3.861943-20.0704H246.813257c0 15.36 3.013486 28.818286 8.981943 40.5504 5.968457 11.702857 13.867886 21.533257 23.873829 29.227886 10.0352 7.899429 21.562514 13.633829 34.786742 17.700571 13.224229 4.271543 26.887314 6.173257 41.398858 6.173257 15.798857 0 30.485943-2.135771 44.149028-6.378057a102.692571 102.692571 0 0 0 35.401143-19.017143c10.0352-8.309029 17.729829-18.549029 23.464229-30.72 5.558857-12.141714 8.543086-26.0096 8.543085-41.5744 0-8.338286-1.053257-16.208457-2.984228-23.903085a82.7392 82.7392 0 0 0-9.596343-21.767315 77.824 77.824 0 0 0-17.261714-18.344228 97.952914 97.952914 0 0 0-25.834058-13.458286 90.989714 90.989714 0 0 0 38.385372-31.773257c4.271543-6.378057 7.489829-12.785371 9.596343-19.602286 2.135771-6.846171 3.218286-13.663086 3.218285-20.2752 0-15.5648-2.574629-29.257143-7.694628-40.96a79.2576 79.2576 0 0 0-21.738057-29.432686c-9.391543-7.899429-20.48-13.867886-33.704229-17.934628a145.876114 145.876114 0 0 0-43.944228-6.173257c-15.389257 0-29.666743 2.340571-42.686172 6.816914a100.820114 100.820114 0 0 0-33.499428 18.987886c-9.362286 8.104229-16.618057 17.700571-21.942858 28.789028-5.354057 11.117714-7.899429 23.259429-7.899428 36.278857h55.442286c0-7.255771 1.287314-13.663086 3.861942-19.192685 2.545371-5.763657 6.173257-10.678857 10.6496-14.511543 4.476343-4.066743 10.0352-7.255771 16.208458-9.362286 6.202514-2.165029 13.019429-3.452343 20.2752-3.452343 17.056914 0 29.666743 4.476343 37.975771 13.224229 8.309029 8.777143 12.375771 21.123657 12.375771 36.922514 0 7.665371-1.053257 14.511543-3.423085 20.6848-2.340571 6.202514-5.763657 11.527314-10.4448 16.003657-4.681143 4.476343-10.678857 7.899429-17.495772 10.4448-7.021714 2.574629-15.36 3.861943-24.751543 3.861943h-32.855771v43.710172h32.855771c9.391543 0 17.934629 1.082514 25.3952 3.218285 7.460571 2.135771 13.867886 5.3248 19.192686 10.0352 5.3248 4.476343 9.391543 10.24 12.375772 17.056915a64.365714 64.365714 0 0 1 4.271542 24.312685c0 17.261714-4.9152 30.5152-14.921142 39.672686-9.6256 8.981943-23.054629 13.458286-40.3456 13.458286z m365.246171-252.781715a138.795886 138.795886 0 0 0-48.420571-32.680228 164.688457 164.688457 0 0 0-62.522515-11.498057h-100.907885v341.313828h97.923657c23.698286 0 44.997486-3.803429 64.424228-11.498057a139.234743 139.234743 0 0 0 49.503086-32.650971 143.067429 143.067429 0 0 0 31.568457-50.9952c7.460571-19.836343 11.117714-42.247314 11.117714-66.998857v-16.822858c0-24.751543-3.861943-46.928457-11.322514-66.998857a147.777829 147.777829 0 0 0-31.363657-51.2z m-16.852114 135.226515c0 17.700571-1.930971 33.938286-6.202515 47.981714-4.037486 14.336-10.0352 26.243657-18.139428 36.074057-8.104229 9.801143-18.139429 17.261714-30.281143 22.615772-12.170971 5.12-26.243657 7.899429-42.452114 7.899428h-38.619429V389.12h41.603657c30.72 0 53.979429 9.801143 70.217143 29.227886 15.9744 19.602286 24.078629 47.776914 24.078629 84.904228v17.495772h-0.2048zM509.864229 0c-9.596343 0-18.783086 0.877714-28.145372 1.492114l162.552686 162.786743 56.758857-56.758857c139.498057 65.916343 239.557486 201.376914 254.712686 361.823086h63.985371C997.961143 206.496914 778.24 0 509.864229 0z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_more:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M1.457152 87.552c0-22.528 4.3008-40.96 12.9024-54.9888a62.464 62.464 0 0 1 33.8944-28.16 81.6128 81.6128 0 0 1 47.5136 0 127.2832 127.2832 0 0 1 52.1216 30.4128c70.2464 63.2832 139.0592 124.2112 206.1312 182.784a7538.5856 7538.5856 0 0 1 188.7232 169.984 161.4848 161.4848 0 0 1 49.7664 113.664 169.0624 169.0624 0 0 1-9.9328 60.8256 118.8864 118.8864 0 0 1-32.768 49.152 9814.528 9814.528 0 0 0-103.2192 94.9248l-105.472 100.7616c-35.1232 32.768-69.632 65.536-103.6288 97.8944a3266.56 3266.56 0 0 1-99.0208 90.7264A108.2368 108.2368 0 0 1 92.183552 1021.3376 75.776 75.776 0 0 1 48.253952 1020.2112a64.2048 64.2048 0 0 1-32.768-27.0336 93.3888 93.3888 0 0 1-12.9024-51.5072c0-27.3408-0.2048-65.024-0.6144-113.0496C1.661952 780.4928 1.457152 728.064 1.457152 671.0272l0-583.4752z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_apple:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M0 0m93.090909 0l837.818182 0q93.090909 0 93.090909 93.090909l0 837.818182q0 93.090909-93.090909 93.090909l-837.818182 0q-93.090909 0-93.090909-93.090909l0-837.818182q0-93.090909 93.090909-93.090909Z"
              fill="''' +
            getColor(0, color, colors, '#000000') +
            '''"
            />
            <path
              d="M575.604364 302.382545c21.178182-25.297455 33.815273-59.112727 29.672727-92.928-29.672727 0-67.630545 21.178182-88.785455 42.333091-21.178182 21.154909-37.981091 54.970182-29.672727 88.762182 33.815273 3.956364 67.630545-12.846545 88.785455-38.167273z m84.433454 211.176728c0 88.808727 80.290909 114.106182 80.290909 114.106182s-12.660364 42.309818-42.333091 80.290909c-25.320727 33.792-50.618182 67.630545-92.928 71.773091-37.957818 0-50.618182-21.178182-97.093818-21.178182-46.452364 0-59.112727 21.178182-97.070545 25.320727-37.981091 0-67.630545-37.957818-92.951273-71.773091-50.618182-71.773091-88.785455-198.516364-37.934545-287.325091 25.274182-42.309818 71.749818-71.773091 122.577454-71.773091 37.957818 0 76.125091 25.297455 97.093818 25.297455 25.297455 0 67.630545-29.649455 114.082909-25.297455 21.178182 0 71.773091 8.517818 109.754182 54.970182 0 0-63.488 33.815273-63.488 105.588364z"
              fill="''' +
            getColor(1, color, colors, '#FFFFFF') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_logo:
        svgXml = '''
          <svg viewBox="0 0 3413 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M144.145067 227.1232L0 352.836267v538.965333l144.2816 125.713067h98.884267v-143.428267l-17.8176-0.238933-45.090134-44.714667V424.96l45.090134-45.090133 17.8176 0.1024v-152.917334zM308.974933 380.689067l-0.2048-152.4736h98.986667l134.656 126.327466v125.713067l-161.655467-0.341333 0.170667-53.794134-54.135467-45.226666zM378.299733 766.737067l0.170667 53.76-54.135467 45.2608-17.783466 0.170666-0.238934 152.507734h98.986667l134.690133-126.3616v-125.713067zM981.6064 379.6992l-0.238933-152.507733h98.986666l134.690134 126.3616v125.713066l-161.6896-0.375466 0.2048-53.794134-54.1696-45.226666zM684.714667 891.869867l134.656 126.327466h98.986666l-0.2048-152.507733-17.8176-0.170667-54.135466-45.2608 0.170666-53.76-161.655466-0.341333zM918.152533 379.6992l0.238934-152.507733h-99.0208l-134.656 126.3616v223.402666l135.611733 117.179734h97.8944l-0.7168-143.872-16.725333-0.375467-54.408534-44.885333-0.170666-79.872 54.135466-45.2608zM980.8896 551.458133l0.2048 152.507734 17.8176 0.170666 54.135467 45.2608-0.2048 79.872-54.3744 44.885334-16.725334 0.375466-0.7168 143.906134h97.8944l135.611734-117.213867v-223.402667l-134.656-126.3616zM2994.0736 228.010667l-144.145067 125.713066v538.965334l144.2816 125.7472h98.884267v-143.428267l-17.783467-0.273067-45.124266-44.714666v-404.138667l45.124266-45.056 17.783467 0.1024V228.010667zM3155.490133 228.010667v152.917333l17.8176-0.136533 45.124267 45.124266v404.0704l-45.124267 44.7488-17.8176 0.273067v143.428267h98.884267l144.2816-125.7472v-538.965334L3254.510933 228.010667zM2320.896 228.010667l-144.1792 125.713066v538.965334l144.2816 125.7472h98.9184v-143.428267l-17.8176-0.273067-45.124267-44.714666v-404.138667l45.124267-45.056 17.8176 0.1024V228.010667zM2481.117867 379.460267l-0.238934-152.4736h98.986667l134.690133 126.327466v125.713067l-161.6896-0.341333 0.170667-53.794134-54.135467-45.226666zM2481.2544 756.736h71.543467l-0.170667 72.021333-54.442667 44.885334-16.657066 0.341333-0.750934 143.906133h97.8944l135.611734-117.179733v-286.890667l-233.6768-0.512z"
              fill="''' +
            getColor(0, color, colors, '#FFFFFF') +
            '''"
            />
            <path
              d="M1734.656 821.930667l-0.341333 196.266666h127.488l173.329066 0.238934-0.750933-196.778667zM1525.828267 0l-173.3632 162.645333v161.792l208.145066-0.477866-0.273066-69.188267 69.700266-58.231467 22.903467-0.238933 0.341333-196.3008zM1733.358933 428.919467l0.443734 294.980266 300.782933-279.927466V156.330667L1859.9936 5.5296H1733.973333l0.955734 185.207467 21.504 0.477866 70.0416 57.7536 0.238933 102.877867zM1352.977067 785.544533v230.5024l174.592 1.160534h125.986133l-0.9216-185.207467-35.771733-0.477867 37.341866-30.9248-0.443733-294.980266z"
              fill="''' +
            getColor(1, color, colors, '#FF6B10') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_select:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M512 512m-512 0a512 512 0 1 0 1024 0 512 512 0 1 0-1024 0Z"
              fill="''' +
            getColor(0, color, colors, '#FF6B10') +
            '''"
            />
            <path
              d="M787.168 358.4L439.104 706.496c-16 16-41.984 16-57.984 0l-29.056-29.024L729.088 300.416A41.024 41.024 0 0 1 787.2 358.432z"
              fill="''' +
            getColor(1, color, colors, '#FFFFFF') +
            '''"
            />
            <path
              d="M381.024 706.464L236 561.44a41.024 41.024 0 0 1 58.016-57.984l174.08 174.08-28.992 28.928c-16.064 16-41.984 16-58.08 0z"
              fill="''' +
            getColor(2, color, colors, '#FFFFFF') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_collection_1:
        svgXml = '''
          <svg viewBox="0 0 1059 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M569.359874 24.751354l129.196141 260.263667c6.390954 13.135 18.85508 22.244758 33.296518 24.398615l289.075925 41.911948c11.722634 1.518293 22.315376 7.732702 29.447822 17.160242a43.147768 43.147768 0 0 1-4.696115 57.659825l-209.418506 203.380643c-10.557433 9.921868-15.324167 24.61047-12.605363 38.840053l50.492069 286.710213a43.995188 43.995188 0 0 1-36.368413 49.891814 47.737957 47.737957 0 0 1-28.74164-4.51957l-257.827336-135.092768c-12.887836-7.061828-28.494476-7.061828-41.382312 0L250.341799 1001.402151a45.12508 45.12508 0 0 1-59.672446-18.360753 44.489516 44.489516 0 0 1-4.590188-27.964838l50.492069-286.710213a43.924569 43.924569 0 0 0-12.605362-38.840053L12.887836 426.145651a44.136424 44.136424 0 0 1 0-62.285322c7.026519-6.532191 15.783185-10.804597 25.210725-12.499435l289.075925-41.911949c14.335511-2.330403 26.799637-11.440161 33.296519-24.398615L489.667146 24.751354a44.136424 44.136424 0 0 1 59.531209-19.984973c8.686048 4.343024 15.712567 11.334234 20.161519 19.984973z"
              fill="''' +
            getColor(0, color, colors, '#FF6B10') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_supply:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M440.768 745.856c10.56 0 19.008-8.352 20.576-19.68v-3.552c0-13.12-8.96-23.232-21.088-23.232-10.56 0-20.032 10.72-20.032 23.232 0 6.528 2.112 12.48 6.336 16.64 4.192 4.192 8.96 6.592 14.208 6.592z m229.376 0c10.016 0 18.432-8.352 20.032-19.072v-4.16c0-12.512-8.96-23.232-20.032-23.232-11.616 0-20.576 10.112-20.576 23.232s9.504 23.232 20.576 23.232z"
              fill="''' +
            getColor(0, color, colors, '#FF6B10') +
            '''"
            />
            <path
              d="M510.912 0.256C228.8 0.256 0 229.056 0 511.168 0 793.248 228.8 1022.08 510.912 1022.08c282.08 0 510.912-228.832 510.912-510.912S792.96 0.256 510.912 0.256z m-38.496 301.056l56.416-55.36c5.28-4.736 11.072-7.904 17.92-8.96a25.28 25.28 0 0 1 11.072 0c6.336 0.512 12.16 3.68 17.408 8.448l55.904 55.872c8.96 8.96 8.96 23.2 0.512 32.704-10.016 8.96-24.256 8.416-32.704 0l-23.712-23.744v153.952c0 12.672-10.56 23.2-23.2 23.2a23.392 23.392 0 0 1-23.2-23.2V309.76l-23.712 23.712a23.744 23.744 0 0 1-32.704 0.544 23.232 23.232 0 0 1 0-32.704z m311.616 74.336l-44.288 174.528a58.72 58.72 0 0 1-56.96 44.288h-288.416a29.472 29.472 0 0 0-21.088 50.08 30.08 30.08 0 0 0 20.576 8.448h276.8c12.16 0 24.256 3.68 34.816 10.016 15.264 8.96 25.824 23.712 30.048 41.12 4.224 16.864 1.6 34.816-7.904 50.08-8.96 15.296-23.744 25.856-41.12 30.08a54.4 54.4 0 0 1-15.84 2.112c-12.128 0-24.256-3.712-34.784-10.048a67.136 67.136 0 0 1-28.48-76.96h-102.272a66.496 66.496 0 0 1-63.264 86.464 66.496 66.496 0 0 1-66.464-66.432c0-7.904 1.056-15.296 3.712-22.144a76.256 76.256 0 0 1-57.472-54.304 74.656 74.656 0 0 1 44.8-89.12c-2.624-14.24-6.304-31.616-10.016-50.592-14.24-72.256-33.216-171.36-39.552-197.216-4.192-16.864-10.016-20.544-11.584-21.088H259.392a23.392 23.392 0 0 1-23.2-23.2c0-12.64 10.56-23.2 23.2-23.2H306.88c1.6 0 41.664 1.056 54.848 56.96 0.512 1.6 0.512 2.624 1.056 4.224 0 1.056 0 2.112 0.512 3.136h73.28c12.672 0 23.232 10.56 23.232 23.2 0 12.672-10.56 23.2-23.2 23.2h-63.296a21477.76 21477.76 0 0 1 39.04 200.384h270.464c5.792 0 10.56-3.712 12.16-9.504l44.256-175.04c0.544-1.056 0.544-2.112 0.544-3.2a12.704 12.704 0 0 0-3.712-8.96 14.944 14.944 0 0 0-8.96-3.68h-58.528a23.392 23.392 0 0 1-23.2-23.2c0-12.64 10.56-23.2 23.2-23.2h58.56c17.92 0 35.296 8.448 46.4 22.688a59.2 59.2 0 0 1 10.528 50.08z"
              fill="''' +
            getColor(1, color, colors, '#FF6B10') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_quality:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M0.085333 0h1021.870748v1024z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_abrasion:
        svgXml = '''
          <svg viewBox="0 0 4928 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M0 1024c24.032-31.04 66.336-61.44 126.88-91.2 60.544-24.384 78.208-35.04 152.96-39.328l37.056-0.192H4416c282.784 0 512-229.248 512-512V0H256a256 256 0 0 0-256 256v768z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_complete:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M424.448 746.574769L168.566154 487.660308 0 648.822154c122.643692 65.929846 294.596923 186.564923 441.737846 373.248 103.975385-195.505231 424.448-595.416615 580.332308-631.020308-25.127385-100.824615-39.384615-289.988923 0-391.049846-319.684923 210.825846-597.622154 746.574769-597.622154 746.574769"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_normal:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M512 0a512 512 0 1 1 0 1024A512 512 0 0 1 512 0z m248.035556 597.560889H287.744v0.227555a236.202667 236.202667 0 0 0 472.405333 0v-0.227555zM366.876444 300.942222a79.189333 79.189333 0 1 0 0 158.321778 79.189333 79.189333 0 0 0 0-158.321778z m314.083556 0a79.189333 79.189333 0 1 0 0 158.321778 79.189333 79.189333 0 0 0 0-158.321778z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_abnormal:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M779.833865 374.38686c-10.126205 23.438183-21.447075 46.193701-33.905722 68.43722-12.344868 22.18663-25.258625 36.465717-38.513713 42.780373a48.184809 48.184809 0 0 1-42.154597 1.706664 152.063747 152.063747 0 0 1-40.903042-24.007071 336.326551 336.326551 0 0 1-43.292373-44.430149l231.537392-134.485109a905.100714 905.100714 0 0 1-32.767945 89.998072z m-483.384084 424.390404a220.78541 220.78541 0 0 1 220.614744-219.021857 220.842299 220.842299 0 0 1 220.614743 219.021857H296.449781z m-52.679023-424.390404A906.067823 906.067823 0 0 1 211.11659 284.445677l231.537392 134.485109a335.985218 335.985218 0 0 1-43.235483 44.37326c-12.515535 10.239983-26.168845 18.204414-40.959932 24.063959a48.58303 48.58303 0 0 1-42.097708-1.706663c-13.255089-6.257767-26.168845-20.479966-38.68438-42.780373a748.087642 748.087642 0 0 1-33.905721-68.43722z m630.27095-224.483181A508.984041 508.984041 0 0 0 512.001422 0.001707a508.52893 508.52893 0 0 0-361.983396 149.901972A508.130709 508.130709 0 0 0 0.002276 511.830187c0 136.81755 53.247911 265.329336 149.901972 362.097174a508.870263 508.870263 0 0 0 361.926508 149.788195 509.211596 509.211596 0 0 0 362.210952-149.901972c199.622778-199.622778 199.622778-524.287126 0-723.909905z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_eliminate:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M875.861333 687.104c23.415467 0 42.461867-19.080533 42.461867-42.461867v-79.633066c0-3.8912 2.1504-7.645867 5.700267-9.8304 6.485333-3.9936 12.322133-8.669867 17.578666-13.789867a96.597333 96.597333 0 0 0 29.320534-69.393067v-110.762666h-1.262934a95.812267 95.812267 0 0 0-27.9552-54.545067l-1.9456-1.8432a98.304 98.304 0 0 0-67.549866-26.555733h-210.8416c-4.778667 0-7.304533-0.580267-8.430934-0.8192-3.072-7.850667-3.072-26.9312-3.072-33.518934V98.816a98.645333 98.645333 0 0 0-28.535466-69.495467L619.178667 27.306667a97.143467 97.143467 0 0 0-67.413334-27.170134h-81.134933c-23.825067 0-47.104 8.9088-64.785067 24.7808h-0.477866l-4.3008 4.334934a97.962667 97.962667 0 0 0-28.672 69.597866v145.134934c0 6.485333 0 25.668267-3.072 33.416533a28.808533 28.808533 0 0 1-8.430934 0.9216H149.777067c-24.064 0-46.762667 8.533333-64.8192 24.1664H84.514133l-4.334933 4.334933A97.109333 97.109333 0 0 0 51.2 376.081067v95.914666c0.1024 26.385067 10.478933 50.8928 29.320533 69.290667 5.597867 5.461333 11.537067 10.0352 17.681067 13.789867 3.413333 2.1504 5.597867 5.700267 5.597867 9.693866v202.171734c0 1.024-0.341333 106.120533-26.9312 167.253333l-1.262934 2.730667c-3.413333 7.441067-8.669867 18.6368-8.669866 33.006933C66.935467 990.1056 75.093333 1024 129.365333 1024h763.4944c54.306133 0 62.429867-33.8944 62.429867-54.0672 0-13.824-4.778667-24.541867-8.328533-32.426667l-1.1264-2.286933-0.477867-1.1264c-13.9264-32.085333-20.411733-75.537067-23.483733-106.564267a41.984 41.984 0 0 0-0.682667-5.700266 42.325333 42.325333 0 1 0-73.250133-23.04 42.973867 42.973867 0 0 0-10.9568 32.494933c3.310933 35.0208 8.669867 66.56 15.9744 93.696a10.717867 10.717867 0 0 1-1.9456 9.557333 11.264 11.264 0 0 1-9.0112 4.437334h-84.650667a11.264 11.264 0 0 1-11.298133-11.264v-120.149334c0-19.0464-18.602667-33.8944-42.461867-33.8944s-42.325333 14.848-42.325333 33.8944v120.490667a11.264 11.264 0 0 1-11.264 11.264h-85.265067a11.264 11.264 0 0 1-11.264-11.264v-173.192533c0-22.016-19.080533-39.936-42.461867-39.936-23.381333 0-42.461867 17.92-42.461866 39.936v173.192533a11.264 11.264 0 0 1-11.264 11.264H371.985067a11.264 11.264 0 0 1-11.264-11.264v-120.490667c0-19.0464-18.602667-33.8944-42.461867-33.8944s-42.427733 14.848-42.427733 33.8944v120.490667a11.264 11.264 0 0 1-11.298134 11.264H179.882667a10.683733 10.683733 0 0 1-8.9088-4.437333 11.229867 11.229867 0 0 1-1.9456-9.796267c19.285333-72.362667 19.524267-154.487467 19.524266-158.037333v-185.9584a11.264 11.264 0 0 1 11.264-11.264h622.2848a11.264 11.264 0 0 1 11.298134 11.264v63.419733c0 23.517867 19.0464 42.564267 42.427733 42.564267zM442.88 319.488c12.561067-22.869333 14.267733-49.7664 14.267733-75.332267V98.816c0-3.652267 1.467733-7.168 4.096-9.9328l0.9216-0.9216a13.312 13.312 0 0 1 8.192-2.833067h81.134934c2.8672 0 5.7344 1.024 7.9872 2.730667l1.262933 1.262933a13.6192 13.6192 0 0 1 3.9936 9.796267V244.053333c0 25.668267 1.706667 52.462933 14.267733 75.434667 15.9744 29.0816 43.690667 43.793067 82.158934 43.793067h211.182933a14.404267 14.404267 0 0 1 9.352533 3.310933l0.682667 0.682667c2.389333 2.628267 3.754667 6.144 3.754667 9.557333v80.452267h-0.1024v14.848a12.288 12.288 0 0 1-3.8912 8.874666 14.1312 14.1312 0 0 1-9.796267 4.096H149.777067a13.824 13.824 0 0 1-9.693867-3.959466l-0.136533-0.136534a12.4928 12.4928 0 0 1-3.857067-8.874666v-95.8464c0-3.310933 1.365333-6.621867 3.754667-8.874667a13.892267 13.892267 0 0 1 9.9328-3.8912h210.944c38.7072-0.136533 66.423467-14.9504 82.158933-44.032z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_fail:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M512.070217 512m-512 0a512 512 0 1 0 1024 0 512 512 0 1 0-1024 0Z"
              fill="''' +
            getColor(0, color, colors, '#F43040') +
            '''"
            />
            <path
              d="M710.909074 704c-3.730286 0-11.190857-3.803429-14.957714-3.803429L325.665646 323.035429a18.651429 18.651429 0 0 1 0-26.660572C329.432503 292.571429 333.162789 292.571429 340.659931 292.571429c7.460571 0 11.190857 3.803429 14.957715 3.803428l370.285714 377.161143a18.651429 18.651429 0 0 1 0 26.660571c-7.497143 3.803429-11.227429 3.803429-14.994286 3.803429z"
              fill="''' +
            getColor(1, color, colors, '#FFFFFF') +
            '''"
            />
            <path
              d="M330.310217 329.435429l367.762286 365.129142L330.310217 329.435429c-3.730286 0-3.730286 0 0 0zM330.310217 292.571429C319.155931 292.571429 311.731931 296.228571 304.307931 303.652571 289.42336 314.697143 289.42336 340.48 300.577646 355.254857l367.762285 365.092572c7.424 7.387429 18.578286 11.081143 26.002286 11.081142 7.424 0 18.578286-3.657143 26.002286-11.081142a35.474286 35.474286 0 0 0 0-51.602286L356.312503 299.958857C348.888503 292.571429 337.734217 292.571429 330.310217 292.571429z"
              fill="''' +
            getColor(2, color, colors, '#FFFFFF') +
            '''"
            />
            <path
              d="M340.62336 704c-3.730286 0-11.190857-3.803429-14.957714-3.803429a18.651429 18.651429 0 0 1 0-26.697142L695.95136 296.411429c3.766857-3.803429 7.497143-3.803429 14.994286-3.803429 3.730286 0 11.190857 3.803429 14.957714 3.803429a18.651429 18.651429 0 0 1 0 26.697142L355.617646 700.16c-7.497143 3.803429-11.227429 3.803429-14.994286 3.803429z"
              fill="''' +
            getColor(3, color, colors, '#FFFFFF') +
            '''"
            />
            <path
              d="M694.634789 329.435429l-365.129143 365.129142 365.129143-365.129142z m0-36.864c-11.081143 0-18.468571 3.657143-25.819429 11.081142L303.722789 668.745143a35.657143 35.657143 0 0 0 0 51.602286c7.350857 7.387429 18.432 11.081143 25.782857 11.081142 7.387429 0 18.468571-3.657143 25.819428-11.081142l365.129143-365.092572a35.657143 35.657143 0 0 0 0-51.602286C716.760503 292.571429 705.67936 292.571429 694.634789 292.571429z"
              fill="''' +
            getColor(4, color, colors, '#FFFFFF') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_success:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M512 512m-512 0a512 512 0 1 0 1024 0 512 512 0 1 0-1024 0Z"
              fill="''' +
            getColor(0, color, colors, '#50CAA4') +
            '''"
            />
            <path
              d="M461.970286 646.034286L315.757714 498.102857 219.428571 590.189714c70.070857 37.668571 168.338286 106.605714 252.416 213.284572 59.428571-111.725714 242.541714-340.260571 331.629715-360.594286-14.372571-57.636571-22.528-165.705143 0-223.451429-182.674286 120.466286-341.504 426.605714-341.504 426.605715"
              fill="''' +
            getColor(1, color, colors, '#FFFFFF') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_warning:
        svgXml = '''
          <svg viewBox="0 0 1152 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M1123.307947 850.858667L673.387947 71.68c-55.04-95.274667-144.938667-95.274667-199.978667 0L23.48928 850.858667C-31.55072 946.218667 13.50528 1024 123.45728 1024h899.882667c109.952 0 154.922667-77.781333 99.968-173.141333zM511.595947 292.778667c16.213333-17.493333 36.693333-26.24 61.781333-26.24s45.653333 8.618667 61.824 25.856c16.085333 17.28 24.106667 38.826667 24.106667 64.810666 0 22.314667-33.536 186.581333-44.757334 306.048H533.782613c-9.813333-119.466667-46.250667-283.733333-46.250666-306.048 0-25.6 8.064-47.061333 24.106666-64.426666z m122.453333 568.064a83.968 83.968 0 0 1-60.629333 24.832 83.968 83.968 0 0 1-60.672-24.832 80.64 80.64 0 0 1-25.386667-60.032c0-23.381333 8.405333-43.605333 25.386667-60.586667a82.986667 82.986667 0 0 1 60.672-25.429333c23.424 0 43.648 8.533333 60.629333 25.472 16.938667 16.938667 25.386667 37.162667 25.386667 60.586666 0 23.466667-8.448 43.52-25.386667 59.989334z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_a_mobilephone:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M836.682927 0a74.926829 74.926829 0 0 1 74.926829 74.926829v874.146342a74.926829 74.926829 0 0 1-74.926829 74.926829H187.317073a74.926829 74.926829 0 0 1-74.926829-74.926829V74.926829a74.926829 74.926829 0 0 1 74.926829-74.926829h649.365854z m-14.985366 89.912195H202.302439v844.17561h619.395122V89.912195z"
              fill="''' +
            getColor(0, color, colors, '#121735') +
            '''"
            />
            <path
              d="M412.097561 824.195122m37.463415 0l124.878048 0q37.463415 0 37.463415 37.463415l0 0q0 37.463415-37.463415 37.463414l-124.878048 0q-37.463415 0-37.463415-37.463414l0 0q0-37.463415 37.463415-37.463415Z"
              fill="''' +
            getColor(1, color, colors, '#878A9D') +
            '''"
            />
            <path
              d="M137.365854 699.317073h749.268292v89.912195H137.365854z"
              fill="''' +
            getColor(2, color, colors, '#121734') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_help_3:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M512 0C794.773854 0 1024 229.226146 1024 512S794.773854 1024 512 1024 0 794.773854 0 512 229.226146 0 512 0z m0 89.912195c-233.122341 0-422.087805 188.965463-422.087805 422.087805s188.965463 422.087805 422.087805 422.087805 422.087805-188.965463 422.087805-422.087805S745.122341 89.912195 512 89.912195z"
              fill="''' +
            getColor(0, color, colors, '#121735') +
            '''"
            />
            <path
              d="M397.062244 320.986537a140.91239 140.91239 0 0 0-41.209756 104.522926h97.155122s4.395707-48.577561 48.577561-48.577561a48.602537 48.602537 0 0 1 48.577561 48.577561c0 44.731317-97.155122 69.931707-97.155122 145.732683v32.093659a16.483902 16.483902 0 0 0 16.483902 16.483902h64.187317a16.483902 16.483902 0 0 0 16.483903-16.483902v-32.093659c0-45.605463 97.155122-60.715707 97.155122-145.732683A133.51961 133.51961 0 0 0 501.635122 279.826732a140.762537 140.762537 0 0 0-104.497951 41.209756l-0.074927-0.049951zM525.811512 668.347317H477.233951a24.276293 24.276293 0 0 0-24.276292 24.276293v48.577561c0 13.411902 10.86439 24.301268 24.276292 24.301268h48.577561a24.301268 24.301268 0 0 0 24.301268-24.301268v-48.577561a24.301268 24.301268 0 0 0-25.724878-24.276293h1.42361z"
              fill="''' +
            getColor(1, color, colors, '#000000') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_shop:
        svgXml = '''
          <svg viewBox="0 0 1102 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M878.275121 0.002101H238.302691a117.628477 117.628477 0 0 0-110.197928 75.250717L22.738005 344.774316a205.613527 205.613527 0 0 0 19.219653 186.603925c35.603619 54.718247 92.947502 87.748743 157.538138 90.663199a209.26316 209.26316 0 0 0 176.101382-81.604756 209.473211 209.473211 0 0 0 166.596582 81.867319 210.497209 210.497209 0 0 0 168.670833-84.991825 210.523466 210.523466 0 0 0 168.670834 84.991825 208.107881 208.107881 0 0 0 128.472351-43.821858c64.695662-50.070872 91.792222-137.63582 67.478836-217.927758L991.518787 83.996185A117.628477 117.628477 0 0 0 878.275121 0.002101m0 94.522883a23.105594 23.105594 0 0 1 22.790518 16.909093l83.915315 276.531946c13.075665 43.007912-0.971485 89.534175-34.763416 115.711762a113.007358 113.007358 0 0 1-70.682111 24.077079 116.210633 116.210633 0 0 1-92.81622-46.867596l-75.854614-101.953432-75.854614 101.953432a116.263146 116.263146 0 0 1-92.816219 46.867596 114.346432 114.346432 0 0 1-91.582172-44.845857l-75.01441-97.85744-75.01441 97.85744A114.372688 114.372688 0 0 1 208.974341 527.754864c-1.365331 0-2.756917 0-5.198759-0.131282-34.238289-1.549125-63.540382-18.536988-82.602497-47.812825a110.854337 110.854337 0 0 1-10.397517-100.614357L216.11607 109.701158a23.13185 23.13185 0 0 1 22.186621-15.176174h639.97243"
              fill="''' +
            getColor(0, color, colors, '#303135') +
            '''"
            />
            <path
              d="M245.050574 210.052952m47.261442 0l509.373314 0q47.261442 0 47.261441 47.261441l0 0q0 47.261442-47.261441 47.261442l-509.373314 0q-47.261442 0-47.261442-47.261442l0 0q0-47.261442 47.261442-47.261441Z"
              fill="''' +
            getColor(1, color, colors, '#85889C') +
            '''"
            />
            <path
              d="M877.487431 1005.095423H215.564686a145.381445 145.381445 0 0 1-145.223907-145.19765v-182.087832c0-19.429704 15.78007-35.209774 35.209774-35.209774 19.377191 0 35.157261 15.753814 35.157261 35.183518v182.114088a74.909385 74.909385 0 0 0 74.856872 74.830615h661.922745a74.909385 74.909385 0 0 0 74.830616-74.830615v-182.087832a35.183518 35.183518 0 1 1 70.340778 0v182.087832c0 80.055631-65.115764 145.197651-145.171394 145.19765"
              fill="''' +
            getColor(2, color, colors, '#303135') +
            '''"
            />
            <path
              d="M105.550553 654.415527a23.368157 23.368157 0 0 0-23.368157 23.394414V859.897773a133.513572 133.513572 0 0 0 133.38229 133.38229h661.922745a133.487316 133.487316 0 0 0 133.356034-133.38229V677.809941a23.368157 23.368157 0 1 0-46.736314 0V859.897773a86.724745 86.724745 0 0 1-86.645977 86.672232H215.564686c-47.786569 0-86.645976-38.859407-86.645976-86.645976V677.783685a23.368157 23.368157 0 0 0-23.368157-23.368158M877.487431 1016.910784H215.564686a157.223062 157.223062 0 0 1-157.013011-157.013011V677.783685c0-25.94128 21.110111-46.998878 46.998878-46.998878 25.94128 0 46.998878 21.057598 46.998878 46.998878V859.897773a63.120281 63.120281 0 0 0 63.015255 63.041511h661.922745c34.789672 0 63.015255-28.304352 63.015255-63.015255V677.783685c0-25.94128 21.110111-46.998878 46.998878-46.998878 25.94128 0 46.998878 21.057598 46.998878 46.998878V859.897773A157.196806 157.196806 0 0 1 877.487431 1016.910784"
              fill="''' +
            getColor(3, color, colors, '#303135') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_steam_2:
        svgXml = '''
          <svg viewBox="0 0 1073 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M631.043497 395.264a51.59961 51.59961 0 1 1 103.199219 0 51.59961 51.59961 0 0 1-103.199219 0z m136.716487-85.141854a120.382439 120.382439 0 0 0-204.275512 67.933659L453.516862 544.743024a108.76878 108.76878 0 0 0-42.958048 11.288976L325.716667 489.721756a45.155902 45.155902 0 0 0-55.570731 71.130537l83.768195 65.511024a108.568976 108.568976 0 1 0 212.117853 7.842342l133.819317-119.808a120.382439 120.382439 0 0 0 67.933659-204.275513h-0.024976zM459.061448 725.591415a72.404293 72.404293 0 0 1-72.379317-72.404293l0.049951-1.123902 35.964878 28.09756a45.130927 45.130927 0 0 0 55.570732-71.130536l-34.116683-26.698927a72.404293 72.404293 0 1 1 14.935414 143.260098z m223.556683-244.361366a85.991024 85.991024 0 1 1 0-171.957073 85.991024 85.991024 0 0 1 0 171.957073z"
              fill="''' +
            getColor(0, color, colors, '#85889C') +
            '''"
            />
            <path
              d="M541.181253 0c282.773854 0 512 229.226146 512 512S823.955106 1024 541.181253 1024s-512-229.226146-512-512S258.407399 0 541.181253 0z m0 89.912195c-233.122341 0-422.087805 188.965463-422.087805 422.087805s188.965463 422.087805 422.087805 422.087805c233.097366 0 422.087805-188.965463 422.087805-422.087805S774.278619 89.912195 541.181253 89.912195z"
              fill="''' +
            getColor(1, color, colors, '#121735') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_a_setup:
        svgXml = '''
          <svg viewBox="0 0 1059 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M529.302069 283.118345c-118.995862 0-215.781517 95.726345-215.781517 213.380414 0 117.689379 96.820966 213.415724 215.781517 213.415724 11.581793 0 23.834483-1.200552 38.629517-3.742897a40.253793 40.253793 0 0 0 32.73269-46.715586 40.395034 40.395034 0 0 0-47.209931-32.308966 138.063448 138.063448 0 0 1-24.011035 2.507035c-74.292966 0-134.673655-59.745103-134.673655-133.12 0-73.445517 60.310069-133.15531 134.461793-133.15531 74.151724 0 134.532414 59.709793 134.532414 133.12 0 7.168-0.776828 14.689103-2.542345 23.728551a40.253793 40.253793 0 0 0 40.112552 47.351173 40.253793 40.253793 0 0 0 39.90069-32.909242c2.577655-13.912276 3.778207-26.023724 3.778207-38.135172a210.520276 210.520276 0 0 0-63.205518-150.845793 215.499034 215.499034 0 0 0-152.505379-62.569931z m519.768276 115.358896a35.84 35.84 0 0 0-27.400828-28.071724 183.507862 183.507862 0 0 1-119.207724-86.863448 180.153379 180.153379 0 0 1-16.595862-145.37269 35.133793 35.133793 0 0 0-10.875586-37.428965A529.160828 529.160828 0 0 0 702.958345 2.542345a36.263724 36.263724 0 0 0-38.241104 9.392552 184.214069 184.214069 0 0 1-135.415172 58.43862A184.390621 184.390621 0 0 1 393.816276 11.828966a37.005241 37.005241 0 0 0-38.347035-9.392552 528.878345 528.878345 0 0 0-171.961379 98.33931 35.451586 35.451586 0 0 0-10.840276 37.217104 179.835586 179.835586 0 0 1-16.525241 145.44331 183.154759 183.154759 0 0 1-119.172414 86.863448 36.087172 36.087172 0 0 0-27.400828 28.142345A520.827586 520.827586 0 0 0 0 496.498759c0 32.097103 3.213241 65.076966 9.533793 98.056827 2.683586 13.841655 13.417931 24.893793 27.400828 28.071724a183.472552 183.472552 0 0 1 119.207724 86.863449c25.917793 44.420414 31.77931 96.044138 16.489931 145.47862-4.06069 13.27669 0.176552 27.895172 10.910896 37.323035a529.761103 529.761103 0 0 0 171.96138 98.233379 36.369655 36.369655 0 0 0 38.205793-9.357241 184.425931 184.425931 0 0 1 135.485793-58.509242c51.835586 0 99.928276 20.762483 135.450483 58.473931 6.744276 7.238621 16.384 11.405241 26.482758 11.405242 3.954759 0 7.909517-0.635586 11.899587-1.942069a529.972966 529.972966 0 0 0 171.961379-98.23338 35.663448 35.663448 0 0 0 10.875586-37.358344 179.447172 179.447172 0 0 1 16.595862-145.408 183.013517 183.013517 0 0 1 119.243035-86.863449c13.806345-3.177931 24.54069-14.124138 27.365517-28.071724 6.355862-32.979862 9.533793-65.995034 9.533793-98.056827 0-32.132414-3.177931-65.147586-9.533793-98.162759z m-254.834759 433.505104a428.844138 428.844138 0 0 1-103.812414 59.286069 243.853241 243.853241 0 0 0-161.191724-60.451311 244.947862 244.947862 0 0 0-161.227034 60.451311 428.526345 428.526345 0 0 1-103.812414-59.250759 236.50869 236.50869 0 0 0-27.61269-168.324414 242.158345 242.158345 0 0 0-133.755586-107.873103 412.424828 412.424828 0 0 1-4.378483-59.321379c0-19.456 1.483034-39.406345 4.378483-59.32138A242.193655 242.193655 0 0 0 236.57931 329.304276a237.673931 237.673931 0 0 0 27.61269-168.289104 429.02069 429.02069 0 0 1 103.812414-59.250758 244.206345 244.206345 0 0 0 161.227034 60.521931 243.817931 243.817931 0 0 0 161.191724-60.451311c37.358345 14.900966 72.209655 34.816 103.812414 59.286069a237.53269 237.53269 0 0 0 27.506759 168.289104 242.193655 242.193655 0 0 0 133.790896 107.873103 414.472828 414.472828 0 0 1 0.070621 118.536828 242.158345 242.158345 0 0 0-133.755586 107.873103 238.168276 238.168276 0 0 0-27.61269 168.289104z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_prohibit:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M512 0C229.184 0 0 229.248 0 512c0 282.784 229.216 512 512 512 282.72 0 512-229.216 512-512 0-282.752-229.28-512-512-512z m252.672 558.848H259.328a46.848 46.848 0 0 1 0-93.696h505.344a46.848 46.848 0 0 1 0 93.696z"
              fill="''' +
            getColor(0, color, colors, '#F43040') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_time:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M511.488 1024C229.0176 1024 0 794.9824 0 512.512 0 229.9904 229.0176 1.024 511.488 1.024c282.5216 0 511.488 228.9664 511.488 511.488 0 282.4704-228.9664 511.488-511.488 511.488z m176.4864-394.24l-132.5056-101.376V225.792a43.9808 43.9808 0 0 0-87.9104 0v346.112l167.0144 127.6928a43.9808 43.9808 0 0 0 53.4016-69.8368z"
              fill="''' +
            getColor(0, color, colors, '#999999') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_download:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M493.037037 675.081481c7.585185 3.792593 11.377778 3.792593 18.962963 3.792593s11.377778 0 18.962963-3.792593 11.377778-7.585185 15.17037-11.377777l174.45926-174.45926c18.962963-18.962963 18.962963-49.303704 0-68.266666s-49.303704-18.962963-68.266667 0l-91.022222 91.022222V49.303704C561.303704 22.755556 538.548148 0 512 0s-49.303704 22.755556-49.303704 49.303704v458.903703L371.674074 417.185185c-18.962963-18.962963-49.303704-18.962963-68.266667 0-11.377778 11.377778-15.17037 22.755556-15.17037 34.133334 0 11.377778 3.792593 26.548148 15.17037 34.133333l174.45926 174.459259c3.792593 7.585185 7.585185 11.377778 15.17037 15.17037"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
            <path
              d="M1005.037037 640.948148v147.911111c0 109.985185-87.22963 197.214815-197.214815 197.214815H216.177778C106.192593 986.074074 18.962963 898.844444 18.962963 788.859259v-147.911111c0-26.548148 22.755556-49.303704 49.303704-49.303704s49.303704 22.755556 49.303703 49.303704v147.911111c0 53.096296 45.511111 98.607407 98.607408 98.607408h591.644444c53.096296 0 98.607407-45.511111 98.607408-98.607408v-147.911111c0-26.548148 22.755556-49.303704 49.303703-49.303704 26.548148 0 49.303704 22.755556 49.303704 49.303704z"
              fill="''' +
            getColor(1, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_details:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M224.752999 1023.99872a64.511919 64.511919 0 0 1-41.599948-114.111857l490.431387-411.519486-456.703429-383.359521A64.639919 64.639919 0 1 1 300.016905 15.99998l515.583356 432.831459a64.639919 64.639919 0 0 1 0 99.007876L266.352947 1008.894739c-12.159985 10.175987-26.879966 15.103981-41.471948 15.103981z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_help_2:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M983.136026 313.535804a513.279679 513.279679 0 0 0-109.951932-162.719898 513.311679 513.311679 0 0 0-162.719898-109.951932 505.567684 505.567684 0 0 0-198.719876-40.351974c-68.767957 0-135.615915 13.567992-198.719876 40.351974a513.215679 513.215679 0 0 0-162.687898 109.951932 513.279679 513.279679 0 0 0-109.951931 162.719898A505.567684 505.567684 0 0 0 0.00064 512.25568c0 68.767957 13.599992 135.615915 40.383975 198.719876a513.311679 513.311679 0 0 0 109.951931 162.687898 513.279679 513.279679 0 0 0 162.719898 109.951931A505.599684 505.599684 0 0 0 511.77632 1023.99936a505.599684 505.599684 0 0 0 198.687876-40.383975 513.343679 513.343679 0 0 0 162.719898-109.951931 513.343679 513.343679 0 0 0 109.951932-162.719898 505.599684 505.599684 0 0 0 40.351974-198.719876 505.599684 505.599684 0 0 0-40.351974-198.687876zM672.64022 894.559441a409.535744 409.535744 0 0 1-160.9279 32.671979c-55.679965 0-109.823931-10.975993-160.927899-32.671979a419.199738 419.199738 0 0 1-221.375862-221.375862 409.535744 409.535744 0 0 1-32.671979-160.959899c0-55.647965 10.975993-109.823931 32.639979-160.8959a419.199738 419.199738 0 0 1 221.439862-221.407861 409.503744 409.503744 0 0 1 160.895899-32.63998c55.679965 0 109.855931 10.975993 160.9599 32.63998a419.295738 419.295738 0 0 1 221.343861 221.407861 409.503744 409.503744 0 0 1 32.70398 160.9279c0 55.679965-11.007993 109.855931-32.70398 160.927899a419.263738 419.263738 0 0 1-221.375861 221.375862z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
            <path
              d="M475.584343 808.511495h74.655953c8.287995 0 14.975991-6.719996 14.975991-15.007991v-68.479957c0-8.287995-6.687996-14.975991-14.975991-14.975991h-74.655953c-8.319995 0-15.007991 6.719996-15.007991 15.007991v68.479957c0 8.255995 6.719996 14.975991 15.007991 14.975991z m210.975868-436.191728c-3.295998-51.391968-19.295988-91.071943-47.35997-118.047926-28.095982-26.975983-68.383957-41.183974-119.743926-42.271973h-0.991999c-58.687963 2.207999-104.255935 19.487988-135.455915 51.199968-31.071981 31.67998-47.99997 77.919951-50.175969 137.503914a14.975991 14.975991 0 0 0 15.007991 15.48799h65.343959a15.039991 15.039991 0 0 0 15.00799-14.591991c1.919999-72.639955 30.495981-107.647933 90.143944-109.855931h1.311999c48.959969 2.111999 73.759954 27.007983 77.663952 78.079951 0 0.48 0.096 1.087999 0 1.599999-0.608 26.559983-19.999988 59.167963-57.759964 96.959939-51.199968 48.959969-76.063952 93.247942-76.063953 135.231916v56.063965c0 8.319995 6.687996 14.975991 14.975991 14.97599h68.479957c8.287995 0 14.975991-6.687996 14.975991-14.97599v-65.375959c0-11.391993 7.903995-32.76798 45.279972-70.271957 52.575967-50.367969 79.26395-101.119937 79.26395-150.815905l0.096-0.896z"
              fill="''' +
            getColor(1, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_help:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M512 0c282.770286 0 512 229.229714 512 512s-229.229714 512-512 512S0 794.770286 0 512 229.229714 0 512 0z m0 54.857143C259.510857 54.857143 54.857143 259.510857 54.857143 512S259.510857 969.142857 512 969.142857 969.142857 764.489143 969.142857 512 764.489143 54.857143 512 54.857143z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
            <path
              d="M409.197714 299.958857a148.370286 148.370286 0 0 0-43.410285 110.08H468.114286s4.608-51.163429 51.126857-51.163428a51.163429 51.163429 0 0 1 51.163428 51.163428c0 47.104-102.290286 73.654857-102.290285 153.417143v33.792a17.334857 17.334857 0 0 0 17.334857 17.371429h67.584a17.334857 17.334857 0 0 0 17.371428-17.371429v-33.792c0-48.018286 102.290286-63.926857 102.290286-153.417143A140.580571 140.580571 0 0 0 519.314286 256.658286a148.187429 148.187429 0 0 0-110.08 43.373714l-0.036572-0.073143z m135.570286 365.714286h-51.163429a25.6 25.6 0 0 0-25.6 25.6v51.163428a25.6 25.6 0 0 0 25.6 25.563429h51.163429a25.6 25.6 0 0 0 25.563429-25.6v-51.126857a25.6 25.6 0 0 0-27.062858-25.6h1.462858z"
              fill="''' +
            getColor(1, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_share:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M512 0c282.770286 0 512 229.229714 512 512s-229.229714 512-512 512S0 794.770286 0 512 229.229714 0 512 0z m0 54.857143C259.510857 54.857143 54.857143 259.510857 54.857143 512S259.510857 969.142857 512 969.142857 969.142857 764.489143 969.142857 512 764.489143 54.857143 512 54.857143z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
            <path
              d="M533.76 387.986286V311.296C540.635429 279.222857 566.857143 298.788571 566.857143 298.788571l182.418286 157.513143c40.118857 27.867429 2.742857 48.822857 2.742857 48.822857l-179.602286 156.16c-35.949714 26.514286-38.692571-13.933714-38.692571-13.933714V576.182857C351.341714 519.058286 276.699429 747.702857 276.699429 747.702857c-6.875429 12.544-11.044571 0-11.044572 0-70.509714-342.966857 268.068571-359.716571 268.068572-359.716571z"
              fill="''' +
            getColor(1, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_steam:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M512 0c282.770286 0 512 229.229714 512 512s-229.229714 512-512 512S0 794.770286 0 512 229.229714 0 512 0z m0 54.857143C259.510857 54.857143 54.857143 259.510857 54.857143 512S259.510857 969.142857 512 969.142857 969.142857 764.489143 969.142857 512 764.489143 54.857143 512 54.857143z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
            <path
              d="M620.982857 349.769143c0-19.931429 10.496-38.4 27.501714-48.347429a54.235429 54.235429 0 0 1 54.966858 0.036572c17.005714 9.984 27.428571 28.416 27.428571 48.347428 0 30.793143-24.612571 55.771429-54.930286 55.771429-30.354286 0-54.966857-25.014857-54.966857-55.808z m145.590857-92.050286a126.829714 126.829714 0 0 0-131.072-31.451428 129.682286 129.682286 0 0 0-86.454857 104.886857l-117.101714 180.297143a114.468571 114.468571 0 0 0-45.750857 12.178285l-90.331429-71.68a47.579429 47.579429 0 0 0-66.230857 9.362286A49.371429 49.371429 0 0 0 236.617143 528.822857l89.234286 70.875429a118.381714 118.381714 0 0 0 43.776 123.721143 114.176 114.176 0 0 0 129.426285 4.864 118.125714 118.125714 0 0 0 52.662857-120.137143l142.518858-129.572572a128.731429 128.731429 0 0 0 103.350857-87.771428 131.584 131.584 0 0 0-31.012572-133.12zM437.869714 706.925714c-20.48 0-40.045714-8.228571-54.491428-22.930285a78.921143 78.921143 0 0 1-22.601143-55.332572v-1.243428l38.326857 30.390857a47.542857 47.542857 0 0 0 67.474286-8.411429c16.347429-21.211429 12.653714-51.931429-8.265143-68.498286l-36.352-28.891428a76.470857 76.470857 0 0 1 76.690286 28.525714c18.102857 23.588571 21.394286 55.588571 8.448 82.468572a77.019429 77.019429 0 0 1-69.229715 43.922285z m238.08-264.228571c-50.578286 0-91.574857-41.618286-91.574857-92.964572s40.96-93.001143 91.574857-93.001142c50.541714 0 91.538286 41.654857 91.538286 93.001142 0 51.346286-40.96 92.964571-91.538286 92.964572z"
              fill="''' +
            getColor(1, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_collection:
        svgXml = '''
          <svg viewBox="0 0 1090 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M536.492831 82.641378l-121.121476 243.531127a84.028643 84.028643 0 0 1-61.469066 45.251274l-271.111283 39.338881 196.529256 189.62596c19.586865 19.058383 28.405909 46.308238 23.847752 73.062641l-47.233082 268.336753 243.035675-127.661442a80.923811 80.923811 0 0 1 77.620799 0.330302l240.591445 126.075995-46.176117-266.916457a80.362299 80.362299 0 0 1 24.178053-73.558093l195.406231-189.79111-270.681891-38.711309a82.905619 82.905619 0 0 1-62.36088-45.614606l-120.559964-242.837494c-0.06606-0.198181-0.264241-0.330301-0.495452-0.462422M256.232203 1023.702729c-29.462873 0-57.604542-15.52416-72.7984-42.873105a84.061673 84.061673 0 0 1-8.951165-52.815173l47.332172-268.733114-197.189858-189.72505a82.773498 82.773498 0 0 1-0.561512-117.190891 89.181343 89.181343 0 0 1 45.515515-23.121089l271.738855-39.437972 120.989356-243.762338A82.211986 82.211986 0 0 1 510.06873 4.260886a82.806529 82.806529 0 0 1 63.516934 4.624218 83.13683 83.13683 0 0 1 37.224953 37.158893l120.824205 243.432037 270.516741 39.537062a82.872589 82.872589 0 0 1 54.49971 31.973163 81.419263 81.419263 0 0 1-8.984195 108.999419l-195.406232 189.75808 47.299142 267.709181c6.771176 45.284304-23.781692 87.265596-67.843881 94.565253a86.043481 86.043481 0 0 1-52.220631-8.026321l-241.84659-126.736597-243.134766 127.29811a85.118638 85.118638 0 0 1-38.314947 9.149345"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_down:
        svgXml = '''
          <svg viewBox="0 0 1792 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M1640.445584 0c39.677371 0 71.675252 7.423508 96.377615 22.270525 24.702363 14.975008 40.957287 34.557711 49.276736 58.876099 8.191457 24.318389 8.191457 51.836566 0 82.170556-8.191457 30.461982-25.982279 60.667981-53.372464 90.362014-110.840657 121.719936-217.585585 240.880042-319.978802 357.096342-102.649199 116.472284-201.842628 225.265076-297.580285 326.890344A285.421091 285.421091 0 0 1 916.14157 1023.932164a299.116184 299.116184 0 0 1-106.744929-17.278855 208.498187 208.498187 0 0 1-86.138293-56.828235c-53.372464-58.236142-108.792792-117.752199-166.260985-178.676163L380.497056 588.505012c-57.468193-60.795972-114.552411-120.696004-171.252654-179.572104-56.828235-58.876099-109.816725-115.960318-159.093461-171.508637-23.294457-25.598304-38.397456-52.476523-45.181006-80.122692A129.911393 129.911393 0 0 1 7.017799 81.146624 111.480614 111.480614 0 0 1 54.374662 24.318389c23.038474-14.847016 53.244473-22.270525 90.234022-22.270525 47.868829 0 113.912453-0.383975 198.002882-1.023932C426.574003 0.383975 518.727898 0 618.561284 0h1021.8843z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_a_putaway:
        svgXml = '''
          <svg viewBox="0 0 1755 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M1545.672746 984.504493L877.759845 302.841305 209.993224 984.943332a121.265833 121.265833 0 0 1-174.072789 0 127.702138 127.702138 0 0 1 0-177.5835L791.01601 36.612335a121.265833 121.265833 0 0 1 173.780229 0l754.803015 770.601218a127.702138 127.702138 0 0 1 0 177.5835 121.412113 121.412113 0 0 1-173.926508 0V984.504493z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_open:
        svgXml = '''
          <svg viewBox="0 0 1755 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M1545.363446 37.196369L877.548805 718.759274 209.880423 36.757594a121.247993 121.247993 0 0 0-174.04718 0 127.683351 127.683351 0 0 0 0 177.557375l754.83823 770.487851a121.247993 121.247993 0 0 0 173.754664 0l754.691972-770.487851a127.683351 127.683351 0 0 0 0-177.557375 121.394251 121.394251 0 0 0-173.900921 0v0.292517z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_all:
        svgXml = '''
          <svg viewBox="0 0 2304 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M384.1536 0L0 998.1952H281.6L307.2 870.4l204.3904 0.3072 0.4096 127.6416 281.4464 0.0512L691.0464 0.1024 445.5424 0h-61.44zM510.7712 257.536l0.9728 407.8592H359.1168L510.7712 257.536zM973.1584 0.1024l-128 998.0928h486.0928l25.6-229.7344-203.4688-1.024L1253.888 0.1024zM1533.3376 1.024l-128 998.0416h486.0416l25.6-229.7344-203.4688-1.024L1814.0672 1.024z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
            <path
              d="M1894.7584 639.5392l176.128 2.0992-48.64 305.152 280.4736-331.2128-178.2784-1.3824 50.7392-307.2z"
              fill="''' +
            getColor(1, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_screen:
        svgXml = '''
          <svg viewBox="0 0 1116 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M830.845234 0.000465a71.935861 71.935861 0 0 1 57.232283 115.813944l-301.562946 392.855417v460.277836c0 8.515047-2.000803 16.890503-5.816289 24.521474l-0.651425 1.256319c-14.238275 26.661868-47.460917 36.758946-74.122785 22.47414l-133.914235-71.424027a100.784654 100.784654 0 0 1-53.370267-88.919425v-346.650817L14.93623 115.90747a71.982391 71.982391 0 0 1-14.8897-42.482174L0 72.029387C0 32.199441 32.245506 0.000465 72.075452 0.000465h758.769782z m241.818027 869.791105a37.4569 37.4569 0 0 1 0.884075 74.9138H715.170881a37.4569 37.4569 0 0 1-0.930606-74.9138H1072.709791z m0-201.615838a37.4569 37.4569 0 0 1 0.884075 74.913801H715.170881a37.4569 37.4569 0 0 1-0.930606-74.913801H1072.709791z m0-201.615838a37.4569 37.4569 0 0 1 0.884075 74.913801H715.170881a37.4569 37.4569 0 0 1-0.930606-74.913801H1072.709791z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_return:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M356.281458 493.226667l405.428148-391.926519c23.893333-23.134815 23.893333-60.60563 0-83.664592a62.729481 62.729481 0 0 0-86.546963 0L226.498939 451.39437a57.761185 57.761185 0 0 0 0 83.626667l448.663704 433.720889a62.198519 62.198519 0 0 0 43.311407 17.332148c15.701333 0 31.364741-5.764741 43.235556-17.370074 23.893333-23.096889 23.893333-60.491852 0-83.588741L356.319384 493.226667"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_delete:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M743.018667 984.618667H250.901333c-41.344 0-75.093333-33.28-75.690666-74.496L137.365333 229.546667a37.845333 37.845333 0 0 1 35.712-39.893334c21.333333-1.109333 38.741333 14.805333 39.893334 35.712l37.845333 681.386667 0.085333 2.133333h492.117334l0.042666-2.133333 37.845334-681.386667a38.186667 38.186667 0 0 1 39.936-35.712c20.864 1.152 36.821333 19.029333 35.669333 39.893334l-37.802667 680.533333a75.776 75.776 0 0 1-75.690666 74.496z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
            <path
              d="M913.344 227.498667H80.533333a37.845333 37.845333 0 0 1 0-75.690667h832.853334a37.845333 37.845333 0 0 1 0 75.690667zM686.229333 738.56H307.690667v56.746667c0 20.906667 16.938667 37.888 37.845333 37.888h302.848c20.906667 0 37.845333-16.938667 37.845333-37.845334V738.56z"
              fill="''' +
            getColor(1, color, colors, '#333333') +
            '''"
            />
            <path
              d="M678.634667 227.498667a37.845333 37.845333 0 0 1-37.845334-37.845334V113.92a37.888 37.888 0 0 0-37.845333-37.845333H390.933333a37.888 37.888 0 0 0-37.845333 37.845333v75.733333a37.845333 37.845333 0 1 1-75.690667 0V113.92A113.706667 113.706667 0 0 1 390.933333 0.426667h212.053334a113.706667 113.706667 0 0 1 113.493333 113.536v75.733333c0 20.906667-16.938667 37.845333-37.845333 37.845333z"
              fill="''' +
            getColor(2, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_close:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M640.512 512l357.568-356.992A90.24 90.24 0 0 0 870.336 27.52L512.832 384.512 155.264 27.52A90.24 90.24 0 1 0 27.52 155.008L385.024 512 27.584 868.992a90.24 90.24 0 1 0 127.68 127.488l357.568-356.928 357.504 356.928a90.24 90.24 0 0 0 127.68-127.552l-357.504-356.928z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_assistant:
        svgXml = '''
          <svg viewBox="0 0 1194 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M604.16 197.973333H546.133333c-225.28 0-409.6 184.32-409.6 409.6v331.093334c0 37.546667 30.72 64.853333 64.853334 64.853333h747.52c37.546667 0 64.853333-30.72 64.853333-64.853333v-331.093334c0-225.28-184.32-409.6-409.6-409.6m0 98.986667c170.666667 0 310.613333 139.946667 310.613333 310.613333v296.96H235.52v-296.96c0-170.666667 139.946667-310.613333 310.613333-310.613333h58.026667"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
            <path
              d="M573.44 10.24c-78.506667 0-143.36 64.853333-143.36 143.36s64.853333 143.36 143.36 143.36S716.8 232.106667 716.8 153.6 655.36 10.24 573.44 10.24m0 98.986667c23.893333 0 44.373333 20.48 44.373333 44.373333 0 23.893333-20.48 44.373333-44.373333 44.373333-23.893333 0-44.373333-20.48-44.373333-44.373333 3.413333-23.893333 20.48-44.373333 44.373333-44.373333M768 457.386667H382.293333c-37.546667 0-64.853333 30.72-64.853333 64.853333v163.84c0 37.546667 30.72 64.853333 64.853333 64.853333h389.12c37.546667 0 64.853333-30.72 64.853334-64.853333v-163.84c0-34.133333-30.72-64.853333-68.266667-64.853333z m-30.72 197.973333h-320.853333v-98.986667h320.853333v98.986667z"
              fill="''' +
            getColor(1, color, colors, '#333333') +
            '''"
            />
            <path
              d="M1044.957867 746.222933V561.902933C1044.957867 531.182933 1068.8512 510.702933 1096.157867 510.702933s51.2 23.893333 51.2 51.2v184.32c0 27.306667-23.893333 51.2-51.2 51.2S1044.957867 773.5296 1044.957867 746.222933"
              fill="''' +
            getColor(2, color, colors, '#333333') +
            '''"
            />
            <path
              d="M3.413333 747.52v-184.32c0-27.306667 23.893333-51.2 51.2-51.2s51.2 23.893333 51.2 51.2v184.32c0 27.306667-23.893333 51.2-51.2 51.2-27.306667-3.413333-51.2-23.893333-51.2-51.2"
              fill="''' +
            getColor(3, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_news:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M265.216 812.544V454.997333a236.680533 236.680533 0 0 1 236.475733-236.407466 236.680533 236.680533 0 0 1 236.4416 236.407466v357.546667h102.4V454.997333c0-187.118933-151.722667-338.807467-338.875733-338.807466-187.0848 0-338.807467 151.688533-338.807467 338.807466v357.546667h102.4z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
            <path
              d="M849.749333 844.219733H153.6a51.2 51.2 0 1 1 0-102.4h696.149333a51.2 51.2 0 0 1 0 102.4M552.891733 51.2v85.981867a51.2 51.2 0 0 1-102.4 0V51.2a51.2 51.2 0 1 1 102.4 0M565.248 1010.653867H438.0672a51.2 51.2 0 1 1 0-102.4h127.1808a51.2 51.2 0 1 1 0 102.4"
              fill="''' +
            getColor(1, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_search:
        svgXml = '''
          <svg viewBox="0 0 1121 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M712.455934 742.752697m51.71981-51.71981l0 0q51.71981-51.71981 103.439621 0l172.399367 172.399367q51.71981 51.71981 0 103.439621l0 0q-51.71981 51.71981-103.43962 0l-172.399368-172.399368q-51.71981-51.71981 0-103.43962Z"
              fill="''' +
            getColor(0, color, colors, '#333333') +
            '''"
            />
            <path
              d="M463.238095 0a463.238095 463.238095 0 1 1 0 926.47619 463.238095 463.238095 0 0 1 0-926.47619z m0 146.285714a316.952381 316.952381 0 1 0 0 633.904762 316.952381 316.952381 0 0 0 0-633.904762z"
              fill="''' +
            getColor(1, color, colors, '#333333') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_a_homepage:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M783.331556 945.408h0.739555c34.104889 0 65.991111-13.084444 90.140445-36.949333a127.203556 127.203556 0 0 0 37.944888-90.225778V406.044444a79.246222 79.246222 0 0 0-31.459555-61.610666L569.059556 95.687111a114.432 114.432 0 0 0-142.336 0.142222l-309.447112 248.32a80.071111 80.071111 0 0 0-32.199111 62.72v411.420445a128.028444 128.028444 0 0 0 127.914667 127.118222h570.311111z m-0.227556 70.855111H212.792889a197.262222 197.262222 0 0 1-139.662222-57.514667A197.404444 197.404444 0 0 1 14.222222 818.488889V406.471111a150.897778 150.897778 0 0 1 59.562667-118.300444L382.577778 40.334222a185.201778 185.201778 0 0 1 230.542222-0.170666l311.125333 248.376888a149.333333 149.333333 0 0 1 58.794667 116.906667V818.346667a197.546667 197.546667 0 0 1-59.022222 140.515555 197.518222 197.518222 0 0 1-139.747556 57.400889h-1.137778z"
              fill="''' +
            getColor(0, color, colors, '#666666') +
            '''"
            />
            <path
              d="M505.287111 824.888889C485.432889 824.888889 469.333333 809.699556 469.333333 790.954667V460.600889c0-18.773333 16.099556-33.934222 35.953778-33.934222 19.825778 0 35.925333 15.160889 35.925333 33.934222v330.353778c0 18.744889-16.099556 33.934222-35.925333 33.934222"
              fill="''' +
            getColor(1, color, colors, '#666666') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_my:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M502.869333 72.618667A195.271111 195.271111 0 0 0 307.768889 267.662222a195.271111 195.271111 0 0 0 195.072 195.043556 195.299556 195.299556 0 0 0 195.072-195.043556 195.299556 195.299556 0 0 0-195.072-195.043555m0 462.705777c-147.626667 0-267.662222-120.035556-267.662222-267.662222S355.214222 0 502.840889 0s267.662222 120.035556 267.662222 267.662222-120.035556 267.662222-267.662222 267.662222M436.110222 928.995556l1.991111 0.028444c55.608889 3.128889 112.042667 2.275556 167.708445-2.332444a725.276444 725.276444 0 0 0 108.572444-15.701334c60.017778-11.804444 99.356444-32.426667 111.616-58.168889a73.187556 73.187556 0 0 0 0-63.175111c-12.288-25.856-50.688-46.08-111.047111-58.510222a780.743111 780.743111 0 0 0-108.657778-15.274667 1174.954667 1174.954667 0 0 0-206.620444-0.085333 780.629333 780.629333 0 0 0-109.084445 15.132444 39.253333 39.253333 0 0 1-3.640888 0.625778 159.687111 159.687111 0 0 0-109.027556 60.984889 72.248889 72.248889 0 0 0-5.774222 28.245333v0.113778c0 11.036444 2.503111 22.101333 7.196444 32 12.600889 25.856 52.110222 46.449778 111.075556 57.656889 36.408889 8.163556 72.533333 13.425778 108.657778 15.843556 1.223111 0.113778 2.417778 0.284444 3.612444 0.455111 10.581333 1.763556 21.219556 2.588444 32.256 2.161778h1.137778z m68.835556 74.524444c-23.182222 0-46.279111-0.625778-69.347556-1.877333a230.997333 230.997333 0 0 1-43.178666-2.901334 781.824 781.824 0 0 1-116.764445-17.123555c-83.2-15.786667-138.040889-48.554667-161.763555-97.223111A148.508444 148.508444 0 0 1 99.555556 820.821333a145.379556 145.379556 0 0 1 14.222222-62.776889c1.024-1.991111 2.190222-3.982222 3.527111-5.774222a232.817778 232.817778 0 0 1 159.943111-92.814222 849.863111 849.863111 0 0 1 116.792889-16.099556 1253.148444 1253.148444 0 0 1 217.969778 0.056889c39.111111 2.730667 78.933333 8.334222 117.845333 16.64 84.451556 17.379556 138.922667 50.488889 161.735111 98.360889a145.664 145.664 0 0 1 0 125.639111c-23.04 48.384-77.653333 81.351111-162.275555 98.048-38.115556 8.504889-78.108444 14.307556-118.044445 17.038223a1287.879111 1287.879111 0 0 1-106.353778 4.352z"
              fill="''' +
            getColor(0, color, colors, '#666666') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_stock:
        svgXml = '''
          <svg viewBox="0 0 1084 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M767.759059 0c174.230588 0 315.934118 141.763765 315.934117 315.994353l0.060236 23.190588a41.953882 41.953882 0 0 1 0 12.830118l-0.030118 339.124706c0 174.170353-141.733647 315.934118-315.934118 315.934117h-451.764705C141.733647 1007.073882 0 865.310118 0 691.139765V315.994353C0 141.763765 141.763765 0 315.994353 0h451.764706z m232.56847 387.282824h-277.835294v154.563764c0 15.058824-8.101647 28.912941-21.172706 36.261647-6.324706 3.644235-13.432471 5.421176-20.48 5.421177-7.469176 0-14.908235-1.987765-21.473882-5.872941l-117.458823-70.53553-117.519059 70.53553a41.652706 41.652706 0 0 1-41.953883 0.451764 41.562353 41.562353 0 0 1-21.172706-36.261647V387.312941H83.335529v303.856941c0 128.210824 104.387765 232.568471 232.658824 232.568471h451.764706c128.301176 0 232.598588-104.357647 232.598588-232.568471l-0.030118-303.856941zM639.156706 83.365647h-194.529882v384.903529l75.806117-45.568a41.562353 41.562353 0 0 1 21.443765-5.872941c7.469176 0 14.908235 1.927529 21.473882 5.872941l75.806118 45.568V83.365647z m128.602353 0l-45.266824-0.030118v220.581647h277.564236c-6.324706-122.669176-108.062118-220.551529-232.297412-220.551529z m-406.497883-0.030118h-45.266823c-124.205176 0-226.002824 97.882353-232.327529 220.581647h277.594352V83.335529z"
              fill="''' +
            getColor(0, color, colors, '#666666') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_a_shopping_mall:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M261.269394 298.212967c-21.845291 0-94.74826 8.817761-115.427331 121.542875l-38.115481 296.305201c-12.430198 83.057616-2.78755 143.189055 28.529722 179.540984 30.947495 35.982152 86.357165 53.475452 169.301004 53.475452h412.187643c51.768788 0 122.367762-10.325313 165.06279-59.61944 33.848823-39.054146 45.511023-97.194478 34.616822-172.856552l-38.257704-297.130089c-17.151967-75.946519-60.216772-121.258431-115.370442-121.258431H261.269394zM717.744951 1023.146668H305.557308c-105.813128 0-179.540984-25.884394-225.421784-79.189179-46.051466-53.447007-61.439881-133.546407-45.738578-238.079537l38.286148-297.52831c24.974174-136.447735 117.162439-184.148975 188.5863-184.148976h502.527023c71.679861 0 158.719691 47.50213 188.045857 180.93476 0.227555 1.052442 0.426666 2.161774 0.568887 3.24266l38.399926 298.267864c13.994639 97.3367-3.527104 175.359659-52.024788 231.338217-48.327017 55.751003-124.728646 85.162501-221.012904 85.162501z"
              fill="''' +
            getColor(0, color, colors, '#666666') +
            '''"
            />
            <path
              d="M724.514716 287.34721A36.977706 36.977706 0 0 1 687.508565 250.312616a176.46899 176.46899 0 0 0-176.269879-176.298324h-0.796443c-46.961686 0-91.022045 18.14752-124.273536 51.114567a175.160548 175.160548 0 0 0-52.16701 124.387314 37.375927 37.375927 0 0 1-37.00615 37.319038h-0.085333a36.636373 36.636373 0 0 1-36.977706-36.522595c0.312888-67.98209 26.623948-130.730412 74.126078-177.805877A248.717739 248.717739 0 0 1 510.271577 0.001991h1.137775c137.84151 0 250.111514 112.298448 250.111514 250.310625a36.977706 36.977706 0 0 1-37.00615 37.034594M657.641957 509.725444h-2.275551a36.977706 36.977706 0 1 1 0-74.040744c20.47996 0 38.200815 16.554634 38.200814 37.034594 0 20.451516-15.445303 37.00615-35.896819 37.00615M369.784739 509.725444h-2.275551a36.977706 36.977706 0 1 1 0-74.040744c20.47996 0 38.115481 16.554634 38.115481 37.034594 0 20.451516-15.416859 37.00615-35.83993 37.00615"
              fill="''' +
            getColor(1, color, colors, '#666666') +
            '''"
            />
          </svg>
        ''';
        break;
    }

    return SvgPicture.string(svgXml, width: this.size, height: this.size);
  }
}
