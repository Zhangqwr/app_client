import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/pages/level_details/model/selling_fixed_filter_model.dart';
import 'package:cs2go_app/pages/level_details/widgets/sell_fixed_filter_widget.dart';
import 'package:cs2go_app/utils/utils.dart';
import 'package:cs2go_app/widgets/overlay/overlay.dart';
import 'package:flutter/material.dart';

/// 在售列表，头部固定筛选按钮
class SellFixedFilterBtn extends StatefulWidget {
  const SellFixedFilterBtn(
      {Key? key,
      required this.model,
      required this.keyLocation,
      required this.onChanged})
      : super(key: key);

  final SellingFixedFilterModel model;

  /// 用于弹出菜单定位的Key
  final GlobalKey keyLocation;

  final ValueChanged<SellingFixedFilterItemModel> onChanged;

  @override
  _SellFixedFilterBtnState createState() => _SellFixedFilterBtnState();
}

class _SellFixedFilterBtnState extends State<SellFixedFilterBtn> {
  AppOverlay? _overlay;

  String showTitle() {
    String title = widget.model.name;
    final selectedValue = widget.model.selectedValue;
    if (selectedValue != null) {
      title = selectedValue.selectBtnShowName ?? selectedValue.name;
    }
    return title;
  }

  String showTitleColor() {
    String color = '#666666';
    final selectedValue = widget.model.selectedValue;
    if (selectedValue != null && selectedValue.defaultData != true) {
      color = AppColors.primaryYellowStr;
    }
    return color;
  }

  @override
  Widget build(BuildContext context) {
    final color = showTitleColor();
    return InkWell(
      child: Row(
        children: [
          SizedBox(
            width: Dimens.screenPadding,
          ),
          Text(
            showTitle(),
            style: TextStyle(
                fontSize: 22.customFit, color: AppColors.fromHex(color)),
          ),
          Gaps.hGap5,
          IconFont(
            IconNames.icon_down,
            size: 5,
            color: color,
          ),
          SizedBox(
            width: Dimens.screenPadding,
          ),
        ],
      ),
      onTap: () {
        _onQuickFilterClick();
      },
    );
  }

  /// 默认排序，价格排序
  _onQuickFilterClick() {
    RenderBox renderBox =
        widget.keyLocation.currentContext?.findRenderObject() as RenderBox;
    final offset = renderBox.localToGlobal(Offset.zero);
    _overlay = AppOverlay(
      insets: EdgeInsets.only(top: offset.dy),
      onBackgroundTap: () {
        _checkIfNeedsDismissOverlay();
      },
      builder: (BuildContext context) {
        return SellFixedFilterWidget(
          model: widget.model,
          onChanged: (v) {
            widget.model.selectedValue = v;
            widget.onChanged(v);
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
