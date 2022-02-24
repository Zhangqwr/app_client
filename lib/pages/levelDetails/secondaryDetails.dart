import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/accessory.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:cs2go_app/widgets/slivers.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:openapi/openapi.dart';

class SecondaryDetails extends StatefulWidget {
  Market detailModel;

  SecondaryDetails({Key? key, required this.detailModel}) : super(key: key);

  @override
  State<SecondaryDetails> createState() => _SecondaryDetailsState();
}

class _SecondaryDetailsState extends State<SecondaryDetails> {
  // 用于页面数据异步初始化
  late Future<void>? _calculation;
  late Market model;

  @override
  void initState() {
    _calculation = _initPageData();
    super.initState();
  }

  Future<void> _initPageData() async {
    model = widget.detailModel;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colours.appBar_textColor,
      appBar: AppBar(
        backgroundColor: Colours.appBar_textColor,
        elevation: 0,
        title: Text('饰品详情'),
        centerTitle: true,
      ),
      body: FutureBuilder(
        future: _calculation,
        builder: (BuildContext context, AsyncSnapshot snapshot) {
          if (snapshot.connectionState == ConnectionState.none ||
              snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: CircularProgressIndicator(
                color: AppColors.primaryYellow,
              ),
            );
          } else {
            if (snapshot.hasError) {
              return Center(
                child: Text('页面初始化错误'),
              );
            } else {
              return _buildContent();
            }
          }
        },
      ),
    );
  }

  // 内容
  Widget _buildContent() {
    return Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom),
        child: CustomScrollView(
          slivers: [
            singleSliverWidget(coverWidget()),
            singleSliverWidget(_buildBasicsWidget()),
            singleSliverWidget(_buildDividerWidget()),
          ],
        ));
  }

  // 顶部封面组件
  Widget coverWidget() {
    return new AspectRatio(
      aspectRatio: 100 / 65.6, // 横纵比(小图)
      // aspectRatio: 100 / 113.86, // 横纵比(大图)
      child: Container(
        child: Stack(
          children: [
            Container(
              padding: EdgeInsets.all(16),
              height: double.infinity,
              decoration: BoxDecoration(
                image: DecorationImage(
                  // image: Assets.images.my.backgroundPic,
                  image: Assets.images.goods.goodsCoverBgBig,
                  fit: BoxFit.cover,
                ),
              ),
              child: NetImage(
                url: SteamUtils.buildImage(
                    withToken: model.iconUrlLarge ?? model.iconUrl ?? ''),
              ),
            ),
            Positioned(
                top: 8,
                left: 8,
                child: GestureDetector(
                    onTap: () {
                      print('解析');
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colours.ADColor('#000000', alpha: 0.5),
                        borderRadius: BorderRadius.all(Radius.circular(2)),
                      ),
                      padding:
                          EdgeInsets.symmetric(vertical: 4, horizontal: 15),
                      child: Text(
                        '解析',
                        style: TextStyle(fontSize: 11, color: Colors.white),
                      ),
                    ))),
            Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    coverDecalsWidget(),
                    coverDecalsWidget(),
                  ],
                ))
          ],
        ),
      ),
    );
    return Container(
      color: Colors.red,
      height: 300,
      child: Stack(
        children: [
          Container(
            padding: EdgeInsets.all(16),
            height: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                // image: Assets.images.my.backgroundPic,
                image: Assets.images.goods.goodsCoverBgBig,
                fit: BoxFit.cover,
              ),
            ),
            child: NetImage(
              url: SteamUtils.buildImage(
                  withToken: model.iconUrlLarge ?? model.iconUrl ?? ''),
            ),
          ),
          Positioned(
              top: 8,
              left: 8,
              child: GestureDetector(
                  onTap: () {
                    print('解析');
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colours.ADColor('#000000', alpha: 0.5),
                      borderRadius: BorderRadius.all(Radius.circular(2)),
                    ),
                    padding: EdgeInsets.symmetric(vertical: 4, horizontal: 15),
                    child: Text(
                      '解析',
                      style: TextStyle(fontSize: 11, color: Colors.white),
                    ),
                  ))),
          Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  coverDecalsWidget(),
                  coverDecalsWidget(),
                ],
              ))
        ],
      ),
    );
  }

  // 封面组件内的贴纸Item
  Widget coverDecalsWidget() {
    return Container(
      padding: EdgeInsets.all(8),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(50), //圆角度数
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 2, horizontal: 4),
              color: Colours.ADColor('#FFFFFF', alpha: 0.3),
              child: Text(
                '100%',
                style: TextStyle(fontSize: 11),
              ),
            ),
          ),
          Gaps.vGap4,
          Container(
            width: 30,
            height: 30,
            child: NetImage(url: 'https://via.placeholder.com/90x90'),
          )
        ],
      ),
    );
  }

  // 构建基础信息视图
  Widget _buildBasicsWidget() {
    return Container(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 名称
          Text(
            model.name ?? '',
            style: TextStyle(
                fontWeight: fontWeightBold,
                fontSize: 15,
                color: Colours.ADColor('#333333')),
          ),
          Gaps.vGap4,
          // 隐秘等
          // 名称标签
          if (model.fraudWarnings != null)
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colours.ADColor('#F4F4F4', alpha: 1.0),
                borderRadius: BorderRadius.all(Radius.circular(2)),
              ),
              padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
              child: Text(
                '名称标签：“${model.fraudWarnings}”',
                style:
                    TextStyle(fontSize: 11, color: Colours.ADColor('#515151')),
              ),
            ),
          Gaps.vGap4,
          // 磨损度
          AccessoryAbrasion(
            value: model.exteriorValue != null
                ? model.exteriorValue!.toDouble()
                : 0,
            enableText: true,
          ),
          Gaps.vGap4,
          // 图案模板
          if (model.paintSeed != null && model.paintSeed != 0)
            RichText(
              text: TextSpan(
                style:
                    TextStyle(fontSize: 12, color: Colours.ADColor('#666666')),
                children: [
                  TextSpan(text: '图案模板：'),
                  TextSpan(
                    text: model.paintSeed.toString(),
                    style: TextStyle(color: Colours.ADColor('#333333')),
                  ),
                ],
              ),
            ),
          Gaps.vGap4,
          // 皮肤编号
          if (model.paintIndex != null && model.paintIndex != 0)
            RichText(
              text: TextSpan(
                style:
                    TextStyle(fontSize: 12, color: Colours.ADColor('#666666')),
                children: [
                  TextSpan(text: '皮肤编号：'),
                  TextSpan(
                    text: model.paintIndex.toString(),
                    style: TextStyle(color: Colours.ADColor('#333333')),
                  ),
                ],
              ),
            ),
          Gaps.vGap4,
        ],
      ),
    );
  }

  // 创建分割线
  Widget _buildDividerWidget() {
    return Container(
      color: AppColors.appBackground,
      height: 5,
    );
  }
}
