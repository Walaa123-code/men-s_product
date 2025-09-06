import 'package:flutter/material.dart';
import 'package:product_mens/splash_screen.dart';

import 'features/home/data/data.dart';
import 'features/home/view/screen/home.dart';

void main() {
  getData();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: SplashScreen.routeName,
      routes: {
        SplashScreen.routeName:(context) => SplashScreen(),
        HomeScreen.routeName: (context) => HomeScreen(),
      },
    );
  }
}
