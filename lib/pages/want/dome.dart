import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:flutter/material.dart';

class WantDetail extends StatefulWidget {
  const WantDetail({Key? key, required this.id}) : super(key: key);

  final int id;

  @override
  State<WantDetail> createState() => _WantDetailState();
}

class _WantDetailState extends State<WantDetail>
    with SingleTickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          _buildSliverAppBar(context),
          // 求购物品信息
          _buildSliverContent(context),
          // 求购列表
          _buildSliverWantList(context),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar(BuildContext context) {
    double toolBarHeight = navBarHeight(context);
    // double navHeight = toolBarHeight + MediaQuery.of(context).padding.top;
    double headerContentHeight = 220;

    return SliverAppBar(
      toolbarHeight: toolBarHeight,
      expandedHeight: toolBarHeight + headerContentHeight,
      elevation: 0,
      pinned: true,
      floating: true,
      stretch: true,
      leading: IconButton(
        color: Colours.ADColor('#FFFFFF'),
        icon: const Icon(Icons.arrow_back_ios),
        onPressed: () {
          Navigator.pop(context);
        },
      ),
      flexibleSpace: FlexibleSpaceBar(
        //伸展处布局
        collapseMode: CollapseMode.pin, //视差效果
        stretchModes: const [StretchMode.zoomBackground],
        background: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: ExactAssetImage(Assets.images.itemBg.path),
              fit: BoxFit.fill,
            ),
          ),
          child: Stack(
            children: <Widget>[
              Positioned(
                bottom: 0.0,
                child: Container(
                  height: 10,
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: const BorderRadius.only(
                      topLeft: const Radius.circular(7),
                      topRight: const Radius.circular(7),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSliverContent(BuildContext context) {
    return SliverToBoxAdapter(
      child: Container(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 12, right: 12, top: 5),
              child: Text(
                '折叠刀（★ StatTrak™） | 传说 (崭新出厂）',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  color: Colours.ADColor('#333333'),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 12, right: 12, top: 10),
              child: RichText(
                text: TextSpan(
                  style: TextStyle(
                      fontSize: 14, color: Colours.ADColor('#666666')),
                  children: [
                    TextSpan(
                      text: '¥ 28.22',
                      style: TextStyle(color: Colours.ADColor('#FFBB34')),
                    ),
                    const TextSpan(text: '（当前最高：¥28.22）'),
                  ],
                ),
              ),
            ),
            Padding(
              padding:
                  const EdgeInsets.only(left: 12, right: 12, top: 10, bottom: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '2021.2.23  12:23',
                    style: TextStyle(
                      color: Colours.ADColor('#666666'),
                    ),
                  ),
                  RichText(
                    text: TextSpan(
                      style: TextStyle(
                          fontSize: 14, color: Colours.ADColor('#666666')),
                      children: [
                        TextSpan(
                          text: '求购终止',
                          style: TextStyle(color: Colours.ADColor('#F4443E')),
                        ),
                        const TextSpan(text: '（2/22）'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // 分割线
            const Divider(height: 17, thickness: 7, color: Color(0xFFF6F8F8)),
          ],
        ),
      ),
    );
  }

  Widget _buildSliverWantList(BuildContext context) {
    return SliverFixedExtentList(
      itemExtent: 60,
      delegate: SliverChildBuilderDelegate(
        (_, int index) => Container(
          alignment: Alignment.center,
          width: 100,
          height: 50,
          child: const Text(
            '111',
            style: TextStyle(color: Colors.white, shadows: [
              Shadow(color: Colors.black, offset: Offset(.5, .5), blurRadius: 2)
            ]),
          ),
        ),
        childCount: 10,
      ),
    );
  }
}
