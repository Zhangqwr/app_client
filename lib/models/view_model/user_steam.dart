
import 'package:cs2go_app/models/view_model/user_model.dart';

extension Steam on UserModel {
  /// 是否绑定了steam
  bool get isBindSteam {
    return user?.steamId != null;
  }

}
