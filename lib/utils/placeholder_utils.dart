import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/widgets/yellowButton.dart';
import 'package:flutter/material.dart';

/*
展示Loading视图
hidden 隐藏真实的Loading视图（特殊需求，有时列表内不需要展示对应的Loading状态）
*/
Widget showPlaceholderLoading({bool? hidden}) {
  List<Widget> widgets = [];
  if (hidden != true) {
    widgets.add(CircularProgressIndicator(
      color: AppColors.primaryYellow,
    ));
  }
  return buildCustomWidgetContainer(widgets);
}

/*
展示无数据视图（适用于列表，普通页面）
showImg 自定义图片，不传使用默认的
showText 自定义文字，不传使用默认的
*/
Widget showPlaceholderEmpty({AssetGenImage? showImg, String? showText}) {
  return buildCustomWidgetContainer([
    Image(
      image: showImg != null
          ? showImg
          : Assets.images.placeholder.placeholderEmptyDefault,
    ),
    SizedBox(
      height: 10,
    ),
    Text('${showText != null ? showText : '暂无内容'}', style: TextStyle(color: Colours.ADColor('#2C2C34'), fontSize: 14),)
  ]);
}

/*
展示加载错误视图（适用于列表，普通页面）
showImg 自定义图片，不传使用默认的
showText 自定义文字，不传使用默认的
onTap 加载回调
*/
Widget showPlaceholderError(
    {AssetGenImage? showImg, String? showText, GestureTapCallback? onTap}) {
  return buildCustomWidgetContainer([
    Image(
      image: showImg != null
          ? showImg
          : Assets.images.placeholder.placeholderNoNetwork,
    ),
    SizedBox(
      height: 10,
    ),
    Text(
      '${showText != null ? showText : '没网了，刷新试试'}',
      style: TextStyle(color: Colours.ADColor('#8E8E99'), fontSize: 12),
    ),
    SizedBox(
      height: 10,
    ),
    MaterialButton(
      color: Color(0xFFFFBB34),
      disabledColor: Colours.ADColor('#EDEDED'),
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(6))),
      disabledElevation: 0,
      elevation: 0,
      highlightElevation: 0,
      padding: EdgeInsets.symmetric(vertical: 12, horizontal: 40),
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      textColor: Colours.ADColor('#181723'),
      onPressed: () {
        if (onTap != null) {
          onTap();
        }
      },
      child: Text(
        '重新加载',
        style: TextStyle(
          fontSize: 15,
        ),
      ),
    ),
  ], onTap: onTap);
}

/*
展示无效视图（适用于列表，普通页面，eg:id为0的饰品）
showImg 自定义图片，不传使用默认的
showText 自定义文字，不传使用默认的
*/
Widget showPlaceholderInvalidData({AssetGenImage? showImg, String? showText}) {
  return buildCustomWidgetContainer([
    Image(
      image: showImg != null
          ? showImg
          : Assets.images.placeholder.placeholderEmptyDefault,
    ),
    SizedBox(
      height: 10,
    ),
    Text('${showText != null ? showText : '无效内容'}', style: TextStyle(color: Colours.ADColor('#2C2C34'), fontSize: 14),)
  ]);
}

/// 创建自定义视图的容器
Widget buildCustomWidgetContainer(List<Widget> children,
    {GestureTapCallback? onTap}) {
  return GestureDetector(
    behavior: HitTestBehavior.opaque,
    onTap: onTap,
    child: Container(
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Expanded(
            child: SizedBox(),
            flex: 1,
          ),
          ...children,
          Expanded(
            child: SizedBox(),
            flex: 2,
          ),
        ],
      ),
    ),
  );
}
