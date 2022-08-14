import 'package:flutter/cupertino.dart';
import 'package:flutter_svg/svg.dart';

enum IconNames {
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
  icon_pengyouquan,
  icon_qqkongjian,
  icon_qqhaoyou,
  icon_gengduo,
  icon_weixin,
  icon_weibo,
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
  icon_we_chat,
  icon_alipay,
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
      case 'icon_pengyouquan':
        iconName = IconNames.icon_pengyouquan;
        break;
      case 'icon_qqkongjian':
        iconName = IconNames.icon_qqkongjian;
        break;
      case 'icon_qqhaoyou':
        iconName = IconNames.icon_qqhaoyou;
        break;
      case 'icon_gengduo':
        iconName = IconNames.icon_gengduo;
        break;
      case 'icon_weixin':
        iconName = IconNames.icon_weixin;
        break;
      case 'icon_weibo':
        iconName = IconNames.icon_weibo;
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
      case 'icon_we_chat':
        iconName = IconNames.icon_we_chat;
        break;
      case 'icon_alipay':
        iconName = IconNames.icon_alipay;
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
              d="M555.1616 590.848c-2.9184 32.1536-23.3472 47.1552-43.52 47.1552-14.9504 0 0 0 0 0-19.0976-3.584-33.9968-11.776-40.4992-44.2368l-26.368-303.616c0-30.5152 37.12-57.5488 68.608-57.5488 31.488 0 65.3824 28.2624 65.3824 58.7264l-23.552 299.52z m-43.3664 86.8864a57.0368 57.0368 0 1 0 0 114.0736 57.0368 57.0368 0 0 0 0-114.0736z"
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
              d="M526.29504 523.30496m-491.52 0a491.52 491.52 0 1 0 983.04 0 491.52 491.52 0 1 0-983.04 0Z"
              fill="''' +
            getColor(0, color, colors, '#FF6B10') +
            '''"
            />
            <path
              d="M567.74656 599.04c-2.82624 30.80192-22.40512 45.21984-41.7792 45.21984-14.336 0 0 0 0 0-18.35008-3.44064-32.64512-11.30496-38.912-42.47552L461.78304 310.31296c0-29.2864 35.6352-55.21408 65.82272-55.21408 30.22848 0 62.79168 27.11552 62.79168 56.36096l-22.65088 287.5392z m-41.65632 83.3536a54.76352 54.76352 0 1 0 0 109.48608 54.76352 54.76352 0 0 0 0-109.48608z"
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
      case IconNames.icon_pengyouquan:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M512 512m-512 0a512 512 0 1 0 1024 0 512 512 0 1 0-1024 0Z"
              fill="''' +
            getColor(0, color, colors, '#83CC60') +
            '''"
            />
            <path
              d="M620.27581 443.184762V267.776s-85.869714-46.006857-186.09981-10.532571l186.09981 185.941333z m16.249904 103.192381V275.017143s101.510095 45.982476 130.121143 157.696L636.525714 546.377143z m-54.613333 78.872381l187.392-176.152381s33.158095 53.881905-16.286476 176.152381H581.924571z m-95.670857 22.332952h253.074286s-30.549333 82.773333-139.897905 116.955429l-113.176381-116.955429z m-82.614857-55.881143v164.912762s65.731048 42.069333 178.297904 13.81181L403.626667 591.701333z m-146.407619 8.533334l128.182857-114.992762v261.485714S307.95581 719.85981 257.219048 600.234667z m-3.254858-18.407619s-29.330286-94.573714 11.702858-176.725334h176.310857L253.96419 581.839238z m22.77181-195.169524s37.095619-84.053333 137.935238-123.501714l120.356572 123.513904H276.72381z"
              fill="''' +
            getColor(1, color, colors, '#FFFFFF') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_qqkongjian:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M512.034133 512m-512 0a512 512 0 1 0 1024 0 512 512 0 1 0-1024 0Z"
              fill="''' +
            getColor(0, color, colors, '#F6D06D') +
            '''"
            />
            <path
              d="M792.28099 458.276571c-5.193143-13.872762-193.657905-26.270476-193.657904-26.270476S528.917943 268.190476 512.034133 268.190476c-16.847238 0-86.613333 163.815619-86.613333 163.815619S237.7728 444.342857 231.799467 458.276571c-6.009905 13.945905 140.129524 127.536762 140.129523 127.536762S328.750324 758.28419 338.844038 765.842286C348.937752 773.400381 512.034133 680.838095 512.034133 680.838095s161.840762 95.780571 173.226667 85.016381c8.289524-7.92381-14.09219-104.838095-26.209524-153.86819-0.390095-1.584762-63.305143 6.546286-133.046857 6.985143-61.927619 0.390095-131.023238-3.535238-131.023238-3.535239l161.267809-112.067047s-50.115048-8.557714-88.198095-11.76381c-54.393905-4.571429-102.058667-4.486095-96.121905-5.875809 9.435429-2.243048 75.52-8.045714 140.117334-5.900191 58.965333 1.950476 117.296762 11.751619 117.296762 11.751619l-161.28 107.349334s35.230476 5.083429 64.463238 6.119619c55.686095 1.999238 123.648 0.560762 123.526095 0-2.072381-8.20419-3.900952-19.224381-3.900952-19.224381s145.310476-113.664 140.129523-127.536762z"
              fill="''' +
            getColor(1, color, colors, '#FFFFFF') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_qqhaoyou:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M512.013166 512m-512 0a512 512 0 1 0 1024 0 512 512 0 1 0-1024 0Z"
              fill="''' +
            getColor(0, color, colors, '#73C1E5') +
            '''"
            />
            <path
              d="M743.827261 597.955048c-10.752-62.366476-55.79581-103.228952-55.79581-103.228953 6.424381-56.612571-17.16419-66.669714-17.16419-66.669714C665.905737 252.879238 515.365547 255.926857 512.183832 256.01219c-3.169524-0.085333-153.746286-3.132952-158.683428 172.044191 0 0-23.588571 10.057143-17.176381 66.681905 0 0-45.04381 40.850286-55.771429 103.216762 0 0-5.729524 105.386667 51.504762 12.909714 0 0 12.873143 35.132952 36.461714 66.669714 0 0-42.203429 14.34819-38.595047 51.614476 0 0-1.462857 41.569524 90.087619 38.704762 0 0 64.365714-4.998095 83.687619-32.256h17.017905c19.309714 27.245714 83.663238 32.256 83.663238 32.256 91.538286 2.864762 90.09981-38.704762 90.099809-38.704762 3.57181-37.266286-38.595048-51.614476-38.595047-51.614476 23.588571-31.536762 36.461714-66.681905 36.461714-66.681905 57.173333 92.489143 51.480381-12.897524 51.480381-12.897523z"
              fill="''' +
            getColor(1, color, colors, '#FFFFFF') +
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
      case IconNames.icon_weixin:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M512 512m-512 0a512 512 0 1 0 1024 0 512 512 0 1 0-1024 0Z"
              fill="''' +
            getColor(0, color, colors, '#68C66D') +
            '''"
            />
            <path
              d="M611.230476 417.133714c6.448762 0 12.8 0.475429 19.114667 1.158096C613.168762 339.175619 527.676952 280.380952 430.08 280.380952 320.987429 280.380952 231.619048 353.974857 231.619048 447.414857c0 53.930667 29.744762 98.218667 79.420952 132.571429l-19.846095 59.087238 69.363809-34.425905c24.856381 4.85181 44.763429 9.862095 69.534476 9.862095 6.229333 0 12.397714-0.304762 18.529524-0.792381a144.64 144.64 0 0 1-6.131809-41.142857c0-85.796571 74.459429-155.428571 168.728381-155.428571z m-106.703238-53.248c14.945524 0 24.832 9.74019 24.832 24.515048 0 14.726095-9.886476 24.576-24.832 24.576-14.884571 0-29.805714-9.849905-29.805714-24.576 0-14.774857 14.921143-24.515048 29.805714-24.515048z m-138.898286 49.091048c-14.896762 0-29.903238-9.849905-29.903238-24.576 0-14.774857 15.006476-24.515048 29.903238-24.515048 14.872381 0 24.771048 9.74019 24.771048 24.515048 0 14.726095-9.910857 24.576-24.771048 24.576zM792.380952 570.209524c0-78.518857-79.408762-142.518857-168.594285-142.518857-94.427429 0-168.789333 64-168.789334 142.518857 0 78.640762 74.361905 142.506667 168.801524 142.506666 19.748571 0 39.69219-4.900571 59.538286-9.825523l54.442667 29.500952-14.921143-49.078857C762.697143 653.726476 792.380952 614.509714 792.380952 570.209524zM569.051429 545.645714c-9.874286 0-19.833905-9.728-19.833905-19.651047 0-9.788952 9.97181-19.626667 19.846095-19.626667 15.006476 0 24.832 9.837714 24.832 19.626667 0 9.923048-9.825524 19.651048-24.832 19.651047z m109.177904 0c-9.801143 0-19.712-9.728-19.712-19.651047 0-9.788952 9.910857-19.626667 19.712-19.626667 14.872381 0 24.832 9.837714 24.832 19.626667 0 9.923048-9.947429 19.651048-24.832 19.651047z"
              fill="''' +
            getColor(1, color, colors, '#FFFFFF') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_weibo:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M512 512m-512 0a512 512 0 1 0 1024 0 512 512 0 1 0-1024 0Z"
              fill="''' +
            getColor(0, color, colors, '#FB8270') +
            '''"
            />
            <path
              d="M675.900952 533.967238c8.69181 6.753524 14.811429 14.884571 18.346667 24.380952 3.535238 9.496381 4.998095 19.382857 4.352 29.696a106.666667 106.666667 0 0 1-6.765714 30.890667 116.553143 116.553143 0 0 1-14.957715 28.001524 184.734476 184.734476 0 0 1-37.180952 38.631619 242.212571 242.212571 0 0 1-42.971428 26.550857 259.986286 259.986286 0 0 1-44.653715 16.652191 369.529905 369.529905 0 0 1-77.726476 12.55619c-10.459429 0.487619-18.590476 0.731429-24.380952 0.731429-5.790476 0-13.531429-0.414476-23.174096-1.219048a273.92 273.92 0 0 1-32.109714-4.827429 311.966476 311.966476 0 0 1-36.937143-10.142476 207.494095 207.494095 0 0 1-37.656381-17.127619A195.620571 195.620571 0 0 1 285.098667 682.666667c-11.117714-10.300952-20.528762-22.698667-28.257524-37.180953a93.257143 93.257143 0 0 1-10.374095-29.927619c-1.767619-10.617905-2.657524-24.137143-2.657524-40.557714 0-7.070476 1.206857-15.11619 3.620571-24.137143 2.413714-9.020952 6.680381-18.992762 12.8-29.927619 6.107429-10.947048 14.482286-22.857143 25.100191-35.730286 10.617905-12.873143 24.137143-27.038476 40.557714-42.483809a412.062476 412.062476 0 0 1 49.968762-40.313905 218.404571 218.404571 0 0 1 55.271619-27.282286c9.020952-3.218286 18.992762-4.985905 29.939809-5.302857 10.934857-0.329143 19.95581 1.450667 27.038477 5.302857 3.218286 3.535238 6.265905 7.168 9.167238 10.861715 2.901333 3.705905 4.827429 8.289524 5.790476 13.775238 0.975238 4.498286 1.048381 8.838095 0.243809 13.019428-0.804571 4.193524-1.694476 8.374857-2.657523 12.556191-0.963048 4.181333-1.767619 8.20419-2.413715 12.068571-0.646095 3.864381-0.316952 7.399619 0.975238 10.617905 5.461333 0.646095 10.776381 0.402286 15.920762-0.719238a114.846476 114.846476 0 0 0 14.969905-4.33981c4.827429-1.77981 9.74019-3.632762 14.726095-5.558857 4.998095-1.926095 10.215619-3.376762 15.689143-4.339809a128.24381 128.24381 0 0 1 25.831619-2.182096c8.533333 0.170667 16.249905 1.377524 23.161905 3.632762 6.936381 2.243048 12.641524 5.705143 17.152 10.374096 4.510476 4.668952 7.241143 10.703238 8.204191 18.102857 0.646095 4.510476 0.329143 8.69181-0.963048 12.55619-1.29219 3.864381-2.657524 7.484952-4.108191 10.861714a60.233143 60.233143 0 0 0-3.376761 10.386286 20.358095 20.358095 0 0 0 0.731428 11.093334c0.963048 2.255238 3.291429 4.352 6.997333 6.278095 3.693714 1.938286 7.960381 3.864381 12.8 5.790476 4.815238 1.938286 9.886476 4.022857 15.201524 6.278095 5.302857 2.255238 9.898667 4.827429 13.750857 7.728762z m-121.660952 150.150095c8.374857-5.156571 16.822857-12.239238 25.35619-21.248a117.23581 117.23581 0 0 0 20.760381-30.171428c5.302857-11.093333 8.289524-23.015619 8.923429-35.718095 0.646095-12.726857-2.57219-25.514667-9.654857-38.4a99.657143 99.657143 0 0 0-22.454857-27.026286 108.153905 108.153905 0 0 0-29.68381-17.627429 162.328381 162.328381 0 0 0-34.998857-9.411047 245.711238 245.711238 0 0 0-37.912381-2.889143c-24.771048 0-46.738286 2.56-65.889524 7.716571-19.151238 5.156571-35.718095 11.910095-49.737143 20.272762-13.994667 8.374857-25.344 17.871238-34.035809 28.489143-8.679619 10.617905-14.799238 21.406476-18.334476 32.353524a68.937143 68.937143 0 0 0-3.145143 31.622095c1.450667 10.459429 4.754286 20.358095 9.898667 29.68381a96.304762 96.304762 0 0 0 20.028952 25.11238 105.094095 105.094095 0 0 0 27.282286 17.859048 191.049143 191.049143 0 0 0 56.246857 15.213714 249.782857 249.782857 0 0 0 54.79619 0.24381c17.383619-1.938286 33.231238-5.315048 47.555048-10.142476 14.32381-4.827429 25.990095-10.142476 34.998857-15.932953z m-63.24419-152.563809c6.436571 2.57219 12.55619 5.473524 18.346666 8.691809 5.790476 3.218286 10.947048 7.558095 15.445334 13.031619 3.218286 3.864381 6.046476 8.69181 8.448 14.482286 2.425905 5.790476 4.10819 11.995429 5.071238 18.590476 0.975238 6.595048 1.219048 13.287619 0.731428 20.041143a51.321905 51.321905 0 0 1-4.583619 18.334476c-2.584381 5.802667-5.729524 11.678476-9.423238 17.627429a87.686095 87.686095 0 0 1-13.519238 16.65219 86.552381 86.552381 0 0 1-19.065905 13.775238c-7.399619 4.010667-16.420571 6.985143-27.038476 8.923429-19.309714 3.535238-37.814857 1.767619-55.515429-5.315048a83.870476 83.870476 0 0 1-41.520761-35.242666c-3.864381-12.55619-5.961143-23.649524-6.278096-33.316572-0.329143-9.654857 2.255238-20.114286 7.728762-31.378285 4.181333-8.69181 10.532571-16.822857 19.065905-24.380953a105.728 105.728 0 0 1 29.45219-18.346666 108.81219 108.81219 0 0 1 35.474286-8.204191 85.284571 85.284571 0 0 1 37.180953 6.034286z m-76.763429 118.759619c11.910095 0.975238 21.00419-1.926095 27.282286-8.679619 6.278095-6.765714 9.654857-14.32381 10.130285-22.698667 0.487619-8.362667-1.926095-15.847619-7.241142-22.442667-5.302857-6.607238-13.592381-9.264762-24.868572-7.972571-8.679619 0.975238-15.445333 4.668952-20.272762 11.105524-4.827429 6.436571-7.558095 13.287619-8.20419 20.516571a32.24381 32.24381 0 0 0 4.583619 20.041143c3.705905 6.107429 9.898667 9.496381 18.590476 10.130286zM611.693714 292.571429c23.503238 0 45.470476 3.132952 65.901715 9.411047 20.443429 6.278095 38.302476 15.36 53.589333 27.282286a128.341333 128.341333 0 0 1 35.961905 43.446857c8.69181 17.066667 13.04381 36.376381 13.043809 57.941333 0 10.605714-2.57219 18.590476-7.728762 23.893334-5.144381 5.315048-10.703238 8.045714-16.65219 8.20419-5.961143 0.170667-11.50781-2.084571-16.652191-6.753524-5.156571-4.668952-7.728762-11.824762-7.728762-21.479619 0-12.885333-3.535238-25.112381-10.617904-36.693333a108.946286 108.946286 0 0 0-28.001524-30.415238c-11.580952-8.69181-24.868571-15.530667-39.838476-20.528762a143.420952 143.420952 0 0 0-45.616762-7.472762c-9.984 0-17.383619-2.413714-22.211048-7.241143-4.827429-4.839619-7.070476-10.22781-6.753524-16.176762 0.316952-5.961143 3.291429-11.337143 8.923429-16.176762 5.632-4.827429 13.763048-7.241143 24.380952-7.241142z m0 77.251047c29.93981 0 52.626286 7.643429 68.071619 22.918095 15.457524 15.299048 23.174095 38.4 23.174096 69.290667 0 9.654857-1.609143 16.493714-4.827429 20.516572-3.218286 4.022857-6.753524 5.790476-10.617905 5.315047-3.864381-0.487619-7.399619-2.816-10.617905-6.997333-3.218286-4.193524-4.827429-9.825524-4.827428-16.908191 0-18.980571-5.485714-34.108952-16.420572-45.372952-10.934857-11.27619-25.58781-16.896-43.934476-16.896-6.107429 0-10.617905-1.706667-13.519238-5.071238-2.889143-3.388952-4.33981-7.009524-4.339809-10.861714 0-3.864381 1.52381-7.484952 4.583619-10.873905 3.047619-3.376762 7.484952-5.059048 13.287619-5.059048z"
              fill="''' +
            getColor(1, color, colors, '#FFFFFF') +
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
      case IconNames.icon_we_chat:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M0 0m93.090909 0l837.818182 0q93.090909 0 93.090909 93.090909l0 837.818182q0 93.090909-93.090909 93.090909l-837.818182 0q-93.090909 0-93.090909-93.090909l0-837.818182q0-93.090909 93.090909-93.090909Z"
              fill="''' +
            getColor(0, color, colors, '#0BDA66') +
            '''"
            />
            <path
              d="M635.810909 402.455273c8.005818 0 15.941818 0.581818 23.784727 1.419636C638.208 305.687273 531.712 232.727273 410.158545 232.727273 274.245818 232.727273 162.909091 324.049455 162.909091 440.017455c0 66.932364 37.050182 121.879273 98.932364 164.538181l-24.715637 73.309091 86.411637-42.728727c30.952727 6.050909 55.761455 12.241455 86.62109 12.241455 7.749818 0 15.429818-0.372364 23.063273-0.977455a178.874182 178.874182 0 0 1-7.633454-51.060364c0-106.472727 92.765091-192.884364 210.199272-192.884363z m-134.679273-66.629818c19.223273 0 31.953455 12.078545 31.953455 30.417454 0 18.245818-12.730182 30.487273-31.953455 30.487273-19.153455 0-38.330182-12.241455-38.330181-30.487273 0-18.338909 19.176727-30.417455 38.330181-30.417454z m-173.265454 60.904727c-19.153455 0-38.446545-12.241455-38.446546-30.487273 0-18.338909 19.316364-30.417455 38.446546-30.417454 19.106909 0 31.837091 12.078545 31.837091 30.417454 0 18.245818-12.730182 30.487273-31.837091 30.487273zM861.090909 593.012364c0-97.815273-99.258182-177.547636-210.734545-177.547637-118.039273 0-210.990545 79.732364-210.990546 177.570909 0 97.931636 92.951273 177.501091 210.990546 177.501091 24.692364 0 49.617455-6.120727 74.426181-12.264727l68.072728 36.770909-18.664728-61.160727C823.994182 697.041455 861.090909 648.192 861.090909 593.012364z m-279.598545-27.601455c-12.427636 0-24.971636-12.753455-24.971637-25.786182 0-12.823273 12.544-25.739636 24.971637-25.739636 18.874182 0 31.255273 12.916364 31.255272 25.739636 0 13.032727-12.381091 25.786182-31.255272 25.786182z m135.796363 0c-12.381091 0-24.901818-12.753455-24.901818-25.786182 0-12.823273 12.520727-25.739636 24.901818-25.739636 18.781091 0 31.348364 12.916364 31.348364 25.739636 0 13.032727-12.567273 25.786182-31.348364 25.786182z"
              fill="''' +
            getColor(1, color, colors, '#FFFFFF') +
            '''"
            />
          </svg>
        ''';
        break;
      case IconNames.icon_alipay:
        svgXml = '''
          <svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M0 0m93.090909 0l837.818182 0q93.090909 0 93.090909 93.090909l0 837.818182q0 93.090909-93.090909 93.090909l-837.818182 0q-93.090909 0-93.090909-93.090909l0-837.818182q0-93.090909 93.090909-93.090909Z"
              fill="''' +
            getColor(0, color, colors, '#0F8EED') +
            '''"
            />
            <path
              d="M608.256 575.208727c47.802182-85.410909 65.163636-166.609455 65.163636-166.609454h-160.814545v-59.810909h191.278545v-25.6h-191.278545V233.472h-86.900364v89.716364H251.787636v25.6h173.917091v59.810909H277.876364v25.6h299.985454c0 4.305455 0 4.305455-4.352 8.517818 0 29.905455-21.736727 72.610909-39.098182 106.821818-221.719273-85.410909-286.906182-34.210909-304.337454-25.6-147.805091 102.493091-8.727273 230.632727 13.009454 226.397091 156.532364 34.210909 256.465455-29.905455 326.050909-111.104 4.375273 4.305455 8.727273 4.305455 13.032728 4.305455 47.802182 25.6 278.248727 132.421818 278.248727 132.421818v-128.139637c-34.816 0-160.814545-42.705455-252.16-72.610909z m-113.012364 38.4c-108.706909 136.727273-239.080727 94.021818-260.817454 85.434182-52.177455-12.8-69.538909-106.728727-4.352-136.634182 108.706909-34.210909 204.334545 4.282182 273.896727 38.4-4.375273 8.517818-8.727273 12.8-8.727273 12.8z"
              fill="''' +
            getColor(1, color, colors, '#FFFFFF') +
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
