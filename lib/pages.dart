import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'pages/diem_danh.dart' show AttendantList;

export 'pages/diem_danh.dart' show AttendantList;

class AppModel {
  String route;
  Object? pageModel;

  AppModel({required this.route});
}

Route<dynamic> onGenerateRoute(RouteSettings rs) {
  String? routeName = rs.name;
  Object? routeParams = rs.arguments;
  print(routeName);
  return MaterialPageRoute(builder: (BuildContext context) {
    return AttendantList();
  });
}
