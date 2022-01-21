import 'package:cs2go_app/pages/stocks/mixins/appbar_builder.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ModifyPricePage extends StatelessWidget with AppbarBuilder {
  const ModifyPricePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppbar(context, '饰品改价'),
      body: ListView(
        children: [
          Text('todo'),
        ],
      ),
    );
  }
}
