import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:nicename/generated/l10n.dart';
import 'package:nicename/pl/core/utils/channel_util.dart';
import 'package:nicename/pl/home/my_home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    if (Platform.isIOS) {
      ChannelUtil.instance.channel = NNChannel.appleStore;
    } else if (Platform.isAndroid) {
      ChannelUtil.instance.channel = NNChannel.google;
    }

    return MaterialApp(
      localizationsDelegates: const [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate
      ],
      supportedLocales: S.delegate.supportedLocales,

      title: "NiceName",
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const MyHomePage( navigationColor: Color.fromRGBO(25, 101, 221, 1)),
    );
  }
}
