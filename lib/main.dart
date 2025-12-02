import 'package:flutter/material.dart';
import 'package:navigation_exp_450/detail_page.dart';
import 'package:navigation_exp_450/home_page.dart';
import 'package:navigation_exp_450/setting_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      initialRoute: "/",
      routes: {
        "/" : (_) => HomePage(),
        "/setting" : (_) => SettingPage(),
      },
    );
  }
}



