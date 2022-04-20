import 'package:flutter/widgets.dart';

/// 展现说明文字
class Note extends StatelessWidget {
  /// 标题
  final String title;

  /// 具体说明
  final List<String> items;

  /// 标题样式
  final TextStyle? titleStyle;

  /// 具体说明样式
  final TextStyle? itemStyle;

  const Note(
      {Key? key,
      required this.title,
      required this.items,
      this.titleStyle,
      this.itemStyle})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: titleStyle,
        ),
        const SizedBox(
          height: 10,
        ),
        ...items
            .map((e) => Text(
                  e,
                  style: itemStyle,
                ))
            .toList()
      ],
    );
  }
}
