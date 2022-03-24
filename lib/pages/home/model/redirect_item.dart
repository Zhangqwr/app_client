import 'dart:ui';

import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:flutter/cupertino.dart';

/// 跳转参数
class RedirectArgs {
  String title;
  String? subtitle;
  String icon;
  Color backgroundColor;
  Color titleColor;
  String url;

  RedirectArgs({
    required this.title,
    required this.icon,
    required this.backgroundColor,
    required this.titleColor,
    required this.url,
    this.subtitle,
  });

  static List<RedirectArgs> towItems() {
    return [
      RedirectArgs(
        title: S.current.ornamentsCatalogue,
        icon: Assets.images.home.catalogue.path,
        titleColor: const Color(0xFF0080F8),
        backgroundColor: const Color(0x260080F8),
        url: 'https://www.baidu.com',
      ),
      RedirectArgs(
        title: S.current.hotRecommend,
        icon: Assets.images.home.recommend.path,
        titleColor: const Color(0xFFFF8F36),
        backgroundColor: const Color(0x26FF8F36),
        url: 'https://www.baidu.com',
      ),
    ];
  }

  static List<RedirectArgs> threeItems() {
    return [
      RedirectArgs(
        title: '注册送券',
        subtitle: '领50元优惠券',
        icon: Assets.images.home.register.path,
        titleColor: const Color(0xFF0080F8),
        backgroundColor: const Color(0x260080F8),
        url: 'https://www.baidu.com',
      ),
      RedirectArgs(
        title: '邀好友下单',
        subtitle: '领取饰品礼包',
        icon: Assets.images.home.gift.path,
        titleColor: const Color(0xFFFF8F36),
        backgroundColor: const Color(0x26FF8F36),
        url: 'https://www.baidu.com',
      ),
      RedirectArgs(
        title: '卖家榜单',
        subtitle: '每月实时更新',
        icon: Assets.images.home.poundList.path,
        titleColor: const Color(0xFFFF8F36),
        backgroundColor: const Color(0x26FF8F36),
        url: 'https://www.baidu.com',
      ),
    ];
  }
}
