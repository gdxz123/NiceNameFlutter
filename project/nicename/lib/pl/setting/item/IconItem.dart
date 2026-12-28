import 'package:flutter/material.dart';

enum SettingCellType {
  undefined,
  privateType,
  clearCache,
  appVersion
}

class IconItem {
  SettingCellType type = SettingCellType.undefined;
  String title = "";
  Icon icon = const Icon(Icons.add);
  bool needRow = false;
  IconItem(this.type, this.title, this.icon, this.needRow);
}