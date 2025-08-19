import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:meal_app/classes/product.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class User {
  double calorieGoal;
  double totalCurrentCalories = 0;
  double proteinGoal;
  double totalCurrentProtein = 0;
  double carbsGoal;
  double totalCurrentCarbs = 0;

  List<Product> products = [];
  List<Product> userProducts = [];
  List<Product> todayIntake = [];
  DateTime currentDate;
  ThemeMode themeMode = ThemeMode.dark;
  bool isDark = true;
  int index = 0;

  User(
      {required this.calorieGoal,
      required this.carbsGoal,
      required this.proteinGoal,
      required this.currentDate});

  String? errorMessage;

  Future<void> loadUserData() async {
    userProducts = [];
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    calorieGoal = sharedPreferences.getDouble('calorieGoal') ?? 5000;

    proteinGoal = sharedPreferences.getDouble('proteinGoal') ?? 200;

    carbsGoal = sharedPreferences.getDouble('carbsGoal') ?? 1000;
    isDark = sharedPreferences.getBool('isDark') ?? true;

    print('=== Loading User Data ===');
    print('Loaded calorieGoal: $calorieGoal');
    print('Loaded proteinGoal: $proteinGoal');
    print('Loaded carbsGoal: $carbsGoal');

    currentDate =
        DateTime.tryParse(sharedPreferences.getString('date') ?? '') ??
            DateTime.now();
    var jsonUserList = sharedPreferences.getStringList('userProducts') ?? [];
    var intakeUserList = sharedPreferences.getStringList('todayIntake') ?? [];
    DateTime now = DateTime(
        DateTime.now().year, DateTime.now().month, DateTime.now().year);
    int missedCycles = DateTime.now().difference(currentDate).inDays;
    if (missedCycles > 0) {
      totalCurrentCalories = 0;
      totalCurrentCarbs = 0;
      totalCurrentProtein = 0;

      currentDate = DateTime.now();
    } else {
      for (var jsonProduct in intakeUserList) {
        Map<String, dynamic> productMap = jsonDecode(jsonProduct);
        Product product = Product.fromJson(productMap, true);
        todayIntake.add(product);
      }
    }
    for (var jsonProduct in jsonUserList) {
      Map<String, dynamic> productMap = jsonDecode(jsonProduct);
      Product product = Product.fromJson(productMap, true);
      userProducts.add(product);
    }
    _calcMacrosGoals();
  }

  Future<void> saveUserData() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    print('=== Saving User Data ===');
    print('Saving calorieGoal: $calorieGoal');
    print('Saving proteinGoal: $proteinGoal');
    print('Saving carbsGoal: $carbsGoal');
    sharedPreferences.setDouble('calorieGoal', calorieGoal);

    sharedPreferences.setDouble('proteinGoal', proteinGoal);

    sharedPreferences.setDouble('carbsGoal', carbsGoal);

    sharedPreferences.setBool('isDark', isDark);

    sharedPreferences.setString('date', currentDate.toIso8601String());
    List<String> userProductsJson = [];
    List<String> intakeJson = [];
    for (var product in userProducts) {
      Map jsonMap = product.toJson();
      userProductsJson.add(jsonEncode(jsonMap));
    }
    for (var product in todayIntake) {
      Map jsonMapIntake = product.toJson();
      intakeJson.add(jsonEncode(jsonMapIntake));
    }
    sharedPreferences.setStringList('userProducts', userProductsJson);
    sharedPreferences.setStringList('todayIntake', intakeJson);
  }

  Future<void> getData() async {
    int pageSize = 20;
    int maxPages = 200000;
    try {
      if (index >= maxPages) return;

      Set<String> userProductCodes = userProducts.map((e) => e.barCode).toSet();

      final url =
          'https://world.openfoodfacts.org/cgi/search.pl?action=process&json=1&page=$index&page_size=$pageSize';
      final res = await http.get(Uri.parse(url));

      if (res.statusCode == 200) {
        final json = jsonDecode(res.body);
        final jsonProducts = json['products'] ?? [];

        for (var product in jsonProducts) {
          if (!userProductCodes.contains(product['code'])) {
            Product newProduct = Product.fromJson(product, false);

            // Check for absurd numbers and skip if found
            if (!_hasAbsurdNumbers(newProduct)) {
              products.add(newProduct);
            }
            // If numbers are absurd, simply don't add to the list
          }
        }

        index++;
      } else {
        errorMessage = 'Failed to load: ${res.statusCode}';
      }

      errorMessage = null;
    } catch (e) {
      errorMessage = 'Error: ${e.toString()}';
    }
    print(products.length);
  }

  bool _hasAbsurdNumbers(Product product) {
    return product.nutriments.energy100g > 5000 ||
        product.nutriments.proteins100g > 200 ||
        product.nutriments.carbohydrates100g > 1000 ||
        product.nutriments.fat100g > 100 ||
        product.nutriments.saturatedFat100g > 100 ||
        product.nutriments.fiber100g > 100 ||
        product.nutriments.sugars100g > 100 ||
        product.nutriments.salt100g > 50;
  }

  void addProductToUserRoutine(Product product) {
    product.isMine = true;
    userProducts.add(product);
    _calcMacrosGoals();
    saveUserData();
  }

  void removeProductFromUserRoutine(Product product) {
    product.isMine = false;
    userProducts.remove(product);
    _calcMacrosGoals();
    saveUserData();
  }

  void _calcMacrosGoals() {
    totalCurrentCalories = 0;
    totalCurrentProtein = 0;
    totalCurrentCarbs = 0;

    print('=== Debug _calcMacrosGoals ===');
    print('userProducts length: ${userProducts.length}');
    print('todayIntake length: ${todayIntake.length}');

    for (var product in userProducts) {
      print(
          'UserProduct: ${product.productName} - Calories: ${product.nutriments.energy100g}');
      totalCurrentCalories += product.nutriments.energy100g;
      totalCurrentCarbs += product.nutriments.carbohydrates100g;
      totalCurrentProtein += product.nutriments.proteins100g;
    }

    for (var product in todayIntake) {
      print(
          'TodayIntake: ${product.productName} - Calories: ${product.nutriments.energy100g}');
      totalCurrentCalories += product.nutriments.energy100g;
      totalCurrentCarbs += product.nutriments.carbohydrates100g;
      totalCurrentProtein += product.nutriments.proteins100g;
    }

    print(
        'Final totals - Calories: $totalCurrentCalories, Protein: $totalCurrentProtein, Carbs: $totalCurrentCarbs');
    print('=========================');
  }

  void addToTodayIntake(Product product) {
    todayIntake.add(product);
    _calcMacrosGoals();
    saveUserData();
  }

  void removeFromTodayIntake(Product product) {
    todayIntake.remove(product);
    _calcMacrosGoals();
    saveUserData();
  }

  Product? searchByBarCode(String barCode) {
    for (var product in products) {
      if (product.barCode == barCode) return product;
    }
    return null;
  }

  List<Product> searchByName(String productName) {
    List<Product> results = [];
    for (var product in products) {
      if (product.productName
              .toLowerCase()
              .contains(productName.toLowerCase()) ||
          product.genericName
              .toLowerCase()
              .contains(productName.toLowerCase())) {
        results.add(product);
      }
    }
    return results;
  }

  bool isInMyProducts(Product product) {
    for (var productInList in userProducts) {
      if (productInList.barCode == product.barCode) return true;
    }
    return false;
  }

  bool isInMyDaily(Product product) {
    for (var productInList in todayIntake) {
      if (productInList.barCode == product.barCode) return true;
    }
    return false;
  }
}
