import 'package:cs2go_app/widgets/net_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_swiper/flutter_swiper.dart';
import 'package:url_launcher/url_launcher.dart';

class SwiperPage extends StatefulWidget {
  SwiperPage({Key? key}) : super(key: key);

  @override
  State<SwiperPage> createState() => _SwiperPageState();
}

class _SwiperPageState extends State<SwiperPage> {
  List imgs = [
    "https://game-data-ocean.oss-cn-hangzhou.aliyuncs.com/csgo/images/banner1.png",
  ];
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 163,
      margin: EdgeInsetsDirectional.only(top: 15),
      child: Swiper(
        itemBuilder: (BuildContext context, int index) {
          return ClipRRect(
            borderRadius: BorderRadius.circular(8.0), //弧度
            child: NetImage(
              url: imgs[index].toString(),
            ),
          );
        },
        itemCount: imgs.length,
        autoplay: true,
        pagination: new SwiperPagination(),
        viewportFraction: 0.8,
        scale: 0.9,
        onTap: (index) {
          const url = 'https://www.baidu.com';
          launch(url);
        },
      ),
    );
  }
}
