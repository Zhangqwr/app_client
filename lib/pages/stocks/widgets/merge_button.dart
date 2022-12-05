import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:flutter/cupertino.dart';

typedef MergeButtonChange = Function(bool merged);

class MergeButton extends StatefulWidget {
  final MergeButtonChange? onChange;
  final bool? initMerged;
  const MergeButton({
    Key? key,
    this.initMerged,
    this.onChange,
  }) : super(key: key);

  @override
  State<MergeButton> createState() => _MergeButtonState();
}

class _MergeButtonState extends State<MergeButton> {
  var _merged = false;

  @override
  void initState() {
    super.initState();
    _merged = widget.initMerged ?? false;
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      padding: EdgeInsets.zero,
      onPressed: () {
        setState(() {
          _merged = !_merged;
        });
        if (widget.onChange != null) {
          widget.onChange!(_merged);
        }
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          IconFont(
            _merged ? IconNames.icon_unfold_app : IconNames.icon_fold_app,
            size: 18,
            color: "#666",
          ),
          Text(
            _merged ? S.current.split : S.current.merge,
            style: TextStyle(
              fontSize: 10,
              color: AppColors.color666,
            ),
          ),
        ],
      ),
    );
  }
}
