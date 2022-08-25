import 'package:cs2go_app/widgets/custom_gesture_detector.dart';
import 'package:flutter/material.dart';

class AppOverlay {
  final WidgetBuilder builder;
  final EdgeInsets insets;

  final OverlayEntry _entry;

  final GestureTapCallback? onBackgroundTap;

  AppOverlay({
    required this.builder,
    this.onBackgroundTap,
    this.insets = EdgeInsets.zero,
  }) : _entry = OverlayEntry(
          builder: (ctx) {
            return Stack(
              children: [
                Positioned(
                    child: CustomGestureDetector(
                  onTap: onBackgroundTap,
                  child: Container(),
                )),
                Positioned(
                  top: insets.top,
                  left: insets.left,
                  bottom: insets.bottom,
                  right: insets.right,
                  child: CustomGestureDetector(
                    onTap: onBackgroundTap,
                    child: Material(
                      child: Container(
                        color: Colors.black.withOpacity(0.5),
                        child: SingleChildScrollView(
                          physics:
                              ClampingScrollPhysics(), // 去除默认的弹性效果（到边界时不能继续滑动）
                          padding: EdgeInsets.only(
                              bottom: MediaQuery.of(ctx).padding.bottom),
                          child: Column(
                            children: [
                              SizedBox(
                                width: MediaQuery.of(ctx).size.width,
                                child: builder(ctx),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                )
              ],
            );
          },
        );

  present(BuildContext context) {
    Overlay.of(context)?.insert(_entry);
  }

  dismiss() {
    _entry.remove();
  }
}
