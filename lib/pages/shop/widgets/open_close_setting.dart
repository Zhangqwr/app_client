import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/utils/response_checker.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

class OpenCloseSetting extends StatefulWidget {
  const OpenCloseSetting({Key? key}) : super(key: key);

  @override
  _OpenCloseSettingState createState() => _OpenCloseSettingState();
}

class _OpenCloseSettingState extends State<OpenCloseSetting> {
  bool _value = true;
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(
        horizontal: Dimens.gap_dp15,
      ),
      height: 44,
      child: Row(
        children: [
          Text('店铺状态（${_value ? '在线' : '离线'}）'),
          const Spacer(),
          CupertinoSwitch(
            value: _value,
            onChanged: (value) async {
              setState(() {
                _value = value;
              });
              try {
                final response = await getOpenapi()
                    .getAccountApi()
                    .modifySeller(sellerParams: SellerParams((s) {
                  s.flag = _value ? 1 : 0;
                }));
                if (!response.isSuccess || response.data!.code != 0) {
                  setState(() {
                    _value = !value;
                  });
                }
              } catch (e) {
                toastInfo(e.toString());
              }
            },
            activeColor: AppColors.primaryYellow,
          ),
        ],
      ),
    );
  }
}
