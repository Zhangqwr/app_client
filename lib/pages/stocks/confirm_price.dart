import 'package:cs2go_app/pages/stocks/mixins/appbar_builder.dart';
import 'package:flutter/material.dart';

class ConfirmPricePage extends StatelessWidget with AppbarBuilder {
  const ConfirmPricePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppbar(context, '饰品定价'),
      body: ListView(
        children: [
          Text('todo'),
        ],
      ),
    );
  }
}
