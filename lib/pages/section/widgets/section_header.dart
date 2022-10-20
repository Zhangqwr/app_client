import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/events/tabbar_select_change_event.dart';
import 'package:cs2go_app/extensions/asset_gen_image.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/search/components/search_widget.dart';
import 'package:cs2go_app/provider/system_message_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/route_name.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/utils/string_util.dart';
import 'package:cs2go_app/utils/widget_utils.dart';
import 'package:cs2go_app/widgets/build_universal_widget.dart';
import 'package:cs2go_app/widgets/custom_back_btn.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:cs2go_app/widgets/small_horn.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/// 专题自定义头部视图
class SectionHeader extends SliverPersistentHeaderDelegate {
  final double? collapsedHeight;
  final double? expandedHeight;
  final double? paddingTop;
  final Widget? child;
  final String? title;
  final PreferredSizeWidget? bottom;
  final ImageProvider<Object> backgroundImg;

  // 用于处理leading Icon的位置
  final double _iconLeftMargin = Dimens.screenPadding;
  final double _iconOtherMargin = 10;
  final TextEditingController _controller = TextEditingController.fromValue(
      TextEditingValue(
          // 设置内容
          text: "",
          // 保持光标在最后
          selection: TextSelection.fromPosition(const TextPosition(
              affinity: TextAffinity.downstream, offset: 0))));

  SectionHeader(
      {required this.backgroundImg,
      this.collapsedHeight,
      this.expandedHeight,
      this.paddingTop,
      this.child,
      this.title,
      this.bottom});

  @override
  // TODO: implement maxExtent
  double get maxExtent => expandedHeight!;

  @override
  // TODO: implement minExtent
  double get minExtent => collapsedHeight! + paddingTop!;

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

    contentHeight = maxExtent - minExtent + bottomHeight;
    return Container(
      decoration: const BoxDecoration(color: AppColors.mainBackground),
      height: maxExtent,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          // 背景
      Container(
      height: 250,
        decoration: BoxDecoration(
          image: DecorationImage(
            fit: BoxFit.fill,
            image: backgroundImg,
          ),
        ),
      ),
          // AppBar
          Positioned(
            child: Consumer<UserModel>(builder: (context, model, child) {
              return _buildAppBar(context, model, shrinkOffset);
            }),
          ),
          // 头部快捷入口（如此复杂是避免遮挡AppBar）
          if (child != null)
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
                          child: child!,
                          decoration: BoxDecoration(
                              color: AppColors.mainBackground,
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
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      // foregroundColor: Colors.black,
      title: Text(
          title??"",
          style:TextStyle(
            color:Colors.white,
          )),
      centerTitle: true,
      leadingWidth:
          navBarHeight(context) + (_iconLeftMargin - _iconOtherMargin),
      leading: const CustomBackButton(lightColor:true),
      bottom: bottom,
    );
  }
}
