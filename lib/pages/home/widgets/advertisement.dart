import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/pages/home/model/redirect_item.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class AdvertisementPage extends StatefulWidget {
  const AdvertisementPage({Key? key}) : super(key: key);

  @override
  State<AdvertisementPage> createState() => _AdvertisementPageState();
}

class _AdvertisementPageState extends State<AdvertisementPage> {
  List<RedirectArgs> bannerList = RedirectArgs.towItems();

  List<RedirectArgs> advertisement = RedirectArgs.threeItems();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image(
          image: AssetImage(Assets.images.order.orderDetailHeader.path),
        ),
        Image(
          image: AssetImage(Assets.images.order.orderDetailHeader.path),
        )
      ],
    );
  }

  // // 推荐位
  // Widget _buildBannerView() {
  //   return GridView.count(
  //     shrinkWrap: true,
  //     physics: const NeverScrollableScrollPhysics(),
  //     //水平子Widget之间间距
  //     crossAxisSpacing: 10.0,
  //     //垂直子Widget之间间距
  //     mainAxisSpacing: 10.0,
  //     //GridView内边距
  //     padding: const EdgeInsets.only(
  //       left: Dimens.screenPadding,
  //       right: Dimens.screenPadding,
  //       top: 15,
  //     ),
  //     //一行的Widget数量
  //     crossAxisCount: 2,
  //     //子Widget宽高比例
  //     childAspectRatio: 3 / 1,
  //     //子Widget列表
  //     children: getWidgetList(),
  //   );
  // }
  //
  // List<Widget> getWidgetList() {
  //   return bannerList.map((item) => getItemContainer(item)).toList();
  // }
  //
  // Widget getItemContainer(RedirectArgs item) {
  //   return Container(
  //     decoration: BoxDecoration(
  //       color: item.backgroundColor,
  //       borderRadius: const BorderRadius.all(Radius.circular(8.0)),
  //     ),
  //     child: InkWell(
  //       child: Row(
  //         mainAxisAlignment: MainAxisAlignment.center,
  //         children: [
  //           Padding(
  //             padding: const EdgeInsets.only(top: 4.0),
  //             child: Image.asset(
  //               item.icon,
  //               width: 45,
  //               height: 45,
  //             ),
  //           ),
  //           Padding(
  //             padding: const EdgeInsets.only(left: 6, right: 10),
  //             child: Text(
  //               item.title,
  //               textAlign: TextAlign.center,
  //               style: TextStyle(
  //                 color: item.titleColor,
  //                 fontSize: 19,
  //                 fontWeight: FontWeight.bold,
  //               ),
  //             ),
  //           ),
  //         ],
  //       ),
  //       onTap: () {
  //         launch(item.url);
  //       },
  //     ),
  //   );
  // }
  //
  // List<Widget> getAdvertisementList() {
  //   return advertisement.map((item) => getItemAdvertisement(item)).toList();
  // }
  //
  // Widget getItemAdvertisement(RedirectArgs item) {
  //   return Container(
  //     decoration: const BoxDecoration(
  //       color: AppColors.colorFFF,
  //       borderRadius: BorderRadius.all(Radius.circular(8.0)),
  //     ),
  //     child: InkWell(
  //       child: Padding(
  //         padding: const EdgeInsets.all(7),
  //         child: Column(
  //           crossAxisAlignment: CrossAxisAlignment.start,
  //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //           children: [
  //             Text(
  //               item.title,
  //               style: const TextStyle(
  //                 color: AppColors.color000,
  //                 fontSize: 16,
  //                 fontWeight: FontWeight.bold,
  //               ),
  //             ),
  //             Text(
  //               item.subtitle ?? '',
  //               style: const TextStyle(
  //                 color: AppColors.color000,
  //                 fontSize: 13,
  //               ),
  //             ),
  //             const Expanded(
  //               child: Text(''),
  //             ),
  //             Row(
  //               mainAxisAlignment: MainAxisAlignment.end,
  //               children: [
  //                 Image.asset(
  //                   item.icon,
  //                   width: 75,
  //                 ),
  //               ],
  //             ),
  //           ],
  //         ),
  //       ),
  //       onTap: () {
  //         launch(item.url);
  //       },
  //     ),
  //   );
  // }
}
