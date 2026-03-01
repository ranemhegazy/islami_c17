import 'dart:math';
import 'package:flutter/material.dart';

class SebhaTab extends StatefulWidget {
  const SebhaTab({super.key});

  @override
  State<SebhaTab> createState() => _SebhaTabState();
}

class _SebhaTabState extends State<SebhaTab> {
  int counter = 0;
  double rotation = 0;

  List<String> azkar = [
    "سبحان الله",
    "الحمد لله",
    "الله أكبر",
  ];

  int zekrIndex = 0;

  void onSebhaTap() {
    counter++;
    rotation += pi / 20;

    if (counter == 33) {
      counter = 0;
      zekrIndex++;
      if (zekrIndex >= azkar.length) {
        zekrIndex = 0;
      }
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Image.asset(
          "assets/images/sebha_bg.png",
          fit: BoxFit.cover,
          width: double.infinity,
          height: double.infinity,
        ),

        Container(color: Colors.black.withOpacity(.6)),

        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            const Text(
              "سَبِّحِ اسْمَ رَبِّكَ الْأَعْلَى",
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),

            const SizedBox(height: 40),

            GestureDetector(
              onTap: onSebhaTap,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Transform.rotate(
                    angle: rotation,
                    child: Image.asset(
                      "assets/images/sebha.png",
                      width: 260,
                    ),
                  ),
                  Column(
                    children: [
                      Text(
                        azkar[zekrIndex],
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "$counter",
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 26,
                            fontWeight: FontWeight.bold),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}