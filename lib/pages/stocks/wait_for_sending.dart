import 'package:cs2go_app/pages/stocks/mixins/appbar_builder.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class WaitForSendingPage extends StatelessWidget with AppbarBuilder {
  final bool enableNavigationBar;

  const WaitForSendingPage({Key? key, this.enableNavigationBar = false})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: enableNavigationBar ? buildAppbar(context, '等待发货') : null,
      body: ListView(
        children: [
          Text('等待发货'),
        ],
      ),
    );
  }
}
