import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/utils/string_util.dart';
import 'package:cs2go_app/widgets/custom_back_btn.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

/// 专区自定义头部视图
class SectionHeader extends SliverPersistentHeaderDelegate {
  final double collapsedHeight;
  final double expandedHeight;
  final double imagePaddingBottom;
  final double paddingTop;
  final String? title;
  final PreferredSizeWidget? bottom;
  final ImageProvider<Object> backgroundImg;
  final bool? recommendSection;

  SectionHeader(
      {required this.collapsedHeight,
      required this.expandedHeight,
      required this.paddingTop,
      required this.imagePaddingBottom,
      required this.backgroundImg,
      this.recommendSection,
      this.title,
      this.bottom});

  @override
  // TODO: implement maxExtent
  double get maxExtent => expandedHeight;

  @override
  // TODO: implement minExtent
  double get minExtent => collapsedHeight + paddingTop;

  double get bottomHeight => bottom?.preferredSize.height ?? 0.0;

  @override
  bool shouldRebuild(SliverPersistentHeaderDelegate oldDelegate) {
    // TODO: implement shouldRebuild
    return true;
  }

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    // 计算主题内容显示高度
    var contentHeight = 0.0;

    contentHeight = maxExtent - minExtent + (bottomHeight);
    contentHeight -= (shrinkOffset);

    return Container(
      decoration: const BoxDecoration(color: AppColors.colorFFF),
      height: maxExtent,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          // 背景图
          Positioned(
            left: 0,
            right: 0,
            bottom: imagePaddingBottom,
            height: expandedHeight - imagePaddingBottom,
            child: Image(
              fit: BoxFit.cover,
              image: backgroundImg,
            ),
          ),
          // 套装推荐
          if (recommendSection == true)
            Positioned(
                left: Dimens.screenPadding,
                right: Dimens.screenPadding,
                bottom: imagePaddingBottom + 50,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      strToI10n('recommendSection'),
                      textAlign: TextAlign.left,
                      style: TextStyle(
                        fontSize: 40.customFit,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    Text(
                      strToI10n('recommendSectionTitle'),
                      textAlign: TextAlign.left,
                      style: TextStyle(
                        fontSize: 24.customFit,
                        color: Colors.white,
                      ),
                    )
                  ],
                )),
          // AppBar
          Positioned(
            child: Consumer<UserModel>(builder: (context, model, child) {
              return _buildAppBar(context, model, shrinkOffset);
            }),
          ),
          // 头部快捷入口（如此复杂是避免遮挡AppBar）
          Positioned(
            child: Stack(
              fit: StackFit.expand,
              children: <Widget>[
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: bottomHeight,
                  child: Column(
                    children: [
                      Container(
                        child: Container(
                          // color: Colors.red,
                          height: 16,
                        ),
                        decoration: BoxDecoration(
                            color: AppColors.colorFFF,
                            borderRadius: BorderRadius.vertical(
                                top: Radius.circular(16.customFit))),
                      )
                    ],
                  ),
                )
              ],
            ),
            bottom: 0,
            left: 0,
            right: 0,
            height: contentHeight,
          ),
        ],
      ),
    );
  }

  // 创建AppBar
  AppBar _buildAppBar(
      BuildContext context, UserModel model, double shrinkOffset) {
    // 最大偏移量（达到这个值，头像、名称隐藏）
    double maxOffset = expandedHeight - collapsedHeight;
    double opacity = (maxOffset - shrinkOffset) / maxOffset;
    if (opacity < 0) opacity = 0;
    if (opacity > 1) opacity = 1;
    opacity = 1 - opacity;

    bool blackStyle = opacity == 1;

    bool showTitle = true;
    if (this.recommendSection == true) {
      showTitle = blackStyle;
    }

    return AppBar(
      systemOverlayStyle:
          blackStyle ? SystemUiOverlayStyle.dark : SystemUiOverlayStyle.light,
      leading: CustomBackButton(
        lightColor: !blackStyle,
      ),
      backgroundColor: Colors.white.withOpacity(opacity),
      elevation: 0,
      title: showTitle
          ? Text(
              title ?? "",
              style: TextStyle(
                  color: blackStyle ? AppColors.color000 : AppColors.colorFFF),
            )
          : null,
      centerTitle: true,
      bottom: bottom,
    );
  }
}
