import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

import 'package:nicename/generated/l10n.dart';

import 'package:nicename/pl/book/model/book_model.dart';

class BookCell extends StatefulWidget {
  const BookCell({Key? key, required this.bookModel}) : super(key: key);
  final BookModel bookModel;

  @override
  State<StatefulWidget> createState() => BookCellState();
}

class BookCellState extends State<BookCell> {
  final FlutterTts tts = FlutterTts();
  var titleFontSize = 23.0;
  var subFontSize = 17.0;

  String enNameString(BuildContext context) {
    return widget.bookModel.eName;
  }

  String chNameString(BuildContext context) {
    Locale myLocale = Localizations.localeOf(context);
    String currentLanguage = myLocale.languageCode;
    String? currentCountry = myLocale.countryCode;
    if (currentLanguage == "zh" && (currentCountry == "TW" || currentCountry == "HK")) {
      return widget.bookModel.fName;
    } else if (currentLanguage == "zh") {
      return widget.bookModel.cName;
    } else {
      return widget.bookModel.eName;
    }
  }

  String meanString(BuildContext context) {
    Locale myLocale = Localizations.localeOf(context);
    String currentLanguage = myLocale.languageCode;
    String? currentCountry = myLocale.countryCode;
    if (currentLanguage == "zh" && (currentCountry == "TW" || currentCountry == "HK")) {
      String meanContent = widget.bookModel.fMean;
      if (meanContent.isNotEmpty) {
        return "${S
            .of(context)
            .resultMean}: ${widget.bookModel.eMean}  $meanContent";
      } else {
        return "";
      }
    } else if (currentLanguage == "zh") {
      String meanContent = widget.bookModel.cMean;
      if (meanContent.isNotEmpty) {
        return "${S
            .of(context)
            .resultMean}: ${widget.bookModel.eMean}  $meanContent";
      } else {
        return "";
      }
    } else {
      String meanContent = widget.bookModel.eMean;
      if (meanContent.isNotEmpty) {
        return "${S
            .of(context)
            .resultMean}:  $meanContent";
      } else {
        return "";
      }
    }
  }

  void clickSoundAction() async {
    await tts.setLanguage("en-US");
    await tts.setPitch(1);
    List<String> splitArray = widget.bookModel.eName.split("/");
    for (String name in splitArray) {
      await tts.speak(name);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Align(
          alignment: FractionalOffset.centerLeft,
          child: Row(
            children: [
              Text(
                enNameString(context),
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: titleFontSize,
                ),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.blue, backgroundColor: Colors.white, elevation: 0, // foreground
                ),
                onPressed: clickSoundAction,
                child: const Icon(Icons.volume_down_rounded),
              )
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 0.0, left: 0.0, right: 0.0, bottom: 9.0),
          child: Text(
            chNameString(context),
            style: TextStyle(
              fontSize: subFontSize,
            ),
          ),
        ),
        Text(
          meanString(context),
          style: TextStyle(
            fontSize: meanString(context).isNotEmpty?subFontSize:0,
          ),
        )
      ],
    );
  }
}
