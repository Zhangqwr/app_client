import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/widgets/button/button.dart';
import 'package:cs2go_app/widgets/convenient_button.dart';
import 'package:flutter/material.dart';

class PickerBar extends StatelessWidget {
  const PickerBar({
    Key? key,
    required this.picked,
    required this.total,
    required this.allPicked,
    this.onPickAll,
    this.onCancel,
    this.onOnline,
    this.onModifyPrice,
    this.onOffline,
    this.forOnline = true,
  }) : super(key: key);

  /// 是否在上架中使用。否则在下架中
  final bool forOnline;

  /// 选中的数量
  final int picked;

  /// 总数量
  final int total;

  /// 是否全选了
  final bool allPicked;

  /// 全选
  final VoidCallback? onPickAll;

  /// 上架使用
  final VoidCallback? onCancel;

  /// 上架使用
  final VoidCallback? onOnline;

  /// 在售使用
  final VoidCallback? onModifyPrice;

  /// 在售使用
  final VoidCallback? onOffline;

  @override
  Widget build(BuildContext context) {
    double selectSize = 18;
    return Container(
      height: 56.0,
      color: Colors.white,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          /// 全选按钮
          ConvenientButton(
            direction: Axis.horizontal,
            children: [
              Gaps.hGap15,
              if (allPicked)
                IconFont(
                  IconNames.icon_select,
                  size: selectSize,
                )
              else
                Container(
                  width: selectSize,
                  height: selectSize,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(selectSize / 2),
                    border: Border.all(
                      color: AppColors.darkerText,
                    ),
                  ),
                ),
              Gaps.hGap10,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    S.current.allSelect,
                    style: const TextStyle(
                      fontSize: 12,
                    ),
                  ),
                  Text(
                    '($picked/$total)',
                    style: const TextStyle(
                      fontSize: 12,
                    ),
                  ),
                ],
              )
            ],
            onTap: () {
              onPickAll?.call();
            },
          ),
          const Spacer(),
          if (forOnline) ...[
            AppButton.negative(
              height: 37,
              alignment: Alignment.center,
              padding: AppButton.defaultHorizontal,
              text: S.current.commonBtnTitleCancel,
              onPressed: () {
                onCancel?.call();
              },
            ),
            Gaps.hGap10,
            AppButton.positive(
              height: 37,
              alignment: Alignment.center,
              padding: AppButton.defaultHorizontal,
              text: S.current.toTheShelves,
              onPressed: () {
                onOnline?.call();
              },
            ),
          ] else ...[
            AppButton.border(
              height: 37,
              alignment: Alignment.center,
              padding: AppButton.defaultHorizontal,
              text: S.current.commonBtnTitleChangePrice,
              onPressed: () {
                onModifyPrice?.call();
              },
            ),
            Gaps.hGap10,
            AppButton.positive(
              height: 37,
              alignment: Alignment.center,
              padding: AppButton.defaultHorizontal,
              text: S.current.downTheShelves,
              onPressed: () {
                onOffline?.call();
              },
            ),
          ],
          Gaps.hGap15,
        ],
      ),
    );
  }
}
