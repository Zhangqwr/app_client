import 'package:flutter/cupertino.dart';
import 'package:guard/models/view_model/user_model.dart';
import 'package:sp_util/sp_util.dart';

import '../otp_auth.dart';

class OtpData {
  static final String spOptKey = 'loc_opt_list';

  static List<OtpAuth> getOtpList() {
    List<OtpAuth>? dataList = SpUtil.getObjList(
        spOptKey, (v) => OtpAuth.fromJson(v as Map<String, dynamic>));
    if (dataList == null || dataList.length == 0) {
      dataList = List.empty(growable: true);
      // OtpAuth o = OtpAuth(secret: 'xxxxxxxxxxx');
      // dataList.add(o);
    }
    return dataList;
  }

  static void save(List<OtpAuth> data) {
    SpUtil.putObjectList(spOptKey, data);
    SpUtil.getSp()!.commit();
  }
}

class OtpModel extends ChangeNotifier {
  List<OtpAuth>? _otps;

  List<OtpAuth>? get list => _otps;

  OtpModel() {
    String spOptKey = 'loc_opt_list';
    List<OtpAuth>? dataList = SpUtil.getObjList(
        spOptKey, (v) => OtpAuth.fromJson(v as Map<String, dynamic>));
    if (dataList == null || dataList.length == 0) {
      dataList = List.empty(growable: true);
      // OtpAuth o = OtpAuth(secret: 'xxxxxxxxxxx');
      // dataList.add(o);
    }
    _otps = dataList;
  }

  void add(String optPath) {
    final otpAuth = OtpAuthParser.parse(optPath);
    _otps!.add(otpAuth);
    OtpData.save(_otps!);
    notifyListeners();
  }

  void addVsn(String vsnSecret) {
    OtpAuth otpAuth = OtpAuth(
        id: '',
        secret: vsnSecret,
        issuer: 'vs-n.cn',
        label: UserModel.currentUser());
    _otps!.add(otpAuth);
    OtpData.save(_otps!);
    notifyListeners();
  }

  void addVsnWithLable(String vsnSecret,String label) {
    OtpAuth otpAuth = OtpAuth(
        id: '',
        secret: vsnSecret,
        issuer: 'vs-n.cn',
        label: label);
    _otps!.add(otpAuth);
    OtpData.save(_otps!);
    notifyListeners();
  }

  OtpAuth? findBySecret(String vsnSecret){
    OtpAuth? rs = null;
    for(int i=0;i<_otps!.length;i++){
      if(_otps![i].secret==vsnSecret){
        rs = _otps![i];
        break;
      }
    }
    return rs;
  }

  void delete(OtpAuth data) {
    _otps!.remove(data);
    OtpData.save(_otps!);
    notifyListeners();
  }

  void removeWhere(OtpAuth data){
    _otps!.removeWhere((item) => item.secret == data.secret);
    OtpData.save(_otps!);
    notifyListeners();
  }
}
