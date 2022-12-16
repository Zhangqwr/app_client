import 'dart:async';

import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:openapi/openapi.dart';

Future<dynamic> retrievalItem(RedeemCodeResponse item) async {
  final completer = Completer();

  try {
    final instance =
    BaseNetWork.instance.openapi.getRedeemCodeApi();
    final resp = await instance.skinReceive(redeemCode: item.redeemCode);
    if (resp.data != null && resp.data!.code == 0) {
      final data = resp.data ?? false;
      return completer.complete(data);
    } else {
      toastInfo(resp.data?.msg as String);
    }
  } catch (_) {
    return completer.complete(false);
  }

  return completer.future;
}