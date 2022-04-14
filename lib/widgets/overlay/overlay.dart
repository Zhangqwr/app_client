import 'package:flutter/material.dart';

class AppOverlay {
  final WidgetBuilder builder;
  final EdgeInsets insets;

  final OverlayEntry _entry;

  AppOverlay({
    required this.builder,
    this.insets = EdgeInsets.zero,
  }) : _entry = OverlayEntry(
          builder: (ctx) {
            return Positioned(
              top: insets.top,
              left: insets.left,
              bottom: insets.bottom,
              right: insets.right,
              child: Material(
                color: Colors.black.withOpacity(0.5),
                child: Column(
                  children: [
                    SizedBox(
                      width: MediaQuery.of(ctx).size.width,
                      child: builder(ctx),
                    ),
                    const Spacer(),
                  ],
                ),
              ),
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
