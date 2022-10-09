// businessType:业务场景 1-充值 2-提现 3-购买 4-售卖 5-求购 6-dqf订单
import 'package:cs2go_app/utils/flutter_log.dart';

enum BusinessTypeEnum {
  none, // 默认
  recharge, // 充值
  withdrawal, // 提现
  buy, // 购买
  sell, // 售卖
  want, // 求购
  buyDqf, // dqf购买
  shopSetting, // 店铺设置
}

extension BusinessTypeEnumExtension on BusinessTypeEnum {
  static const statusCodes = {
    BusinessTypeEnum.none: 0,
    BusinessTypeEnum.recharge: 1,
    BusinessTypeEnum.withdrawal: 2,
    BusinessTypeEnum.buy: 3,
    BusinessTypeEnum.sell: 4,
    BusinessTypeEnum.want: 5,
    BusinessTypeEnum.buyDqf: 6,
    BusinessTypeEnum.shopSetting: 101,
  };

  // 获取业务场景对应的code
  int get typeCode {
    final status = statusCodes[this];

    if (status == null) {
      Log.d('业务场景对应有误');
      return 0;
    } else {
      return status;
    }
  }

  // 根据对应的code获取业务场景枚举值
  static BusinessTypeEnum getEnumByCode(int? code) {
    BusinessTypeEnum enumValue = BusinessTypeEnum.none;
    for (final key in statusCodes.keys) {
      if (statusCodes[key] == code) {
        enumValue = key;
        break;
      }
    }
    return enumValue;
  }
}
