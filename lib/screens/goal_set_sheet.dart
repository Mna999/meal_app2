import 'package:another_flushbar/flushbar.dart';
import 'package:flutter/material.dart';
import 'package:meal_app/classes/user.dart';
import 'package:meal_app/main.dart';

class GoalSetSheet extends StatefulWidget {
  GoalSetSheet({super.key, required this.user});
  User user;

  @override
  State<GoalSetSheet> createState() => _GoalSetSheetState();
}

class _GoalSetSheetState extends State<GoalSetSheet> {
  TextEditingController calorieGoal = TextEditingController();
  TextEditingController proteinGoal = TextEditingController();
  TextEditingController carbGoal = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    calorieGoal.text = widget.user.calorieGoal.toString();
    proteinGoal.text = widget.user.proteinGoal.toString();
    carbGoal.text = widget.user.carbsGoal.toString();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => Container(
        width: double.infinity,
        child: Form(
          key: formKey,
          child: Padding(
            padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom),
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "Set Your Goals",
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 15),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 80, // Fixed width for all labels
                          child: Padding(
                            padding: const EdgeInsets.only(top: 15.0),
                            child: Text(
                              "Calories:",
                              style: TextStyle(fontSize: 16),
                            ),
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: TextFormField(
                            autovalidateMode:
                                AutovalidateMode.onUserInteraction,
                            validator: (value) {
                              if (value == null)
                                return 'please enter a valid number';
                              double? calories = double.tryParse(value);
                              if (value.isEmpty || calories == null)
                                return 'please enter a valid number';

                              if (calories <= 0 || calories > 5000) {
                                return 'value should be >0 and ≤ 5000';
                              }
                            },
                            keyboardType: TextInputType.number,
                            keyboardAppearance:
                                Theme.of(context).brightness == Brightness.light
                                    ? Brightness.light
                                    : Brightness.dark,
                            controller: calorieGoal,
                            decoration: InputDecoration(
                              filled: themeManager.themeMode == ThemeMode.dark
                                  ? true
                                  : false,
                              hintText: 'Enter Your Calorie Goal (≤ 5000 kcal)',
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(20),
                                  borderSide: BorderSide(
                                    width: 2,
                                    color: Theme.of(context).brightness ==
                                            Brightness.light
                                        ? Color(0xFF64B5F6)
                                        : const Color.fromARGB(255, 1, 39, 70),
                                  )),
                              enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(20),
                                  borderSide: BorderSide(
                                    width: 2,
                                    color: Theme.of(context).brightness ==
                                            Brightness.light
                                        ? Color(0xFF64B5F6)
                                        : const Color.fromARGB(255, 1, 39, 70),
                                  )),
                              focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(20),
                                  borderSide: BorderSide(
                                    width: 2,
                                    color: Theme.of(context).brightness ==
                                            Brightness.light
                                        ? Color(0xFF64B5F6)
                                        : const Color.fromARGB(255, 1, 39, 70),
                                  )),
                              disabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(20),
                                  borderSide: BorderSide(
                                    width: 2,
                                    color: Theme.of(context).brightness ==
                                            Brightness.light
                                        ? Color(0xFF64B5F6)
                                        : const Color.fromARGB(255, 1, 39, 70),
                                  )),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 15),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 80, // Same fixed width
                          child: Padding(
                            padding: const EdgeInsets.only(top: 15.0),
                            child: Text(
                              "Protein:",
                              style: TextStyle(fontSize: 16),
                            ),
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: TextFormField(
                            autovalidateMode:
                                AutovalidateMode.onUserInteraction,
                            validator: (value) {
                              if (value == null)
                                return 'please enter a valid number';
                              double? calories = double.tryParse(value);
                              if (value.isEmpty || calories == null)
                                return 'please enter a valid number';

                              if (calories <= 0 || calories > 200) {
                                return 'value should be >0 and ≤ 200';
                              }
                            },
                            keyboardType: TextInputType.number,
                            keyboardAppearance:
                                Theme.of(context).brightness == Brightness.light
                                    ? Brightness.light
                                    : Brightness.dark,
                            controller: proteinGoal,
                            decoration: InputDecoration(
                              filled: themeManager.themeMode == ThemeMode.dark
                                  ? true
                                  : false,
                              hintText: 'Enter Your Protein Goal (≤ 200 gm)',
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(20),
                                  borderSide: BorderSide(
                                    width: 2,
                                    color: Theme.of(context).brightness ==
                                            Brightness.light
                                        ? Color(0xFF64B5F6)
                                        : const Color.fromARGB(255, 1, 39, 70),
                                  )),
                              enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(20),
                                  borderSide: BorderSide(
                                    width: 2,
                                    color: Theme.of(context).brightness ==
                                            Brightness.light
                                        ? Color(0xFF64B5F6)
                                        : const Color.fromARGB(255, 1, 39, 70),
                                  )),
                              focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(20),
                                  borderSide: BorderSide(
                                    width: 2,
                                    color: Theme.of(context).brightness ==
                                            Brightness.light
                                        ? Color(0xFF64B5F6)
                                        : const Color.fromARGB(255, 1, 39, 70),
                                  )),
                              disabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(20),
                                  borderSide: BorderSide(
                                    width: 2,
                                    color: Theme.of(context).brightness ==
                                            Brightness.light
                                        ? Color(0xFF64B5F6)
                                        : const Color.fromARGB(255, 1, 39, 70),
                                  )),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 15),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 80, // Same fixed width
                          child: Padding(
                            padding: const EdgeInsets.only(top: 15.0),
                            child: Text(
                              "Carbs:",
                              style: TextStyle(fontSize: 16),
                            ),
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: TextFormField(
                            autovalidateMode:
                                AutovalidateMode.onUserInteraction,
                            validator: (value) {
                              if (value == null)
                                return 'please enter a valid number';
                              double? calories = double.tryParse(value);
                              if (value.isEmpty || calories == null)
                                return 'please enter a valid number';

                              if (calories <= 0 || calories > 1000) {
                                return 'value should be >0 and ≤ 1000';
                              }
                            },
                            keyboardType: TextInputType.number,
                            keyboardAppearance:
                                Theme.of(context).brightness == Brightness.light
                                    ? Brightness.light
                                    : Brightness.dark,
                            controller: carbGoal,
                            decoration: InputDecoration(
                              filled: themeManager.themeMode == ThemeMode.dark
                                  ? true
                                  : false,
                              hintText: 'Enter Your Carb Goal (≤ 1000 gm)',
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(20),
                                  borderSide: BorderSide(
                                    width: 2,
                                    color: Theme.of(context).brightness ==
                                            Brightness.light
                                        ? Color(0xFF64B5F6)
                                        : const Color.fromARGB(255, 1, 39, 70),
                                  )),
                              enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(20),
                                  borderSide: BorderSide(
                                    width: 2,
                                    color: Theme.of(context).brightness ==
                                            Brightness.light
                                        ? Color(0xFF64B5F6)
                                        : const Color.fromARGB(255, 1, 39, 70),
                                  )),
                              focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(20),
                                  borderSide: BorderSide(
                                    width: 2,
                                    color: Theme.of(context).brightness ==
                                            Brightness.light
                                        ? Color(0xFF64B5F6)
                                        : const Color.fromARGB(255, 1, 39, 70),
                                  )),
                              disabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(20),
                                  borderSide: BorderSide(
                                    width: 2,
                                    color: Theme.of(context).brightness ==
                                            Brightness.light
                                        ? Color(0xFF64B5F6)
                                        : const Color.fromARGB(255, 1, 39, 70),
                                  )),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 15),
                    SizedBox(
                      width: constraints.maxWidth / 3,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Theme.of(context).brightness ==
                                    Brightness.dark
                                ? Theme.of(context).colorScheme.primaryContainer
                                : Colors.blue,
                            foregroundColor: Colors.white,
                            iconColor: Colors.white),
                        onPressed: () {
                          if (!formKey.currentState!.validate()) {
                            Flushbar(
                              message: "Please Fill The Form Correctly",
                              duration: Duration(seconds: 2),
                            )..show(context);
                          } else {
                            widget.user.calorieGoal =
                                double.parse(calorieGoal.text);
                            widget.user.proteinGoal =
                                double.parse(proteinGoal.text);
                            widget.user.carbsGoal = double.parse(carbGoal.text);
                            setState(() {});
                            Navigator.pop(context);
                          }
                        },
                        icon: Icon(Icons.save),
                        label: Text(
                          'Save Goals',
                          style: TextStyle(height: 1, fontSize: 12),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
