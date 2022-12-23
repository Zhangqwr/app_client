import 'package:cs2go_app/constants/user-preferences-key.dart';
import 'package:sp_util/sp_util.dart';
import 'package:uuid/uuid.dart';

class UUID {
  static String forDevice() {
    final old = SpUtil.getString(UserPreferencesKey.deviceId);
    if (old != null && old.isNotEmpty) {
      return old;
    }

    final id = Uuid().v4().replaceAll("-", "");
    SpUtil.putString(UserPreferencesKey.deviceId, id);
    return id;
  }
}
