import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/events/hidden_overlay_event.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/routes/routers_shop.dart';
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
  const ShopState({Key? key, this.padding}) : super(key: key);

  final EdgeInsetsGeometry? padding;

  @override
  _ShopStateState createState() => _ShopStateState();
}

class _ShopStateState extends State<ShopState> {
  @override
  void initState() {
    super.initState();
    _future = _fetchShopInfo();
  }

  late Future<Seller> _future;

  Future<Seller> _fetchShopInfo() async {
    try {
      final response = await BaseNetWork.instance.openapi.getMeApi().mySeller();
      if (response.data!.code != 0) {
        throw response.data!.msg!;
      }
      return response.data!.data!;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _future,
      builder: (BuildContext context, AsyncSnapshot<Seller> snapshot) {
        if (snapshot.connectionState == ConnectionState.done) {
          if (snapshot.hasData) {
            final data = snapshot.data!;
            return CustomGestureDetector(
              onTap: () {
                eventBusUtil.emit(HiddenOverlayEvent());
                NavigatorUtils.push(context, ShopSettingPageRoute(fromPage: PageNameEnum.mySelling))
                    .then((value) {
                  setState(() {
                    _future = _fetchShopInfo();
                  });
                });
              },
              child: ShopStateContainer(
                padding: widget.padding,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image(
                      image: AssetImage(data.normal
                          ? Assets.images.switcherOpen.path
                          : Assets.images.switcherClose.path),
                      width: ShopState.contentWidth,
                      height: 10,
                    ),
                    const Spacer(),
                    Text(
                      data.normal
                          ? S.of(context).onLine
                          : S.of(context).offLine,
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
