import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:fluwx_no_pay/fluwx_no_pay.dart';
import '../../../generated/l10n.dart';
import '../../core/utils/toast_util.dart';

class AvatarDialog extends StatefulWidget {
  const AvatarDialog({Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() => AvatarDialogState();
}

class AvatarDialogState extends State<AvatarDialog> {
  bool _isInstallWXResult = false;
  final String _miniProgramID = const String.fromEnvironment('WECHAT_AVATAR_ID');
  final String _wxAppID = const String.fromEnvironment('WECHAT_APP_ID');
  final String _sharePath = "";
  final String _universalPath = "https://zhujiatech.com/app/nicename/popattack.html";

  @override
  void initState() {
    super.initState();
    _initFluwx();
  }

  _initFluwx() async {
    if (_wxAppID.isEmpty || _miniProgramID.isEmpty) return;
    await registerWxApi(
      appId: _wxAppID,
      doOnAndroid: true,
      doOnIOS: true,
      universalLink: _universalPath,
    );
    _isInstallWXResult = await isWeChatInstalled;

    weChatResponseEventHandler.listen((event) {
      if (event is WeChatLaunchMiniProgramResponse) {
        if (kDebugMode) {
          print(event);
        }
      }
    });
  }

  Widget _createContentWidget() {
    double widgetHeight = 150;
    List<Widget> buttonArray = [];
    buttonArray.addAll(
        [
          const Text("来玩下消除+战棋的小游戏吧",
            style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800
            ),
          ),
        ]
    );
    buttonArray.addAll([
      Padding(
        padding: const EdgeInsets.only(top: 20),
        child: ElevatedButton(
          onPressed: () {
            if (_isInstallWXResult) {
              launchWeChatMiniProgram(username: _miniProgramID, path: _sharePath);
            } else {
              ToastUtil.toast(S.of(context).shareNotWX);
            }
          },
          child: Text(S.of(context).sure),
        ),
      ),
    ]);
    return SizedBox(
        height: widgetHeight,
        child: Padding(
          padding: const EdgeInsets.only(top: 15, bottom: 10, right: 20, left: 20),
          child: Column(
              children: buttonArray
          ),
        )
    );
  }

  @override
  Widget build(BuildContext context) {
    return _createContentWidget();
  }
}