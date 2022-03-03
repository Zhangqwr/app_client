import 'dart:async';

import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/pages/stocks/stocks_manager.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routeName.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:flutter_swiper/flutter_swiper.dart';
import 'package:openapi/openapi.dart' as httpSwiper;
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_swiper/flutter_swiper.dart' as renameSwiper;
import 'package:rxdart/subjects.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:built_collection/src/list.dart';

typedef SuggestionMarketListCallback = Function();

class SwiperPage extends StatefulWidget {
  SwiperPage({
    Key? key,
    required this.refreshNotice,
    required this.callback,
  }) : super(key: key);

  final BehaviorSubject<bool>? refreshNotice;

  final SuggestionMarketListCallback callback;

  @override
  State<SwiperPage> createState() => _SwiperPageState();
}

Future<List<httpSwiper.Swiper>?> getSwiperList() async {
  final api = getOpenapi().getConfigApi();
  try {
    final Response<httpSwiper.PackListAbcSwiper> res = await api.swiperConfig();
    if (res.statusCode == 200 && res.data!.code == 0) {
      final data = res.data!.data!.toList();
      return data;
    }
  } catch (e) {
    print(e);
  }
  return null;
}

class _SwiperPageState extends State<SwiperPage> {
  StreamSubscription<bool>? listener;

  // 用于页面数据异步初始化
  Future<List<httpSwiper.Swiper>?>? _calculation;

  BuiltList<httpSwiper.Swiper>? imgs;

  void initState() {
    super.initState();
    // 断开
    listener?.cancel();
    // 接收
    listener = widget.refreshNotice?.listen((event) {
      _calculation = getSwiperList();
    });
  }

  @override
  void dispose() {
    listener?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 163,
      child: FutureBuilder<List<httpSwiper.Swiper>?>(
        future: _calculation,
        builder: (BuildContext context,
            AsyncSnapshot<List<httpSwiper.Swiper>?> snapshot) {
          if (snapshot.data != null) {
            return buildBody(context, snapshot.data);
          }
          if (snapshot.connectionState == ConnectionState.none ||
              snapshot.connectionState == ConnectionState.waiting) {
            return Center();
          } else {
            if (snapshot.hasError) {
              return Center(
                child: Text('页面初始化错误'),
              );
            } else {
              return buildBody(context, snapshot.data);
            }
          }
        },
      ),
    );
  }

  Widget buildBody(BuildContext context, data) {
    if (data != null) {
      return Container(
        height: 163,
        margin: EdgeInsetsDirectional.only(top: 15),
        child: new renameSwiper.Swiper(
          itemBuilder: (BuildContext context, int index) {
            return ClipRRect(
              borderRadius: BorderRadius.circular(8.0), //弧度
              child: NetImage(
                fit: BoxFit.cover,
                url: data![index].imageUrl.toString(),
              ),
            );
          },
          itemCount: data!.length,
          autoplay: true,
          pagination: SwiperPagination(
            margin: new EdgeInsets.all(5.0),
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
          onTap: (clickindex) {
            // windowOpen 跳转外部链接
            // 单纯的http或者https  跳转app内部webView
            // /开够的跳转app内部页面
            var urlLink = data![clickindex].jumpTo;
            // 判断是否有windowOpen参数
            Uri u = Uri.parse(urlLink);
            var windowOpen = u.queryParameters['window'];
            // 判断链接里面是否有http https ://
            RegExp exp = new RegExp(r'(http|ftp|https)://?');
            var matches = exp.hasMatch(urlLink);
            // 判断 / 在字符串的第几位
            var str = urlLink.indexOf('/');
            print(urlLink);
            print(windowOpen);
            print(matches);
            print(str);
            if (windowOpen != null && matches && str != 0) {
              // 跳转外部链接
              launch(urlLink);
            } else if (windowOpen == null && matches && str != 0) {
              // 跳转内部 webView 链接
              String title = Uri.encodeComponent("测试");
              String url = Uri.encodeComponent(urlLink);
              NavigatorUtils.push(
                context,
                WebViewPageRoute(title: title, url: url),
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
    } else {
      return Center(
        child: Text('暂无数据'),
      );
    }
  }
}
