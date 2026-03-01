import 'package:flutter/material.dart';
import 'package:islami_c17/core/cache_helper.dart';
import 'package:islami_c17/screens/home/home.dart';
import 'package:islami_c17/screens/splash/intro_screen.dart';
import 'package:islami_c17/screens/splash/splash_screen.dart';
import 'package:islami_c17/screens/sura_details/sura_details.dart';
import 'package:islami_c17/screens/hadeth_details/hadeth_details.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await CacheHelper.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      /// أول شاشة
      initialRoute: SplashScreen.routeName,

      /// كل الشاشات
      routes: {
        SplashScreen.routeName: (_) => const SplashScreen(),
        IntroScreen.routeName: (_) => const IntroScreen(),
        HomeScreen.routeName: (_) => HomeScreen(),
        SuraDetailsScreen.routeName: (_) => SuraDetailsScreen(),
        HadethDetailsScreen.routeName: (_) => HadethDetailsScreen(),
      },
    );
  }
}