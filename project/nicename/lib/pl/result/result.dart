import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:cupertino_table_view/cupertino_table_view.dart';
import 'package:fluwx_no_pay/fluwx_no_pay.dart';

import 'package:nicename/generated/l10n.dart';
import 'package:nicename/pl/result/view/result_cell.dart';
import 'package:nicename/pl/select/model/name_model.dart';
import '../core/utils/ad_helper.dart';
import '../core/utils/toast_util.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class ResultPage extends StatefulWidget {
  const ResultPage({Key? key,
    this.navigationColor = Colors.blue,
    required this.type,
    required this.rightArray,
    required this.selectArray
  }) : super(key: key);
  final List<int> selectArray;
  final Color navigationColor;
  final List<NameModel> rightArray;
  final int type;

  @override
  State<StatefulWidget> createState() => ResultPageState();
}

class ResultPageState extends State<ResultPage> {
  RewardedAd? _rewardedAd;

  late CupertinoTableViewDelegate tableViewDelegate;
  int numberOfSections = 1;
  bool _isInstallWXResult = false;
  final String _miniNiceNameProgramID = const String.fromEnvironment('WECHAT_NAME_ID');
  final String _wxAppID = const String.fromEnvironment('WECHAT_APP_ID');
  final String _universalPath = "https://zhujiatech.com/app/nicename/";

  List<NameModel> resultArray = [];
  void refreshResultArrayAction() {
    if (_rewardedAd == null)
    {
      _refreshNameArray();
      return;
    }
    _rewardedAd?.show(
      onUserEarnedReward: (_, reward) {
        if(reward.amount > 0)
        {
          _refreshNameArray();
        }
      },
    );
  }

  void _refreshNameArray() {
    List<NameModel> temArray = [];
    if (widget.rightArray.length > 3) {
      List<int> indexArray = [];
      for(int i = 0; i < widget.rightArray.length; i++) {
        indexArray.add(i);
      }
      for(int j=0; j < 3; j++) {
        var random = Random();
        int k = random.nextInt(indexArray.length);
        int randomIndex = indexArray[k];
        NameModel model = widget.rightArray[randomIndex];
        temArray.add(model);
        indexArray.removeAt(k);
      }
    } else {
      temArray = widget.rightArray;
    }
    setState(() {
      resultArray= temArray;
    });
  }

  NameModel getModel(int row) {
    if(row < resultArray.length) {
      return resultArray[row];
    } else {
      return NameModel(0, "", "", "","", "", "", "", []);
    }
  }

  _initFluwx() async {
    if (_wxAppID.isEmpty || _miniNiceNameProgramID.isEmpty) return;
    await registerWxApi(
      appId: _wxAppID,
      doOnAndroid: true,
      doOnIOS: true,
      universalLink: _universalPath,
    );
    bool isInstall = await isWeChatInstalled;
    setState(() {
      _isInstallWXResult = isInstall;
    });
    weChatResponseEventHandler.listen((event) {
      if (event is WeChatLaunchMiniProgramResponse) {
        if (kDebugMode) {
          print(event);
        }
      }
    });
  }

  void _jumpIntoWechat() {
    if (_isInstallWXResult) {
      var sharePath = "pages/index/name/englishName/englishNameResult/englishNameResult";
      sharePath += "?isShare=1";
      if (widget.type == 1) {
        sharePath += "&gender=male";
      } else {
        sharePath += "&gender=female";
      }
      sharePath += "&charactorCount=" + widget.selectArray.length.toString();
      for (int i = 0; i < widget.selectArray.length; i++) {
        sharePath += "&charactorID" + i.toString() + "=" + widget.selectArray[i].toString();
      }
      sharePath += "&nameCount=" + resultArray.length.toString();
      for (int j = 0; j < resultArray.length; j++) {
        NameModel item = resultArray[j];
        sharePath += "&nameID" + j.toString() + "=" + item.id.toString();
      }

      launchWeChatMiniProgram(username: _miniNiceNameProgramID, path: sharePath);
    } else {
      ToastUtil.toast(S.of(context).shareNotWX);
    }
  }

  /// 创建delegate
  CupertinoTableViewDelegate generateDelegate() {
    return CupertinoTableViewDelegate(
      numberOfSectionsInTableView: () => numberOfSections,
      numberOfRowsInSection: (section) {
        return resultArray.length;
      },
      cellForRowAtIndexPath: (context, indexPath) {
        NameModel model = getModel(indexPath.row);
        ResultCell cellData =  ResultCell(nameModel: model);
        return Container(
          color: Colors.white,
          padding: const EdgeInsets.only(top:5.0, bottom:10.0, left: 15.0,right: 15.0),
          child: Center(
            child: cellData,
          ),
        );
      },
      headerInSection: (context, section) => Container(
        height: 0,
        width: double.infinity,
        alignment: Alignment.centerLeft,
        child: Text(''),
      ),
      footerInSection: (context, section) => Container(
        height: 0,
        width: double.infinity,
        alignment: Alignment.centerLeft,
        child: Text(''),
      ),
      decorationForSection: (context, section) => BoxDecoration(
        borderRadius: BorderRadius.circular(12),
      ),
      pressedOpacity: 0.4,
      canSelectRowAtIndexPath: (indexPath) => false,
      didSelectRowAtIndexPath: (indexPath) => print('$indexPath'),
      // marginForSection: marginForSection, // set marginForSection when using boxShadow
    );
  }
  void _loadRenameRewardedAd() {
    RewardedAd.load(
      adUnitId: AdHelper.getRenameRewardAdsID(),
      request: AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          ad.fullScreenContentCallback = FullScreenContentCallback(
            onAdDismissedFullScreenContent: (ad) {
              setState(() {
                ad.dispose();
                _rewardedAd = null;
              });
              _loadRenameRewardedAd();
            },
          );

          setState(() {
            _rewardedAd = ad;
          });
        },
        onAdFailedToLoad: (err) {
          print('Failed to load a rewarded ad: ${err.message}');
        },
      ),
    );
  }
  @override
  void initState() {
    super.initState();
    _loadRenameRewardedAd();
    tableViewDelegate = generateDelegate();
    _initFluwx();
    refreshResultArrayAction();
  }

  @override
  void dispose() {
    _rewardedAd?.dispose();
    super.dispose();
  }

  Widget _createUIView(BuildContext context)  {
     if (_isInstallWXResult) {
       return Padding(
         padding: const EdgeInsets.only(bottom: 15),
         child: ElevatedButton(
           style: ButtonStyle(
             backgroundColor: MaterialStateProperty.resolveWith(
                   (states) {
                 return Colors.green;
               },
             ),
           ),
           onPressed: () {
             _jumpIntoWechat();
           },
           child: Text(S.of(context).shareToFriends),
         ),
       );
     } else {
       return const Text("");
     }

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: widget.navigationColor,
      appBar: AppBar(
          title: Text(S.of(context).resultTitle),
          backgroundColor: widget.navigationColor,
          elevation: 0,
          actions: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 0.0),
              child: IconButton(
                icon: const Icon(Icons.refresh),
                onPressed: refreshResultArrayAction
              )
            )
          ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
                child: CupertinoTableView(
                    delegate: tableViewDelegate,
                    backgroundColor: Colors.black12,
                  )


            ),
            _createUIView(context),
          ],
        )
      ),
    );
  }

}