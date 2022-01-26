import 'package:flutter/cupertino.dart';

class SafeAreaBar extends StatelessWidget {
  final Widget child;
  final Color? color;
  const SafeAreaBar({Key? key, required this.child, this.color})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final query = MediaQuery.of(context);
    return Container(
      child: Column(
        children: [
          SizedBox(
            height: query.padding.top,
          ),
          child,
          SizedBox(
            height: query.padding.bottom,
          ),
        ],
      ),
    );
  }
}
