import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:islami_c17/core/app_colors.dart';
import 'package:islami_c17/core/cache_helper.dart';
import 'package:islami_c17/core/styles.dart';
import 'package:islami_c17/screens/home/home.dart';

class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});

  static const String routeName = "intro";

  @override
  Widget build(BuildContext context) {
    return IntroductionScreen(
      globalBackgroundColor: AppColors.black,

      pages: [
        PageViewModel(
          titleWidget:
          Text("Welcome To Islami App", style: AppStyles.titleStyle),
          body: "",
          image: Image.asset("assets/images/intro0.png"),
        ),
        PageViewModel(
          titleWidget:
          Text("Welcome To Islami App", style: AppStyles.titleStyle),
          bodyWidget: Text(
            "We Are Very Excited To Have You In Our Community",
            textAlign: TextAlign.center,
            style: AppStyles.bodyStyle,
          ),
          image: Image.asset("assets/images/intro1.png"),
        ),
        PageViewModel(
          titleWidget:
          Text("Reading the Quran", style: AppStyles.titleStyle),
          bodyWidget: Text(
            "Read, and your Lord is the Most Generous",
            textAlign: TextAlign.center,
            style: AppStyles.bodyStyle,
          ),
          image: Image.asset("assets/images/intro2.png"),
        ),
        PageViewModel(
          titleWidget: Text("Sebha", style: AppStyles.titleStyle),
          bodyWidget: Text(
            "Praise the name of your Lord, the Most High",
            textAlign: TextAlign.center,
            style: AppStyles.bodyStyle,
          ),
          image: Image.asset("assets/images/intro3.png"),
        ),
        PageViewModel(
          titleWidget:
          Text("Holy Quran Radio", style: AppStyles.titleStyle),
          bodyWidget: Text(
            "You can listen to the Holy Quran Radio easily",
            textAlign: TextAlign.center,
            style: AppStyles.bodyStyle,
          ),
          image: Image.asset("assets/images/intro4.png"),
        ),
      ],

      showSkipButton: true,
      skip: Text("Skip", style: AppStyles.bodyStyle),

      showBackButton: true,
      back: Text("Back", style: AppStyles.bodyStyle),

      next: Text("Next", style: AppStyles.bodyStyle),
      done: Text("Done", style: AppStyles.bodyStyle),

      onDone: () async {
        await CacheHelper.saveBool("introScreenFlag", true);
        Navigator.pushReplacementNamed(
            context, HomeScreen.routeName);
      },

      onSkip: () async {
        await CacheHelper.saveBool("introScreenFlag", true);
        Navigator.pushReplacementNamed(
            context, HomeScreen.routeName);
      },

      dotsDecorator: DotsDecorator(
        color: AppColors.grey,
        activeColor: AppColors.primary,
        activeSize: const Size(22, 7),
        activeShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),

      globalHeader: Image.asset("assets/images/islami_top.png"),
    );
  }
}