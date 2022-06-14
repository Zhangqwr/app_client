import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:flutter/material.dart';

enum SteamTradeStateType { normal, error, placeholder }

class SteamTradeState extends StatelessWidget {
  const SteamTradeState({Key? key, required this.type}) : super(key: key);

  final SteamTradeStateType type;

  @override
  Widget build(BuildContext context) {
    String stateText = (type == SteamTradeStateType.normal)
        ? (S.current.normalTransaction)
        : (type == SteamTradeStateType.error ? S.current.noneTransaction:"");
    return Container(
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(2)),
        color:type == SteamTradeStateType.error ? Colors.redAccent : Colors.green,
      ),
      padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 4),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconFont(IconNames.icon_normal, size: 11, color: '#fff'),
          Container(
              padding: EdgeInsets.all(1.0),
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: 200.0,minWidth: 55),
                child: Text(stateText,
                  style: const TextStyle(
                    fontSize: 10,
                    color: Colors.white,
                  ),
                  softWrap: true,
                ),
              ),),
        ],
      ),
    );
  }
}
