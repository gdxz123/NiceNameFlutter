import 'package:flutter/material.dart';
import 'package:nicename/generated/l10n.dart';
import 'package:nicename/pl/select/model/select_model.dart';
import 'package:nicename/pl/core/utils/toast_util.dart';

class SelectCollectView extends StatefulWidget {
  const SelectCollectView({Key? key, required this.bgColor, this.callback}) :super(key: key);

  final Color bgColor;
  final callback;

  @override
  State<StatefulWidget> createState() => SelectCollectViewState();

}

class SelectCollectViewState extends State<SelectCollectView> {
  double buttonWidth = 55.0;
  double buttonHeight = 90.0;
  double fontSize = 13.0;

  Color selectColor = const Color.fromRGBO(128, 195, 255, 1);
  List<SelectModel> selectButtonArray = [
    SelectModel(type: SelectType.elegant, title: S.current.elegant, logo: "assets/images/select/elegant.png"),
    SelectModel(type: SelectType.sport, title: S.current.sport, logo: "assets/images/select/sport.png"),
    SelectModel(type: SelectType.brave, title: S.current.brave, logo: "assets/images/select/brave.png"),
    SelectModel(type: SelectType.kind, title: S.current.kind, logo: "assets/images/select/kind.png"),
    SelectModel(type: SelectType.beauty, title: S.current.beauty, logo: "assets/images/select/beauty.png"),
    SelectModel(type: SelectType.confident, title: S.current.confident, logo: "assets/images/select/confident.png"),
    SelectModel(type: SelectType.honest, title: S.current.honest, logo: "assets/images/select/honest.png"),
    SelectModel(type: SelectType.clever, title: S.current.clever, logo: "assets/images/select/clever.png"),
    SelectModel(type: SelectType.creative, title: S.current.creative, logo: "assets/images/select/creative.png"),
    SelectModel(type: SelectType.hopeful, title: S.current.hopeful, logo: "assets/images/select/optimisc.png"),
  ];

  int getSelectCount() {
    int result = 0;
    for (SelectModel model in selectButtonArray) {
      if (model.isSelected) {
        result ++;
      }
    }
    debugPrint("getSelectCount ->  $result");
    return result;
  }

  List<Widget> renderUIFromArray(int index) {
    List<Widget> list = [];
    int size = 4;
    if (index > (selectButtonArray.length * 1.0/size).ceil()) {
      // 超出范围直接返回空
      return list;
    }

    for (int i = index * size; i < index * size + size && i < selectButtonArray.length; i++) {
      SelectModel model = selectButtonArray[i];
      list.add(
          ButtonTheme(
            minWidth: buttonWidth,
            height: buttonHeight,
            child: ElevatedButton(
              style: ButtonStyle(
                backgroundColor: MaterialStateProperty.resolveWith(
                      (states) {
                        return model.isSelected? selectColor : widget.bgColor;
                  },
                ),
              ),
              onPressed:  () {
                if (!model.isSelected && getSelectCount() >= 5) {
                  ToastUtil.toast(S.of(context).selectMaxTip);
                } else {
                  setState(() {
                    model.isSelected = !model.isSelected;
                    widget.callback(selectButtonArray);
                  });
                }
              },
              child: Column(
                children: <Widget>[
                  Image.asset(
                    model.logo,
                    width: buttonWidth,
                    height: buttonWidth,
                  ),
                  Text(
                    model.title,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontSize: fontSize,
                        color: Colors.white
                    ),
                  )
                ],
              ),
            ),
          )
      );
    }
    if (list.length < size) {
      for (int tem = 0; tem <= size - list.length; tem++) {
        list.add(ButtonTheme(
          minWidth: buttonWidth,
          height: buttonHeight,
          child: ElevatedButton(
            style: ButtonStyle(
              backgroundColor: MaterialStateProperty.resolveWith(
                    (states) {
                  return widget.bgColor;
                },
              ),
            ),
            onPressed: () {  },
            child: Column(
              children: <Widget>[
                Image.asset(
                "assets/images/select/empty.png",
                width: buttonWidth,
                height: buttonWidth,
                )
              ],
            ),
          ),
        ));
      }
    }
    return list;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(2, 10, 0, 2),
      alignment: Alignment.topCenter,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: renderUIFromArray(0),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: renderUIFromArray(1),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: renderUIFromArray(2),
          )
        ],
      ),
    );
  }
}