
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:nicename/generated/l10n.dart';

import 'package:nicename/pl/select/model/name_model.dart';

class ResultCell extends StatefulWidget {
  const ResultCell({Key? key, required this.nameModel}) : super(key: key);
  final NameModel nameModel;

  @override
  State<StatefulWidget> createState() => ResultCellState();
}

class ResultCellState extends State<ResultCell> {
  final FlutterTts tts = FlutterTts();
  var titleFontSize = 23.0;
  var subFontSize = 17.0;
  String enNameString(BuildContext context) {
    return widget.nameModel.eName;
  }

  String sourceNameString(BuildContext context) {
    return widget.nameModel.sourceName;
  }

  String meanString(BuildContext context) {
    return "${S.of(context).resultMean}: ${widget.nameModel.eMean}  ${widget.nameModel.sourceMean}";
  }

  String famousString(BuildContext context) {
    String eFamous = widget.nameModel.eFamous;
    if (eFamous.isEmpty) {
      return "";
    } else {
      return "${S.of(context).resultFamous}: ${widget.nameModel.eFamous}";
    }
  }

  void clickSoundAction() async {
    await tts.setLanguage("en-US");
    await tts.setPitch(1);
    List<String> splitArray = widget.nameModel.eName.split("/");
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
                  fontWeight: FontWeight.w900,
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
          padding: const EdgeInsets.only(top: 0.0, left: 0.0, right: 0.0, bottom: 10.0),
          child: Text(
            sourceNameString(context),
            style: TextStyle(
              fontSize: subFontSize,
            ),
          )
        ),
        Padding(
          padding: const EdgeInsets.only(top: 0.0, left: 0.0, right: 0.0, bottom: 9.0),
          child: Text(
            meanString(context),
            style: TextStyle(
            fontSize: subFontSize,
            ),
          ),
        ),
        // Text(
        //   "${S.of(context).resultOrigin}:  ${widget.eOrigin}",
        //   style: TextStyle(
        //     fontSize: widget.fontSize,
        //   ),
        // ),
        Text(
          famousString(context),
          style: TextStyle(
            fontSize: subFontSize,
          ),
        )
      ],
    );
  }

}