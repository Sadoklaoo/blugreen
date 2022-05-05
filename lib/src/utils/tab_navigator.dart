import 'package:flutter/material.dart';

class TabNavigatorRoutes {
  static const String root = '/';
  static const String detail = '/detail';
}

// ignore: use_key_in_widget_constructors
class TabNavigator extends StatelessWidget {
  late final GlobalKey<NavigatorState> navigatorKey;

  // void _push(BuildContext context, {int materialIndex: 500}) {
  //   var routeBuilders = _routeBuilders(context, materialIndex: materialIndex);
  //
  //   Navigator.push(
  //       context,
  //       MaterialPageRoute(
  //           builder: (context) =>
  //               routeBuilders[TabNavigatorRoutes.detail](context)));
  // }

  @override
  Widget build(BuildContext context) {
    throw UnimplementedError();
  }
}
