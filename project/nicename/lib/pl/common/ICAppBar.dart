import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ICAppBar {
  static AppBar getBar(String title) {
    return AppBar(
      systemOverlayStyle: SystemUiOverlayStyle.dark,
      backgroundColor: const Color.fromRGBO(25, 101, 221, 1),
      title: Text(title),
    );
  }
}