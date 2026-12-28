import 'dart:convert';
import 'package:cupertino_table_view/cupertino_table_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_toggle_tab/flutter_toggle_tab.dart';
import 'package:nicename/generated/l10n.dart';
import 'package:nicename/pl/book/view/book_cell.dart';
import 'model/book_model.dart';

class BookPage extends StatefulWidget {
  final Color navigationColor;
  const BookPage({Key? key, this.navigationColor = Colors.blue}) : super(key: key);
  @override
  State<StatefulWidget> createState() => BookPageState();
}

class BookPageState extends State<BookPage> {
  late CupertinoTableViewDelegate tableViewDelegate;
  int numberOfSections = 1;

  var curSelectedIndex= 0;
  List<BookModel> bookAllArray = [];

  BookModel getModel(int row) {
    if(row < bookAllArray.length) {
      return bookAllArray[row];
    } else {
      return BookModel("", "", "", "", "", "");
    }
  }

  void updateBookNameArray() async {
    List<BookModel> temArray = [];
    String dataContent = "";
    if (curSelectedIndex == 0) {
      dataContent = await DefaultAssetBundle.of(context).loadString("assets/data/allName/name_man_all.json");
    } else {
      dataContent = await DefaultAssetBundle.of(context).loadString("assets/data/allName/name_female_all.json");
    }
    List<dynamic> jsonResult = json.decode(dataContent);
    for(int i = 0; i < jsonResult.length; i++) {
      Map<String, dynamic> item = jsonResult[i];
      BookModel temModel = BookModel.fromJson(item);
      temArray.add(temModel);
    }
    setState(() {
      bookAllArray = temArray;
    });
  }
  /// 创建delegate
  CupertinoTableViewDelegate generateDelegate() {
    return CupertinoTableViewDelegate(
      numberOfSectionsInTableView: () => numberOfSections,
      numberOfRowsInSection: (section) => bookAllArray.length,
      cellForRowAtIndexPath: (context, indexPath) {
        BookModel model = getModel(indexPath.row);
        BookCell cellData =  BookCell(bookModel: model);
        return Container(
          color: Colors.white,
          padding: const EdgeInsets.all(15.0),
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

  @override
  void initState() {
    super.initState();
    tableViewDelegate = generateDelegate();
    updateBookNameArray();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: widget.navigationColor,
      appBar: AppBar(
        title: Text(S.of(context).bookTitle),
        backgroundColor: widget.navigationColor,
        elevation: 0,
      ),
      body: Container(
        alignment: Alignment.center,
        child: Column(
          children: [
            FlutterToggleTab(
              width: 60,
              height: 38,
              borderRadius: 15,
              selectedIndex: curSelectedIndex,
              selectedTextStyle: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w600),
              unSelectedTextStyle: const TextStyle(
                  color: Colors.grey,
                  fontSize: 14,
                  fontWeight: FontWeight.w400),
              labels: [S.of(context).bookMan, S.of(context).bookFemale],
              selectedLabelIndex: (index) {
                setState(() {
                  curSelectedIndex = index;
                  updateBookNameArray();
                });
              },
            ),

            Expanded(
              child:
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: CupertinoTableView(
                  delegate: tableViewDelegate,
                  backgroundColor: Colors.black12,
                )
              ),
            )

          ],
        ),
      ),
    );
  }
}