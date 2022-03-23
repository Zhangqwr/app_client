import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:flutter/material.dart';

enum LoadingState {
  init,
  loading,
  success,
  failed,
}

class LoadingButton extends StatefulWidget {
  final double indicatorSize;
  final Future<void> Function() onPressed;
  final EdgeInsetsGeometry padding;
  final Widget child;
  final Function doSuccess;
  final Function(dynamic) doError;
  final bool disable;

  const LoadingButton(
      {Key? key,
      required this.onPressed,
      this.indicatorSize = 24.0,
      this.padding = EdgeInsets.zero,
      required this.child,
      required this.doSuccess,
      required this.doError,
      this.disable = false})
      : super(key: key);

  @override
  State<StatefulWidget> createState() => _LoadingButtonState();
}

class _LoadingButtonState extends State<LoadingButton> {
  LoadingState _state = LoadingState.init;

  @override
  Widget build(BuildContext context) {
    return FlatButton(
        padding: widget.padding,
        onPressed: () async {
          if (_state != LoadingState.init || widget.disable == true) return;

          setState(() {
            _state = LoadingState.loading;
          });

          try {
            widget.onPressed;
            setState(() {
              _state = LoadingState.success;
            });
            widget.doSuccess();
            setState(() {
              _state = LoadingState.init;
            });
          } catch (e) {
            setState(() {
              _state = LoadingState.failed;
            });
            widget.doError(S.of(context).fail);
            setState(() {
              _state = LoadingState.init;
            });
          }
        },
        child: stateView());
  }

  Widget stateView() {
    switch (_state) {
      case LoadingState.init:
        return widget.child;
      case LoadingState.loading:
        return SizedBox(
          child: const CircularProgressIndicator(
              strokeWidth: 2, color: AppColors.primaryBtn),
          width: widget.indicatorSize,
          height: widget.indicatorSize,
        );
      case LoadingState.success:
        return Icon(
          Icons.check,
          size: widget.indicatorSize,
          color: Colors.green,
        );
      case LoadingState.failed:
        return Icon(
          Icons.clear,
          size: widget.indicatorSize,
          color: Colors.red,
        );
      default:
        return Container();
    }
  }
}

class LoadingResults {
  bool isSuccess;
  dynamic error;
  LoadingResults(this.isSuccess, this.error);
}
