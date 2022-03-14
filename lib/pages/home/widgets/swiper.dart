import 'dart:async';

// ignore: implementation_imports
import 'package:built_collection/built_collection.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_swiper/flutter_swiper.dart';
import 'package:flutter_swiper/flutter_swiper.dart' as swiper_ui;
import 'package:openapi/openapi.dart' as swiper_model;
import 'package:rxdart/subjects.dart';
import 'package:url_launcher/url_launcher.dart';

typedef SuggestionMarketListCallback = Function();

class SwiperPage extends StatefulWidget {
  const SwiperPage({
    Key? key,
    required this.refreshNotice,
    required this.callback,
  }) : super(key: key);

  final BehaviorSubject<bool>? refreshNotice;

  final SuggestionMarketListCallback callback;

  @override
  State<SwiperPage> createState() => _SwiperPageState();
}

Future<List<swiper_model.Swiper>?> getSwiperList() async {
  final api = getOpenapi().getConfigApi();
  try {
    final Response<swiper_model.PackListAbcSwiper> res =
        await api.swiperConfig();
    if (res.statusCode == 200 && res.data!.code == 0) {
      final data = res.data!.data!.toList();
      return data;
    }
  } catch (e) {
    Flog(e);
  }
  return null;
}

class _SwiperPageState extends State<SwiperPage> {
  StreamSubscription<bool>? listener;

  // 用于页面数据异步初始化
  Future<List<swiper_model.Swiper>?>? _calculation;

  BuiltList<swiper_model.Swiper>? imgs;

  @override
  void initState() {
    super.initState();
    // 断开
    listener?.cancel();
    // 接收
    listener = widget.refreshNotice?.listen((event) {
      setState(() {
        _calculation = getSwiperList();
      });
    });
  }

  @override
  void dispose() {
    listener?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 163,
      child: FutureBuilder<List<swiper_model.Swiper>?>(
        future: _calculation,
        builder: (BuildContext context,
            AsyncSnapshot<List<swiper_model.Swiper>?> snapshot) {
          if (snapshot.data != null) {
            return buildBody(context, snapshot.data!);
          }
          if (snapshot.connectionState == ConnectionState.none ||
              snapshot.connectionState == ConnectionState.waiting) {
            return const Center();
          } else {
            if (snapshot.hasError) {
              return const Center(
                child: Text('页面初始化错误'),
              );
            } else {
              return const Center(
                child: Text('暂无数据'),
              );
            }
          }
        },
      ),
    );
  }

  Widget buildBody(BuildContext context, List<swiper_model.Swiper> data) {
    return Container(
      height: 163,
      margin: const EdgeInsetsDirectional.only(top: 15),
      child: swiper_ui.Swiper(
        itemBuilder: (BuildContext context, int index) {
          return ClipRRect(
            borderRadius: BorderRadius.circular(8.0), //弧度
            child: NetImage(
              fit: BoxFit.cover,
              url: data[index].imageUrl.toString(),
            ),
          );
        },
        itemCount: data.length,
        autoplay: true,
        pagination: const SwiperPagination(
          margin: EdgeInsets.all(5.0),
          builder: DotSwiperPaginationBuilder(
            color: Color(0x66000000),
            activeColor: AppColors.primaryYellow,
            space: 8,
            size: 4,
            activeSize: 6,
          ),
        ),
        viewportFraction: 0.8,
        scale: 0.9,
        onTap: (index) {
          // windowOpen 跳转外部链接
          // 单纯的http或者https  跳转app内部webView
          // /开够的跳转app内部页面
          final urlLink = data[index].jumpTo;
          if (urlLink == null) {
            return;
          }

          // 判断是否有windowOpen参数
          Uri u = Uri.parse(urlLink);
          var windowOpen = u.queryParameters['window'];
          // 判断链接里面是否有http https ://
          RegExp exp = RegExp(r'(http|ftp|https)://?');
          var matches = exp.hasMatch(urlLink);
          // 判断 / 在字符串的第几位
          var str = urlLink.indexOf('/');
          if (windowOpen != null && matches && str != 0) {
            // 跳转外部链接
            launch(urlLink);
          } else if (windowOpen == null && matches && str != 0) {
            // 跳转内部 webView 链接
            String title = Uri.encodeComponent("测试");
            String url = Uri.encodeComponent(urlLink);
            NavigatorUtils.push(
              context,
              WebViewPageRoute(
                  title: title,
                  url: url,
                  token: null,
                  initialCookies: SteamUtils.getSteamCookies()),
            );
          } else if (windowOpen == null && !matches && str == 0) {
            // 跳转内部app页面
            NavigatorUtils.pushNamed(context, urlLink);
          } else {
            // 常用第三方APP 的url scheme  参考地址：https://juejin.cn/post/6899680984254382093
            // 微信
            launch('weixin://');
            // 支付宝
            launch('alipays://');
            // QQ斗地主
            launch('tencent382://');
          }
        },
      ),
    );
  }
}
