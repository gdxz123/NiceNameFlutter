import 'package:flutter/material.dart';
import 'dart:io';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:nicename/generated/l10n.dart';
import 'package:nicename/pl/book/book.dart';
import 'package:nicename/pl/core/utils/channel_util.dart';
import 'package:nicename/pl/core/utils/spdata_util.dart';
import 'package:nicename/pl/core/view/private_dialog.dart';
import 'package:nicename/pl/select/select.dart';
import 'package:nicename/pl/setting/AppSettingPage.dart';
import 'package:sp_util/sp_util.dart';

import '../core/utils/ad_helper.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({Key? key, required this.navigationColor}) : super(key: key);
  final Color navigationColor;
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  BannerAd? _bannerAd;

  void clickWatchAllAction() {
    Navigator.push(context, MaterialPageRoute(builder: (_) {
      return BookPage(navigationColor: widget.navigationColor);
    }));
  }

  void clickSettingAction() {
    Navigator.push(context, MaterialPageRoute(builder: (context) => const AppSettingPage()));
  }

  Future<bool?> showPrivateConfirmDialog() {
    return showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(S.of(context).privateSubTitle),
          content: const PrivateDialog(),
          actions: <Widget>[
            TextButton(
              child: Text(S.of(context).disagree),
              onPressed: () {
                Navigator.of(context).pop(false);
              },
            ),
            TextButton(
              child: Text(S.of(context).agree),
              onPressed: () {
                Navigator.of(context).pop(true);
              },
            ),
          ],
        );
      },
    );
  }

  Future<void> checkPrivateDialog() async {
    if (!SPDataUtil.getPrivateToastTag()) {
      bool? isCancel = await showPrivateConfirmDialog();
      if (isCancel == null || isCancel == false) {
        debugPrint("disagree");
      } else {
        SPDataUtil.updatePrivateToastTag(true);
        debugPrint("agree");
      }
    }
  }

  void _initSpUtil() async {
    await SpUtil.getInstance();
    _initAfterSP();
  }

  void _initAfterSP() {
    if (Platform.isAndroid && ChannelUtil.isAndroidChannel(ChannelUtil.instance.channel)) {
      checkPrivateDialog();
    }
  }

  void _loadHomeBanner() {
    BannerAd(
      adUnitId: AdHelper.getHomeBannerAdsID(),
      request: AdRequest(),
      size: AdSize.banner,
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          setState(() {
            _bannerAd = ad as BannerAd;
          });
        },
        onAdFailedToLoad: (ad, err) {
          debugPrint('Failed to load a banner ad: ${err.message}');
          ad.dispose();
        },
      ),
    ).load();
  }

  @override
  void initState() {
    super.initState();
    _loadHomeBanner();
    _initSpUtil();
  }

  @override
  void dispose() {
    _bannerAd?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: widget.navigationColor,
      appBar: AppBar(
          title: Text(
              S.of(context).mainTitle,
              style: const TextStyle(
                  fontWeight: FontWeight.bold
              )
          ),
          elevation: 0,
          backgroundColor: widget.navigationColor,
          leading: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 0.0),
              child: IconButton(
                  icon: const Icon(Icons.settings),
                  onPressed: clickSettingAction
              )
          ),
          actions: [
            Padding(
                padding: const EdgeInsets.only(right: 16.0),
                child: IconButton(
                    icon: const Icon(Icons.menu_book),
                    onPressed: clickWatchAllAction
                )
            )
          ]
      ),
      body: SafeArea(
        child: Stack(
          children: [
            Container(
              margin: const EdgeInsets.all(20.0),
              width: 2000,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("assets/images/home/home_bg.png"),
                  fit: BoxFit.cover,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  Expanded(
                    child: (
                        GestureDetector(
                          onTap:() {
                            Navigator.push(context, MaterialPageRoute(builder: (_) {
                              return SelectPage(navigationColor: widget.navigationColor, type: 0);
                            }));
                          },
                          child: (
                              Image.asset(
                                "assets/images/home/home_girl.png",
                                width: 150,
                                height: 150,
                              )
                          ),
                        )
                    ),
                    flex: 1,
                  ),
                  Expanded(
                    child: (
                        GestureDetector(
                          onTap: () {
                            Navigator.push(context, MaterialPageRoute(builder: (_) {
                              return SelectPage(navigationColor: widget.navigationColor, type: 1);
                            }));
                          },
                          child: (
                              Image.asset(
                                "assets/images/home/home_boy.png",
                                width: 150,
                                height: 150,
                              )
                          ),
                        )
                    ),
                    flex: 1,
                  ),
                ],
              ),
            ),//
            if (_bannerAd != null)
              Align(
                alignment: Alignment.topCenter,
                child: SizedBox(
                  width: _bannerAd!.size.width.toDouble(),
                  height: _bannerAd!.size.height.toDouble(),
                  child: AdWidget(ad: _bannerAd!),
                ),
              ),
          ],
        ),
      ),
    );
  }
}