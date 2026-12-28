import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:nicename/pl/select/model/name_model.dart';
import 'package:nicename/generated/l10n.dart';
import 'package:nicename/pl/select/view/collectview.dart';
import 'package:nicename/pl/core/utils/toast_util.dart';
import 'package:nicename/pl/result/result.dart';
import '../core/utils/ad_helper.dart';
import 'model/select_model.dart';

class SelectPage extends StatefulWidget {
  const SelectPage({Key? key, this.navigationColor = Colors.blue, required this.type}) : super(key: key);
  final Color navigationColor;
  final int type;

  @override
  State<StatefulWidget> createState() => SelectPageState();
}

class SelectPageState extends State<SelectPage> {
  var buttonWidth = 250.0;
  var buttonHeight = 55.0;

  void onSelectCallback(List<SelectModel> selectModelArray) {
    selectArray = [];
    for (int index = 0; index < selectModelArray.length; index ++) {
      SelectModel model = selectModelArray[index];
      if (model.isSelected) {
        selectArray.add(index);
      }
    }
    debugPrint("selectArray->$selectArray");
  }
  List<int> selectArray = [];

  Future<String> _loadNameData(int type) async {
    String loadFileName = "name_woman";
    if(widget.type == 1) {
      loadFileName = "name_man";
    }

    String result = "";
    Locale myLocale = Localizations.localeOf(context);
    String currentLanguage = myLocale.languageCode;
    String? currentCountry = myLocale.countryCode;
    if (currentLanguage == "zh") {
      if (currentCountry == "TW" || currentCountry == "HK") {
        result = await DefaultAssetBundle.of(context).loadString("assets/data/" + loadFileName + "_zh_t.json");
      } else {
        result = await DefaultAssetBundle.of(context).loadString("assets/data/" + loadFileName + "_zh_s.json");
      }
    } else if (currentLanguage == "ja") {
      result = await DefaultAssetBundle.of(context).loadString("assets/data/" + loadFileName + "_ja.json");
    } else if (currentLanguage == "ko") {
      result = await DefaultAssetBundle.of(context).loadString("assets/data/" + loadFileName + "_ko.json");
    } else if (currentLanguage == "es") {
      result = await DefaultAssetBundle.of(context).loadString("assets/data/" + loadFileName + "_es.json");
    } else if (currentLanguage == "id") {
      result = await DefaultAssetBundle.of(context).loadString("assets/data/" + loadFileName + "_id.json");
    }  else {
      result = await DefaultAssetBundle.of(context).loadString("assets/data/" + loadFileName + "_zh_t.json");
    }

    return result;
  }

  BannerAd? _bannerAd;

  void _loadSelectBanner() {
    BannerAd(
      adUnitId: AdHelper.getSelectBannerAdsID(),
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
    _loadSelectBanner();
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
            title: Text(S.of(context).selectTitle),
            backgroundColor: widget.navigationColor,
            elevation: 0
        ),
        body: SafeArea(
          child: Stack(
              children: [
                Column(
                  children: <Widget>[
                    Text(
                      S.of(context).selectTipText,
                      style: const TextStyle(
                          fontSize: 20.0,
                          color: Colors.white
                      ),
                    ),
                    SelectCollectView(bgColor: widget.navigationColor, callback: (selectModelArray) => onSelectCallback(selectModelArray)),
                    Container(
                      height: 50,
                    ),
                    ButtonTheme(
                      minWidth: buttonWidth,
                      height: buttonHeight,
                      child: ElevatedButton(
                        style: ButtonStyle(
                          backgroundColor: MaterialStateProperty.resolveWith(
                                (states) {
                              return Colors.white;
                            },
                          ),
                          foregroundColor: MaterialStateProperty.resolveWith(
                                (states) {
                              return widget.navigationColor;
                            },
                          ),
                        ),
                        onPressed: () async {
                          // 条件判断
                          if (selectArray.length > 5 || selectArray.length < 2) {
                            ToastUtil.toast(S.of(context).selectNoEnoughTip);
                            return;
                          }

                          // 判断最佳名字算法
                          String data = await _loadNameData(widget.type);
                          List<dynamic> jsonResult = json.decode(data);
                          List<NameModel> resultAllArray = [];
                          List<NameModel> rightArray = [];

                          for(int i = 0; i < jsonResult.length; i++) {
                            Map<String, dynamic> item = jsonResult[i];
                            NameModel temModel = NameModel.fromJson(item);
                            resultAllArray.add(temModel);
                          }

                          var selectBinary = 0;

                          for(var item in selectArray) {
                            selectBinary = selectBinary | (1 << item);
                          }

                          for(NameModel model in resultAllArray) {
                            var modelBinary = 0;
                            for(int i = 0; i < model.character.length; i++) {
                              int item = model.character[i];
                              modelBinary = modelBinary | (1 << item);
                            }
                            model.binary = modelBinary;

                            int compareResult = modelBinary & selectBinary;
                            String compareBinaryString = compareResult.toRadixString(2);
                            compareBinaryString = compareBinaryString.replaceAll("0", "");
                            int compareLevel = compareBinaryString.length;
                            if(compareLevel > 1) {
                              NameModel newModel = NameModel(model.id, model.eName, model.sourceName, model.eOrigin, model.sourceOrigin, model.eMean, model.sourceMean, model.eFamous, model.character);
                              rightArray.add(newModel);
                            }
                          }

                          // 结果跳转判断
                          if(rightArray.isNotEmpty) {
                            ToastUtil.toast(S.of(context).selectThinking);
                            await Future.delayed(const Duration(milliseconds: 1000), (){
                              Navigator.push(context, MaterialPageRoute(builder: (_) {
                                return ResultPage(
                                  navigationColor: widget.navigationColor,
                                  type: widget.type,
                                  rightArray: rightArray,
                                  selectArray: selectArray,);
                              }));
                            });
                          } else {
                            ToastUtil.toast(S.of(context).selectErrorTip);
                          }
                        },
                        child: (
                            Center(
                              child:
                              Padding(
                                padding: EdgeInsets.only(top: 5, bottom: 5),
                                child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 0.0),
                                          child: Image.asset(
                                            widget.type==0?"assets/images/home/home_girl.png":"assets/images/home/home_boy.png",
                                            width: 40,
                                            height: 40,
                                          )
                                      ),
                                      Text(
                                        S.of(context).selectSubmit,
                                        style: const TextStyle(
                                          fontSize: 20.0,
                                        ),
                                      ),
                                    ]
                                ),
                              ),
                            )
                        ),
                      ),
                    ),
                  ],
                ),
                if (_bannerAd != null)
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: SizedBox(
                      width: _bannerAd!.size.width.toDouble(),
                      height: _bannerAd!.size.height.toDouble(),
                      child: AdWidget(ad: _bannerAd!),
                    ),
                  ),
              ],
            )
        )

    );
  }
}