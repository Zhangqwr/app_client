/// 用户偏好设置使用的键
abstract class UserPreferencesKey {
  /// 上架过程中跳过了绑定手机号
  static String skipBindingPhone = "skip-binding-phone";

  /// 不在提示跳过
  static String skipConfirmSticker = "no-more-sticker-confirm";

  /// 自动收货的弹窗提示
  static String autoReceiveTip = "auto-receive-tip";

  /// device id
  static String deviceId = "device-id";
}
