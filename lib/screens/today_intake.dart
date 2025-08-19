import 'package:flutter/material.dart';
import 'package:meal_app/screens/custom_fab.dart';
import 'package:meal_app/screens/macro_indicator.dart';
import 'package:meal_app/screens/product_card.dart';
import 'package:meal_app/screens/product_screen.dart';
import 'package:meal_app/classes/user.dart';

class TodayIntake extends StatefulWidget {
  TodayIntake({super.key, required this.user});
  User user;

  @override
  State<TodayIntake> createState() => _TodayIntakeState();
}

class _TodayIntakeState extends State<TodayIntake> {
  @override
  Widget build(BuildContext context) {
    print('=== TodayIntake Debug ===');
    print('Total calories for indicator: ${widget.user.totalCurrentCalories}');
    print('Calorie goal: ${widget.user.calorieGoal}');
    print('Protein total: ${widget.user.totalCurrentProtein}');
    print('Protein goal: ${widget.user.proteinGoal}');
    print('Carbs total: ${widget.user.totalCurrentCarbs}');
    print('Carbs goal: ${widget.user.carbsGoal}');
    print('========================');

    return Scaffold(
      floatingActionButton: CustomFab(isMyProduct: false,user: widget.user,onSave: () {
        setState(() {
          
        });
      },),
      appBar: AppBar(
        title: Text('Macro Buddy'),
        centerTitle: true,
        backgroundColor: Theme.of(context).brightness == Brightness.light
            ? Color(0xFF64B5F6)
            : const Color.fromARGB(255, 1, 48, 86),
        foregroundColor: Colors.white,
      ),
      body: ListView(children: [
        ...widget.user.todayIntake.map((product) {
          return InkWell(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ProductScreen(
                  product: product,
                  elevatedButtons: [
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        iconColor: Colors.white,
                      ),
                      onPressed: () {
                        widget.user.removeFromTodayIntake(product);
                        setState(() {});
                      },
                      icon: Icon(Icons.delete),
                      label: Text(
                        'Delete Product From Today\'s Intake',
                        style: TextStyle(height: 1, fontSize: 12),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            child: ProductCard(
              product: product,
              elevatedButton: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  iconColor: Colors.white,
                ),
                onPressed: () {
                  widget.user.removeFromTodayIntake(product);
                  Navigator.pop(context);
                  setState(() {});
                },
                icon: Icon(Icons.delete),
                label: Text(
                  'Delete Product From Today\'s intake',
                  style: TextStyle(height: 1, fontSize: 12),
                ),
              ),
            ),
          );
        }).toList(),
        SizedBox(
          height: 30,
        ),
        Text(
          'Today\'s total macro intake:',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        SizedBox(
          height: 30,
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: MacroIndicator(
                max: widget.user.calorieGoal,
                radius: 40,
                num: widget.user.totalCurrentCalories,
                color: Colors.red.shade700,
                icon: Icon(
                  Icons.local_fire_department,
                  color: Colors.red.shade700,
                  size: 25,
                ),
              ),
            ),
            Expanded(
              child: MacroIndicator(
                max: widget.user.proteinGoal,
                radius: 40,
                num: widget.user.totalCurrentProtein,
                color: Colors.blue.shade700,
                icon: Icon(
                  Icons.fitness_center,
                  color: Colors.blue.shade700,
                  size: 25,
                ),
              ),
            ),
            Expanded(
              child: MacroIndicator(
                  max: widget.user.carbsGoal,
                  radius: 40,
                  num: widget.user.totalCurrentCarbs,
                  color: Colors.orangeAccent.shade700,
                  icon: Icon(
                    Icons.breakfast_dining,
                    color: Colors.orangeAccent.shade700,
                    size: 25,
                  )),
            ),
          ],
        ),
      ]),
    );
  }
}
