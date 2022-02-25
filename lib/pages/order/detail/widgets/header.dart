import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/pages/order/detail/widgets/buyer_join_steam_time.dart';
import 'package:cs2go_app/utils/int_format.dart';
import 'package:cs2go_app/widgets/counter.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

class Header extends StatelessWidget {
  const Header({Key? key, required this.data}) : super(key: key);
  final OrderSnap data;

  @override
  Widget build(BuildContext context) {
    int x = 0;
    if (x > 0) {
      return _buildMainContent();
    }
    return _buildMainContentWithJoinTime();
  }

  Widget _buildMainContent() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFF28D2FC),
            Color(0xFF3F7FF5),
          ],
        ),
      ),
      height: 100,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 30,
        ),
        child: Row(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildCounter(),
                _buildReason('不想卖了，咋地吧'),
              ],
            ),
            Spacer(),
            Image(
              image: AssetImage(Assets.images.accessoryBg.path),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildMainContentWithJoinTime() {
    return Stack(
      children: [
        Column(
          children: [
            _buildMainContent(),
            _buildPlaceholderForJoinTime(),
          ],
        ),
        Positioned(
          left: Dimens.gap_dp15,
          right: Dimens.gap_dp15,
          bottom: Dimens.gap_dp15,
          child: BuyerJoinSteamTime(time: DateTime.now()),
        )
      ],
    );
  }

  /// 倒计时
  Widget _buildCounter() {
    return Counter(
      times: 30,
      builder: (BuildContext context, int count) {
        return Text(
          count.counterFormatted,
          style: TextStyle(
            fontSize: 16,
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        );
      },
    );
  }

  Widget _buildReason(String reason) {
    return Text(
      reason,
      style: TextStyle(
        color: Color(0x99142A44),
        fontSize: 12,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  Widget _buildPlaceholderForJoinTime() {
    return Container(
      color: Colors.white,
      height: BuyerJoinSteamTime.height + Dimens.gap_dp15 - 6, // padding
    );
  }
}
