enum SelectType {
  undefined,
  elegant,
  sport,
  brave,
  kind,
  beauty,
  confident,
  honest,
  clever,
  creative,
  hopeful
}

class SelectModel {
  SelectType type = SelectType.undefined;
  String title = "";
  String logo = "";
  bool isSelected = false;

  SelectModel({required type, required this.title, required this.logo, this.isSelected = false});
}