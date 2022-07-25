import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/extensions/asset_gen_image.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/pages/browser/message_handler/page_switcher.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:cs2go_app/widgets/swiper_custom_pagination.dart';
import 'package:flutter/material.dart';
import 'package:card_swiper/card_swiper.dart' as swiper_ui;
import 'package:openapi/openapi.dart' as openapi;

/// 首页轮播图
class SwiperPage extends StatelessWidget {
  final List<openapi.Swiper> data;

  const SwiperPage({Key? key, required this.data}) : super(key: key);

  bool get singleItem => data.length == 1;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 375.0 / 160.0,
      child: swiper_ui.Swiper(
        autoplay: singleItem ? false : true,
        loop: singleItem ? false : true,
        itemCount: data.length,
        pagination: singleItem
            ? null
            : const swiper_ui.SwiperPagination(
                margin: EdgeInsets.fromLTRB(0.0, 0.0, 0.0, 5.0),
                builder: CustomSwiperPaginationBuilder(
                    color: Colors.white30,
                    activeColor: Colors.white,
                    space: 5,
                    itemWidth: 4.0,
                    itemHeight: 4.0,
                    activeItemWidth: 16.0)),
        itemBuilder: (context, index) {
          return Container(
            margin: const EdgeInsets.only(
              left: Dimens.gap15,
              right: Dimens.gap15,
            ),
            decoration: ShapeDecoration(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6),
              ),
            ),
            child: NetImage(
              url: data[index].imageUrl,
              placeholder: Assets.images.home.swiperPascalCase.toImageProvider,
              corner: 6,
              fit: BoxFit.cover,
            ),
          );
        },
        onTap: (index) {
          EventTrackerHome.clickHomeBanner(index);
          final urlLink = data[index].jumpTo;
          if (urlLink == null || urlLink == "null") {
            return;
          }

          /// 页面类型的处理
          final handled = PageSwitcher(context).switchByStringMessage(urlLink);
          if (handled) {
            return;
          }
        },
      ),
    );
  }
}
