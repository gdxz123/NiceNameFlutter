import 'dart:io';
import 'package:flutter/material.dart';
import 'package:nicename/pl/core/utils/channel_util.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:nicename/generated/l10n.dart';

class PrivateWebviewPage extends StatefulWidget {
  const PrivateWebviewPage({Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() => PrivateWebviewPageState();
}

class PrivateWebviewPageState extends State<PrivateWebviewPage> {
  late final WebViewController _webController;

  @override
  void initState() {
    super.initState();

    _webController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..clearCache()
      ..loadRequest(Uri.parse(getPrivateUrl()));
  }

  String getPrivateUrl() {
    return 'https://akaoecia.github.io/index.html?name=NiceName&channel=' + ChannelUtil.instance.channel.toChannelString();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar:  AppBar(
            title: Text(S.of(context).privateTitle),
            backgroundColor: const Color.fromRGBO(25, 101, 221, 1),
            elevation: 0
        ),
        body: Builder(builder: (BuildContext context) {
          return WebViewWidget(
            controller: _webController ,
          );
        })
    );
  }
}