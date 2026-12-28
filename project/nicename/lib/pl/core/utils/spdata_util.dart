
import 'package:flutter/cupertino.dart';
import 'package:sp_util/sp_util.dart';

class SPConstant {
  // 是否弹出隐私弹窗
  static String appToastPrivateTag = "app_toast_private_tag";
}

class SPDataUtil {
  static void updatePrivateToastTag(bool hadToast) async {
    debugPrint("test-> updatePrivateToastTag $hadToast");
    SpUtil.putBool(SPConstant.appToastPrivateTag, hadToast);
  }

  static bool getPrivateToastTag() {
    bool? result = SpUtil.getBool(SPConstant.appToastPrivateTag);
    debugPrint("test-> getPrivateToastTag $result");
    if (result != null && result) {
      return true;
    }
    return false;
  }

}