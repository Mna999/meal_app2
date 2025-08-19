import 'package:flutter/material.dart';
import 'package:another_flushbar/flushbar.dart';
import 'package:meal_app/classes/nutrition_facts.dart';
import 'package:meal_app/classes/product.dart';
import 'package:meal_app/classes/user.dart';

class CustomMealForm extends StatefulWidget {
  CustomMealForm(
      {super.key,
      required this.isMyProduct,
      required this.user,
      required this.onSave});
  bool isMyProduct;
  User user;
  VoidCallback onSave;

  @override
  State<CustomMealForm> createState() => _CustomMealFormState();
}

class _CustomMealFormState extends State<CustomMealForm> {
  GlobalKey<FormState> formKey = GlobalKey();

  // Required controllers
  TextEditingController nameController = TextEditingController();
  TextEditingController proteinController = TextEditingController();
  TextEditingController carbsController = TextEditingController();
  TextEditingController caloriesController = TextEditingController();
  TextEditingController servingSizeController = TextEditingController();

  // Optional controllers
  TextEditingController fatController = TextEditingController();
  TextEditingController saturatedFatController = TextEditingController();
  TextEditingController fiberController = TextEditingController();
  TextEditingController sugarController = TextEditingController();
  TextEditingController sodiumController = TextEditingController();
  TextEditingController energyUnitController =
      TextEditingController(text: 'kcal');
  TextEditingController brandsController = TextEditingController();
  TextEditingController quantityController = TextEditingController();
  TextEditingController ingredientsController = TextEditingController();
  TextEditingController tracesController = TextEditingController();
  TextEditingController labelsController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Set default energy unit to kcal
    energyUnitController.text = 'kcal';
  }

  @override
  void dispose() {
    nameController.dispose();
    proteinController.dispose();
    carbsController.dispose();
    caloriesController.dispose();
    servingSizeController.dispose();
    fatController.dispose();
    saturatedFatController.dispose();
    fiberController.dispose();
    sugarController.dispose();
    sodiumController.dispose();
    energyUnitController.dispose();
    brandsController.dispose();
    quantityController.dispose();
    ingredientsController.dispose();
    tracesController.dispose();
    labelsController.dispose();
    super.dispose();
  }

  Widget _buildFormField({
    required String label,
    required TextEditingController controller,
    required String hintText,
    bool isRequired = false,
    double? maxValue,
    String? unit,
    TextInputType keyboardType = TextInputType.number,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Padding(
              padding: const EdgeInsets.only(top: 15.0),
              child: Text(
                "$label${isRequired ? '*' : ''}:",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: isRequired ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
            ),
          ),
          SizedBox(width: 10),
          Expanded(
            child: TextFormField(
              autovalidateMode: AutovalidateMode.onUserInteraction,
              validator: (value) {
                if (isRequired) {
                  if (value == null || value.isEmpty) {
                    return 'This field is required';
                  }
                  if (label.contains('Name')) {
                    if (value.trim().isEmpty) {
                      return 'Please enter a valid name';
                    }
                    return null;
                  }
                }

                if (value != null &&
                    value.isNotEmpty &&
                    keyboardType == TextInputType.number) {
                  double? numValue = double.tryParse(value);
                  if (numValue == null) {
                    return 'Please enter a valid number';
                  }
                  if (numValue < 0) {
                    return 'Value cannot be negative';
                  }
                  if (maxValue != null && numValue > maxValue) {
                    return 'Value should be ≤ $maxValue${unit ?? ''}';
                  }
                }
                return null;
              },
              keyboardType: keyboardType,
              keyboardAppearance:
                  Theme.of(context).brightness == Brightness.light
                      ? Brightness.light
                      : Brightness.dark,
              controller: controller,
              decoration: InputDecoration(
                filled: Theme.of(context).brightness == Brightness.dark,
                hintText: hintText,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(
                    width: 2,
                    color: Theme.of(context).brightness == Brightness.light
                        ? Color(0xFF64B5F6)
                        : const Color.fromARGB(255, 1, 39, 70),
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(
                    width: 2,
                    color: Theme.of(context).brightness == Brightness.light
                        ? Color(0xFF64B5F6)
                        : const Color.fromARGB(255, 1, 39, 70),
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(
                    width: 2,
                    color: Theme.of(context).brightness == Brightness.light
                        ? Color(0xFF64B5F6)
                        : const Color.fromARGB(255, 1, 39, 70),
                  ),
                ),
                disabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(
                    width: 2,
                    color: Theme.of(context).brightness == Brightness.light
                        ? Color(0xFF64B5F6)
                        : const Color.fromARGB(255, 1, 39, 70),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEnergyUnitDropdown() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Padding(
              padding: const EdgeInsets.only(top: 15.0),
              child: Text(
                "Energy Unit:",
                style: TextStyle(fontSize: 16),
              ),
            ),
          ),
          SizedBox(width: 10),
          Expanded(
            child: DropdownButtonFormField<String>(
              value: energyUnitController.text,
              items: ['kcal', 'kJ']
                  .map((unit) => DropdownMenuItem(
                        value: unit,
                        child: Text(unit),
                      ))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  energyUnitController.text = value!;
                });
              },
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ),
        ],
      ),
    );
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
                      "Add Custom Meal",
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 15),

                    // Required fields
                    _buildFormField(
                      label: 'Name',
                      controller: nameController,
                      hintText: 'Enter meal name',
                      isRequired: true,
                      keyboardType: TextInputType.text,
                    ),

                    _buildFormField(
                      label: 'Brands',
                      controller: brandsController,
                      hintText: 'Enter brands - Optional',
                      keyboardType: TextInputType.text,
                    ),

                    _buildFormField(
                      label: 'Quantity',
                      controller: quantityController,
                      hintText: 'Enter quantity (e.g., 200g) - Optional',
                      keyboardType: TextInputType.text,
                    ),

                    _buildFormField(
                      label: 'Calories (per 100g)',
                      controller: caloriesController,
                      hintText: 'Enter calories (≤ 900)',
                      isRequired: true,
                      maxValue: 900,
                    ),

                    _buildEnergyUnitDropdown(),

                    _buildFormField(
                      label: 'Protein (per 100g)',
                      controller: proteinController,
                      hintText: 'Enter protein (≤ 100 g)',
                      isRequired: true,
                      maxValue: 100,
                      unit: ' g',
                    ),

                    _buildFormField(
                      label: 'Carbs (per 100g)',
                      controller: carbsController,
                      hintText: 'Enter carbs (≤ 100 g)',
                      isRequired: true,
                      maxValue: 100,
                      unit: ' g',
                    ),

                    _buildFormField(
                      label: 'Serving Size (g)',
                      controller: servingSizeController,
                      hintText: 'Enter serving size (≤ 1000 g)',
                      isRequired: true,
                      maxValue: 1000,
                      unit: ' g',
                    ),

                    // Optional nutrition fields
                    _buildFormField(
                      label: 'Fat (per 100g)',
                      controller: fatController,
                      hintText: 'Enter fat (≤ 100 g) - Optional',
                      maxValue: 100,
                      unit: ' g',
                    ),

                    _buildFormField(
                      label: 'Saturated Fat (per 100g)',
                      controller: saturatedFatController,
                      hintText: 'Enter saturated fat (≤ 100 g) - Optional',
                      maxValue: 100,
                      unit: ' g',
                    ),

                    _buildFormField(
                      label: 'Fiber (per 100g)',
                      controller: fiberController,
                      hintText: 'Enter fiber (≤ 50 g) - Optional',
                      maxValue: 50,
                      unit: ' g',
                    ),

                    _buildFormField(
                      label: 'Sugar (per 100g)',
                      controller: sugarController,
                      hintText: 'Enter sugar (≤ 100 g) - Optional',
                      maxValue: 100,
                      unit: ' g',
                    ),

                    _buildFormField(
                      label: 'Sodium (per 100g)',
                      controller: sodiumController,
                      hintText: 'Enter sodium (≤ 5000 mg) - Optional',
                      maxValue: 5000,
                      unit: ' mg',
                    ),

                    // Additional optional fields
                    _buildFormField(
                      label: 'Ingredients',
                      controller: ingredientsController,
                      hintText: 'Enter ingredients - Optional',
                      keyboardType: TextInputType.multiline,
                    ),

                    _buildFormField(
                      label: 'Traces',
                      controller: tracesController,
                      hintText: 'Enter traces - Optional',
                      keyboardType: TextInputType.text,
                    ),

                    _buildFormField(
                      label: 'Labels',
                      controller: labelsController,
                      hintText: 'Enter labels - Optional',
                      keyboardType: TextInputType.text,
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
                          iconColor: Colors.white,
                        ),
                        onPressed: () {
                          if (!formKey.currentState!.validate()) {
                            Flushbar(
                              message:
                                  "Please Fill The Required Fields Correctly",
                              duration: Duration(seconds: 2),
                            )..show(context);
                          } else {
                            // Process the form data here
                            Map<String, dynamic> mealData = {
                              'name': nameController.text.trim(),
                              'brands': brandsController.text.isNotEmpty
                                  ? brandsController.text
                                  : '',
                              'quantity': quantityController.text.isNotEmpty
                                  ? quantityController.text
                                  : '',
                              'calories': double.parse(caloriesController.text),
                              'energyUnit': energyUnitController.text,
                              'protein': double.parse(proteinController.text),
                              'carbs': double.parse(carbsController.text),
                              'servingSize':
                                  double.parse(servingSizeController.text),
                              'fat': fatController.text.isNotEmpty
                                  ? double.parse(fatController.text)
                                  : 0.0,
                              'saturatedFat': saturatedFatController
                                      .text.isNotEmpty
                                  ? double.parse(saturatedFatController.text)
                                  : 0.0,
                              'fiber': fiberController.text.isNotEmpty
                                  ? double.parse(fiberController.text)
                                  : 0.0,
                              'sugar': sugarController.text.isNotEmpty
                                  ? double.parse(sugarController.text)
                                  : 0.0,
                              'sodium': sodiumController.text.isNotEmpty
                                  ? double.parse(sodiumController.text)
                                  : 0.0,
                              'ingredients':
                                  ingredientsController.text.isNotEmpty
                                      ? ingredientsController.text
                                      : '',
                              'traces': tracesController.text.isNotEmpty
                                  ? tracesController.text
                                  : '',
                              'labels': labelsController.text.isNotEmpty
                                  ? labelsController.text
                                  : '',
                            };

                            NutritionFacts nutritionFacts = NutritionFacts(
                              energy100g: mealData['calories'] ?? 0.0,
                              energyUnit: mealData['energyUnit'] ?? 'kcal',
                              fat100g: mealData['fat'] ?? 0.0,
                              saturatedFat100g: mealData['saturatedFat'] ?? 0.0,
                              carbohydrates100g: mealData['carbs'] ?? 0.0,
                              sugars100g: mealData['sugar'] ?? 0.0,
                              proteins100g: mealData['protein'] ?? 0.0,
                              salt100g: (mealData['sodium'] ?? 0.0) / 2.5,
                              fiber100g: mealData['fiber'] ?? 0.0,
                            );

// Create Product from mealData
                            Product product = Product(
                              barCode: '',
                              productName: mealData['name'] ?? '',
                              brands: mealData['brands'] ?? '',
                              genericName: mealData['name'] ?? '',
                              imgUrl: '',
                              ingredients: mealData['ingredients'] ?? '',
                              labels: mealData['labels'] ?? '',
                              nutriments: nutritionFacts,
                              quantity: mealData['quantity'] ?? '',
                              servingSize: mealData['servingSize'] ?? 0.0,
                              servingString: '${mealData['servingSize'] ?? 0}g',
                              traces: mealData['traces'] ?? '',
                              isMine: true,
                            );
                            if (widget.isMyProduct) {
                              widget.user.addProductToUserRoutine(product);
                            } else {
                              widget.user.addToTodayIntake(product);
                            }
                            widget.onSave();
                            Navigator.pop(context, mealData);
                          }
                        },
                        icon: Icon(Icons.save),
                        label: Text(
                          'Save Meal',
                          style: TextStyle(height: 1, fontSize: 12),
                        ),
                      ),
                    ),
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
