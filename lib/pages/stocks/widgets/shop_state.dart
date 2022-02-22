import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/response_checker.dart';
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
  const ShopState({Key? key, required this.initValue}) : super(key: key);

  final bool initValue;

  @override
  _ShopStateState createState() => _ShopStateState();
}

class _ShopStateState extends State<ShopState> {
  late bool _value;
  @override
  void initState() {
    super.initState();

    _value = widget.initValue;
    _future = _fetchShopInfo();
  }

  late Future<Seller> _future;

  Future<Seller> _fetchShopInfo() async {
    try {
      final response = await getOpenapi().getAccountApi().sellerInfo();
      if (!response.isSuccess) {
        throw response.statusMessage ?? '网络请求错误';
      }
      if (response.data!.code != 0) {
        throw response.data!.msg!;
      }
      return response.data!.data!;
    } catch (e) {
      throw e;
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _future,
      builder: (BuildContext context, AsyncSnapshot<Seller> snapshot) {
        if (snapshot.connectionState == ConnectionState.done) {
          if (snapshot.hasData) {
            return GestureDetector(
              onTap: () {
                NavigatorUtils.push(context, ShopSettingPageRoute())
                    .then((value) => _fetchShopInfo());
              },
              child: Container(
                height: 48,
                padding: EdgeInsets.symmetric(vertical: Dimens.gap_dp10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image(
                      image: AssetImage(_value
                          ? Assets.images.switcherOpen.path
                          : Assets.images.switcherClose.path),
                      width: 20,
                      height: 10,
                    ),
                    Spacer(),
                    Text(
                      _value ? '在线' : '离线',
                      style: TextStyle(
                        fontSize: 9,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }
          return GestureDetector(
            child: Icon(
              Icons.refresh,
              size: 30,
            ),
            onTap: () {
              _future = _fetchShopInfo();
            },
          );
        }
        return Container(
          width: 30,
          height: 30,
          child: CircularProgressIndicator(
            color: AppColors.primaryYellow,
          ),
        );
      },
    );
  }
}
