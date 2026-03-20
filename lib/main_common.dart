import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:nested/nested.dart';
import './theme/lc_theme.dart';
import './ui/home/screen/home_screen.dart';

void mainCommon(List<SingleChildWidget> providers) {
  runApp(
    // MultiProvider(
    //   providers: providers,
      MaterialApp(
        debugShowCheckedModeBanner: false,
        home: MyApp()
        ),
    // ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: appTheme,
      home: Scaffold(
        body: Padding(
          padding: EdgeInsets.all(LcSpacings.m),
          child: HomeScreen(),
        )
      ),
    );
  }
}
