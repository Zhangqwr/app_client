import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routeName.dart';
import 'package:flutter/material.dart';

class UpdateSteam extends StatelessWidget {
  const UpdateSteam({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ElevatedButton(
        onPressed: () {
          NavigatorUtils.pushNamed(context, RouteName.steamSettings);
        },
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: Dimens.gap_dp15,
            vertical: Dimens.gap_dp8,
          ),
          child: const Text('完善Steam信息'),
        ),
      ),
    );
  }
}
