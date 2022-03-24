import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:flutter/material.dart';

class SellerPage extends StatefulWidget {
  const SellerPage({Key? key}) : super(key: key);

  @override
  _SellerPageState createState() => _SellerPageState();
}

class _SellerPageState extends State<SellerPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      appBar: AppBar(
        title: Text(S.of(context).ornamentsTransaction),
        centerTitle: true,
        backgroundColor: AppColors.appBackground,
      ),
      body: SafeArea(
        child: Container(),
      ),
    );
  }
}
