import 'dart:async';

import 'package:cs2go_app/pages/stocks/stocks_manager.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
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

Future<BuiltList<httpSwiper.Swiper>?> getSwiperList() async {
  final api = getOpenapi().getConfigApi();
  try {
    final Response<httpSwiper.PackListAbcSwiper> res = await api.swiperConfig();
    if (res.statusCode == 200 && res.data!.code == 0) {
      final data = res.data!.data;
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
  Future<BuiltList<httpSwiper.Swiper>?>? _calculation;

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
      child: FutureBuilder(
        future: _calculation,
        builder: (BuildContext context, AsyncSnapshot<dynamic> snapshot) {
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
          pagination: new renameSwiper.SwiperPagination(),
          viewportFraction: 0.8,
          scale: 0.9,
          onTap: (clickindex) {
            var url = data![clickindex].jumpTo;
            if (clickindex == 0) {
              final route = StocksManagerPageRoute(
                  defaultTab: StocksManagerPageTab.stocks);
              NavigatorUtils.push(context, route);
            } else if (clickindex == 1) {
              String title = Uri.encodeComponent("测试");
              String url = Uri.encodeComponent('https://fanyi.baidu.com/');
              NavigatorUtils.push(
                  context, WebViewPageRoute(title: title, url: url));
            } else if (clickindex == 2) {
              launch(url);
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
