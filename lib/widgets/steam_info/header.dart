import 'package:cs2go_app/constants/gaps.dart';
import 'package:flutter/cupertino.dart';

/// 头视图，可以添加左中右3个子视图
class Header extends StatelessWidget {
  const Header({
    Key? key,
    required this.leading,
    required this.afterLeading,
    required this.trailing,
  }) : super(key: key);

  final Widget leading;
  final Widget afterLeading;
  final Widget trailing;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          leading,
          Gaps.hGap8,
          afterLeading,
          const Spacer(),
          trailing,
        ],
      ),
    );
  }
}
