import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:flutter/material.dart';

enum SteamTradeStateType { normal, error, placeholder }

class SteamTradeState extends StatelessWidget {
  const SteamTradeState({Key? key, required this.type}) : super(key: key);

  final SteamTradeStateType type;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(5)),
        color:
            type == SteamTradeStateType.error ? Colors.redAccent : Colors.green,
      ),
      padding: const EdgeInsets.symmetric(vertical: 1, horizontal: 4),
      child: Row(
        children: [
          IconFont(IconNames.icon_normal, size: 12, color: '#fff'),
          const SizedBox(
            width: Dimens.gap_dp4,
          ),
          Text(
            type == SteamTradeStateType.normal
                ? "正常交易"
                : (type == SteamTradeStateType.error ? "不可交易" : "请稍后"),
            style: const TextStyle(
              fontSize: 12,
              color: Colors.white,
            ),
          )
        ],
      ),
    );
  }
}
