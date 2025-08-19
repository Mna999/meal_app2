import 'package:flutter/material.dart';
import 'package:meal_app/classes/product.dart';
import 'package:meal_app/main.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:text_scroll/text_scroll.dart';

class MacroIndicator extends StatelessWidget {
  const MacroIndicator(
      {super.key,
      required this.num,
      required this.color,
      required this.icon,
      required this.radius,
      required this.max});

  final double num;
  final Color color;
  final Icon icon;
  final double radius;
  final double max;
  @override
  Widget build(BuildContext context) {
    return CircularPercentIndicator(
        animation: true,
        animateFromLastPercent: true,
        animationDuration: 2000,
        lineWidth: radius > 20 ? 8 : 3,
        radius: radius,
        center: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                height: radius > 20 ? 20 : 6,
              ),
              icon,
              Expanded(
                child: Text(
                  '${num.toStringAsFixed(0)}',
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: radius > 20
                          ? 13
                          : num.toStringAsFixed(0).length >= 5
                              ? 7
                              : 9,
                      height: 1,
                      fontWeight: FontWeight.bold,
                      color: themeManager.themeMode == ThemeMode.dark
                          ? Colors.white
                          : Colors.black),
                ),
              )
            ],
          ),
        ),
        progressColor: color,
        percent: num / max > 1 ? 1 : num / max);
  }
}
