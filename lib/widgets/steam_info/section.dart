import 'package:cs2go_app/constants/gaps.dart';
import 'package:flutter/cupertino.dart';

/// 一个section视图，包含头、身体、尾
class Section extends StatelessWidget {
  const Section({
    Key? key,
    required this.header,
    this.body,
    this.footer,
    this.margin,
  }) : super(key: key);
  final Widget header;
  final Widget? body;
  final Widget? footer;
  final EdgeInsetsGeometry? margin;

  @override
  Widget build(BuildContext context) {
    final child = body == null && footer == null
        ? header
        : Column(
            children: [
              header,
              if (body != null) body!,
              if (footer != null) ...[Gaps.vGap4, footer!],
            ],
          );
    return Container(
      margin: margin,
      child: child,
    );
  }
}
