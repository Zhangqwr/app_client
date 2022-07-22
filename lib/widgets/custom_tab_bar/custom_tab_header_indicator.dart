// Copyright 2014 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:cs2go_app/constants/colors.dart';
import 'package:flutter/material.dart';

/*
自定义TabBar指示器
使用示例
indicatorWeight ：移除默认指示器高度影响
indicatorSize ：指示器宽度设置为跟文字相同
indicator ：自定义指示器
TabBar(
   indicator: CustomHeaderUnderlineTabIndicator(
   insets: const EdgeInsets.only(bottom: 18)),
   indicatorSize: TabBarIndicatorSize.label,
   indicatorWeight: 0,
)
 */
class CustomHeaderUnderlineTabIndicator extends Decoration {
  const CustomHeaderUnderlineTabIndicator({
    this.borderSide =
        const BorderSide(width: 3.0, color: AppColors.primaryYellow),
    this.insets = EdgeInsets.zero,
    this.labelPadding,
    this.indicatorWidth,
  });

  /// 指示器宽度
  /// 默认不需要传递，跟文字一样宽
  final double? indicatorWidth;

  /// 如果TabBar设置了左右不等宽的labelPadding，会影响指示条位置，所以要根据配置消除影响
  /// 默认不需要传递
  final EdgeInsets? labelPadding;

  /// The color and weight of the horizontal line drawn below the selected tab.
  final BorderSide borderSide;

  /// Locates the selected tab's underline relative to the tab's boundary.
  ///
  /// The [TabBar.indicatorSize] property can be used to define the tab
  /// indicator's bounds in terms of its (centered) tab widget with
  /// [TabBarIndicatorSize.label], or the entire tab with
  /// [TabBarIndicatorSize.tab].
  final EdgeInsetsGeometry insets;

  @override
  Decoration? lerpFrom(Decoration? a, double t) {
    if (a is CustomHeaderUnderlineTabIndicator) {
      return CustomHeaderUnderlineTabIndicator(
        borderSide: BorderSide.lerp(a.borderSide, borderSide, t),
        insets: EdgeInsetsGeometry.lerp(a.insets, insets, t)!,
      );
    }
    return super.lerpFrom(a, t);
  }

  @override
  Decoration? lerpTo(Decoration? b, double t) {
    if (b is CustomHeaderUnderlineTabIndicator) {
      return CustomHeaderUnderlineTabIndicator(
        borderSide: BorderSide.lerp(borderSide, b.borderSide, t),
        insets: EdgeInsetsGeometry.lerp(insets, b.insets, t)!,
      );
    }
    return super.lerpTo(b, t);
  }

  @override
  BoxPainter createBoxPainter([VoidCallback? onChanged]) {
    return _UnderlinePainter(this, onChanged);
  }

  /// 自定义：自定义指示器宽度
  Rect _indicatorRectFor(Rect rect, TextDirection textDirection) {
    final Rect indicator = insets.resolve(textDirection).deflateRect(rect);

    // 根据labelPadding计算偏移量
    double offset = 0;
    if (labelPadding != null) {
      final labPaddingLeft = labelPadding!.left;
      final labPaddingRight = labelPadding!.right;
      offset = (labPaddingLeft - labPaddingRight).abs() * 0.5;
      if (labPaddingLeft < labPaddingRight) {
        offset = 0 - offset;
      }
    }

    // 希望的宽度
    double horizontalWidth = 0; // 两侧间距
    double wantWidth = (indicator.right - indicator.left) - horizontalWidth * 2;

    if (indicatorWidth != null) {
      wantWidth = indicatorWidth!;
    }

    // 防止过短
    if (wantWidth < 10) {
      wantWidth = 10;
    }

    double left = (indicator.right - indicator.left - wantWidth) * 0.5 +
        indicator.left +
        offset;

    return Rect.fromLTWH(
        left, indicator.bottom - borderSide.width, wantWidth, borderSide.width);
  }

/*
// 被替换的原始方法
  Rect _indicatorRectFor(Rect rect, TextDirection textDirection) {
    assert(rect != null);
    assert(textDirection != null);
    final Rect indicator = insets.resolve(textDirection).deflateRect(rect);
    return Rect.fromLTWH(
      indicator.left,
      indicator.bottom - borderSide.width,
      indicator.width,
      borderSide.width,
    );
  }
  */

  @override
  Path getClipPath(Rect rect, TextDirection textDirection) {
    return Path()..addRect(_indicatorRectFor(rect, textDirection));
  }
}

class _UnderlinePainter extends BoxPainter {
  _UnderlinePainter(this.decoration, VoidCallback? onChanged)
      : super(onChanged);

  final CustomHeaderUnderlineTabIndicator decoration;

  @override
  void paint(Canvas canvas, Offset offset, ImageConfiguration configuration) {
    assert(configuration.size != null);
    final Rect rect = offset & configuration.size!;
    final TextDirection textDirection = configuration.textDirection!;
    final Rect indicator = decoration
        ._indicatorRectFor(rect, textDirection)
        .deflate(decoration.borderSide.width / 2.0);

    /// 自定义：指示器定义成圆角
    final Paint paint = decoration.borderSide.toPaint()
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(indicator.bottomLeft, indicator.bottomRight, paint);
  }
}
