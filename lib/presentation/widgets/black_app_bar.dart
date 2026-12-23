import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

PreferredSizeWidget blackAppBar({String? title, List<Widget>? actions}) {
  return AppBar(
    backgroundColor: Colors.black,
    foregroundColor: Colors.white,
    surfaceTintColor: Colors.black,
    systemOverlayStyle: SystemUiOverlayStyle.light,
    title: title == null ? null : Text(title),
    actions: actions,
  );
}