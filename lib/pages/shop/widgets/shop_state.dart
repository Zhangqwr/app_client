import 'dart:async';

import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/events/hidden_overlay_event.dart';
import 'package:cs2go_app/events/shop_state_change_event.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/shop/widgets/custom_cupertino_switch.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:cs2go_app/utils/tool/event_tracker_page_name.dart';
import 'package:cs2go_app/widgets/custom_gesture_detector.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

extension Shop on Seller {
  /// 被官方禁掉
  bool get disabled {
    return state != null && (state! & 0x1) > 0;
  }

  /// 自己关闭了
  bool get close {
    return state != null && (state! & 0x2) > 0;
  }

  /// 是否为正常状态
  bool get normal {
    return !disabled && !close;
  }
}

class ShopState extends StatefulWidget {
  static double contentWidth = 20;

  const ShopState({
    Key? key,
    this.padding,
    this.reload,
  }) : super(key: key);

  final EdgeInsetsGeometry? padding;

  final StreamController<int>? reload;

  @override
  _ShopStateState createState() => _ShopStateState();
}

class _ShopStateState extends State<ShopState> {
  late Future<bool> _future;
  StreamSubscription<ShopStateChangeEvent>? _subscription;

  StreamSubscription<int>? _reloadSubscription;

  @override
  void initState() {
    super.initState();
    _future = _fetchShopInfo();
    _subscription = eventBusUtil.on<ShopStateChangeEvent>((event) {
      setState(() {
        _future = Future.value(event.isOnline);
      });
    });

    _reloadSubscription = widget.reload?.stream.listen((event) {
      setState(() {
        _future = _fetchShopInfo();
      });
    });
  }

  @override
  dispose() {
    _subscription?.cancel();
    _reloadSubscription?.cancel();
    super.dispose();
  }

  Future<bool> _fetchShopInfo() async {
    try {
      final response = await BaseNetWork.instance.openapi.getMeApi().mySeller();
      if (response.data!.code != 0) {
        throw response.data!.msg!;
      }
      return response.data!.data!.normal;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _future,
      builder: (BuildContext context, AsyncSnapshot<bool> snapshot) {
        if (snapshot.connectionState == ConnectionState.done) {
          if (snapshot.hasData) {
            final data = snapshot.data!;
            return CustomGestureDetector(
              onTap: () {
                eventBusUtil.emit(HiddenOverlayEvent());
                NavigatorUtils.push(context,
                    ShopSettingPageRoute(fromPage: PageNameEnum.mySelling));
              },
              child: ShopStateContainer(
                padding: widget.padding,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomCupertinoSwitch(
                      height: 14,
                      value: data,
                      activeColor: AppColors.okGreen,
                      trackColor: AppColors.alarmRed,
                    ),
                    Gaps.vGap2,
                    Text(
                      data ? S.of(context).onLine : S.of(context).offLine,
                      style: const TextStyle(
                        fontSize: 9,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }
          return GestureDetector(
            child: ShopStateContainer(
              padding: widget.padding,
              child: Icon(
                Icons.refresh,
                size: ShopState.contentWidth,
              ),
            ),
            onTap: () {
              _future = _fetchShopInfo();
            },
          );
        }
        return ShopStateContainer(
          padding: widget.padding,
          child: Center(
            child: SizedBox(
              width: ShopState.contentWidth,
              height: ShopState.contentWidth,
              child: const CircularProgressIndicator(
                color: AppColors.primaryYellow,
                strokeWidth: 2,
              ),
            ),
          ),
        );
      },
    );
  }
}

class ShopStateContainer extends StatelessWidget {
  const ShopStateContainer({Key? key, this.padding, required this.child})
      : super(key: key);
  final EdgeInsetsGeometry? padding;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      constraints: const BoxConstraints(minWidth: 50),
      padding: padding,
      child: child,
    );
  }
}
