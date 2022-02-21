import 'package:cs2go_app/constants/colors.dart';
import 'package:flutter/material.dart';

class SecondaryDetails extends StatefulWidget {
  SecondaryDetails({Key? key}) : super(key: key);

  @override
  State<SecondaryDetails> createState() => _SecondaryDetailsState();
}

class _SecondaryDetailsState extends State<SecondaryDetails> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colours.appBar_textColor,
      appBar: AppBar(
        backgroundColor: Colours.appBar_textColor,
        elevation: 0,
        title: Text('饰品详情'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Image.asset('asset/images/accessory-bg.png', width: 16, height: 16)
        ],
      ),
    );
  }
}
