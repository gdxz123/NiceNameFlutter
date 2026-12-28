import 'package:flutter/material.dart';

import 'package:nicename/pl/private/private_webview.dart';
import 'package:nicename/pl/setting/item/IconItem.dart';

import 'package:nicename/generated/l10n.dart';

import 'package:nicename/pl/common/ICAppBar.dart';
import 'package:package_info/package_info.dart';

import '../core/utils/toast_util.dart';

class AppSettingPage extends StatefulWidget {
  const AppSettingPage({Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _AppSettingPageState();

}

class _AppSettingPageState extends State<AppSettingPage> {
  List<IconItem> needShowArray = [];

  void _onAppSettingClickAction(int index) {
    if (needShowArray.length > index) {
      switch (needShowArray[index].type) {
        case SettingCellType.undefined:
          break;
        case SettingCellType.clearCache:
          ToastUtil.toast(S.of(context).clearSuccess);
          break;
        case SettingCellType.privateType:
          Navigator.push(context, MaterialPageRoute(builder: (context) => const PrivateWebviewPage()));
          break;
        case SettingCellType.appVersion:
          break;
      }
    }
  }

  @override
  void initState() {
    super.initState();
    updateAppMessage();
  }

  Future<void> updateAppMessage() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    String version = packageInfo.version;
    String buildNumber = packageInfo.buildNumber;
    updateUI(S.of(context).version.replaceAll("%s", "$version($buildNumber)"));
  }

  void updateUI(String appMessage) {
    setState(() {
      needShowArray = [
        IconItem(SettingCellType.privateType, S.of(context).privateTitle, const Icon(Icons.accessibility_sharp), true),
        IconItem(SettingCellType.clearCache, S.of(context).clearCache, const Icon(Icons.cleaning_services_rounded), false),
        IconItem(SettingCellType.appVersion, appMessage, const Icon(Icons.info_outline), false)
      ];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: ICAppBar.getBar(S.of(context).appSetting),
        body: Container(
            margin: const EdgeInsets.only(top: 10),
            child: ListView.builder(
                padding: const EdgeInsets.all(15),
                itemCount: needShowArray.length,
                itemBuilder: (BuildContext context, int index) {
                  return ListTile(
                    onTap: () {
                      _onAppSettingClickAction(index);
                    },
                    leading: needShowArray[index].icon,
                    trailing: (() {
                        if (needShowArray[index].needRow) {
                          return const Icon(Icons.arrow_forward_ios_outlined);
                        } else {
                          return null;
                        }
                      }()),
                    title: Text(needShowArray[index].title),
                  );
                }
            )
        )
    );
  }

}