import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/widgets/my_wrap.dart';
import 'package:flutter/material.dart';

import 'help_center.dart';

class HelpDetail extends StatelessWidget {
  const HelpDetail({
    Key? key,
    required this.idx,
  }) : super(key: key);

  final int idx;

  @override
  Widget build(BuildContext context) {
    return MyWrap.myScaffold(
        S.current.mineMenuItemTitleHelpCenter,
        context,
        SafeArea(
          child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(children: [
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(top: 50),
                  child: Text(HelpCenter.helpData[idx][1],
                      textAlign: TextAlign.justify,
                      style:
                          const TextStyle(color: Colors.white, fontSize: 20)),
                ),
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(top: 20),
                  child: SelectableText(HelpCenter.helpData[idx][2],
                      textAlign: TextAlign.justify,
                      style: const TextStyle(color: AppColors.color000)),
                )
              ])),
        ));
  }
}
