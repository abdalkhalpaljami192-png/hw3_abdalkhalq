import 'package:flutter/material.dart';
import 'package:hw_abdalkhalq/constants/routes_names.dart';
import 'package:hw_abdalkhalq/router.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: RoManager.navigatorKey,
      onGenerateRoute: RoManager.generateRoute,
      initialRoute: RouteNames.home,

      debugShowCheckedModeBanner: false,
    );
  }
}
