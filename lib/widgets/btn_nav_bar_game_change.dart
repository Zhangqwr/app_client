import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/provider/game_select.dart';
import 'package:cs2go_app/provider/global.p.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/widgets/overlay/overlay.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/// 在售列表，头部固定筛选按钮
class BtnNavBarGameChange extends StatefulWidget {
  const BtnNavBarGameChange({Key? key, required this.superContext})
      : super(key: key);
  // 用于计算显示偏移量
  final BuildContext superContext;
  @override
  _BtnNavBarGameChangeState createState() => _BtnNavBarGameChangeState();
}

class _BtnNavBarGameChangeState extends State<BtnNavBarGameChange> {
  AppOverlay? _overlay;

  @override
  Widget build(BuildContext context) {
    return Consumer<GlobalStore>(
      builder: (
        context,
        value,
        child,
      ) {
        return SizedBox(
          width: 40,
          child: IconButton(
            padding: const EdgeInsets.only(right: Dimens.screenPadding),
            onPressed: () {
              _onQuickFilterClick();
            },
            icon: Image(
              width: 23,
              height: 23,
              image: AssetImage(defaultGameSelectStore.currentGame.icon),
            ),
          ),
        );
      },
    );
  }

  /// 默认排序，价格排序
  _onQuickFilterClick() {
    double toolBarHeight = navBarHeight(widget.superContext);
    double navHeight = toolBarHeight + duPaddingTop(widget.superContext);
    final offset = navHeight;
    _overlay = AppOverlay(
      insets: EdgeInsets.only(top: offset),
      onBackgroundTap: () {
        _checkIfNeedsDismissOverlay();
      },
      builder: (BuildContext context) {
        return GameChangeListWidget(
          onChanged: (v) {
            defaultGameSelectStore.updateCurrentGame(id: v);
            _checkIfNeedsDismissOverlay();
            setState(() {});
          },
        );
      },
    );
    _overlay?.present(context);
  }

  _checkIfNeedsDismissOverlay() {
    _overlay?.dismiss();
    _overlay = null;
  }

  @override
  dispose() {
    _checkIfNeedsDismissOverlay();
    super.dispose();
  }
}

class GameChangeListItem extends StatelessWidget {
  final String icon;
  final String label;
  final bool highlight;

  const GameChangeListItem({
    Key? key,
    required this.icon,
    required this.label,
    this.highlight = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: Dimens.screenPadding),
          child: Row(
            children: [
              Image(
                width: 16,
                height: 16,
                image: AssetImage(icon),
              ),
              Gaps.hGap10,
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 24.customFit,
                    fontWeight: fontWeightSemiBold,
                    color: highlight
                        ? AppColors.primaryYellow
                        : AppColors.color333,
                  ),
                ),
              )
            ],
          )),
    );
  }
}

/// 点击在售页固定筛选按钮，弹出的筛选列表
class GameChangeListWidget extends StatelessWidget {
  const GameChangeListWidget({
    Key? key,
    required this.onChanged,
  }) : super(key: key);
  final ValueChanged<num> onChanged;

  @override
  Widget build(BuildContext context) {
    List<Widget> children = List.from(
      defaultGameSelectStore.supportGames.map(
        (e) => GestureDetector(
          behavior: HitTestBehavior.opaque,
          child: GameChangeListItem(
            icon: e.icon,
            label: e.name,
            highlight: defaultGameSelectStore.currentGame.id == e.id,
          ),
          onTap: () {
            onChanged(e.id);
          },
        ),
      ),
    );
    children.add(Gaps.vGap8);
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(
            4,
          ),
          bottomRight: Radius.circular(
            4,
          ),
        ),
      ),
      child: Column(
        children: children,
      ),
    );
  }
}
