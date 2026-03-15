import 'package:flutter/material.dart';

class AppNav {
  static final navKey = GlobalKey<NavigatorState>();
  static BuildContext? get ctx => navKey.currentContext;
}
