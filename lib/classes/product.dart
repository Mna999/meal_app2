import 'package:flutter/material.dart';
import 'package:meal_app/classes/nutrition_facts.dart';

class Product {
  String barCode;
  String productName;
  String genericName;
  String brands;
  String quantity;
  double servingSize;
  String servingString;
  NutritionFacts nutriments;
  String ingredients;
  String traces;
  String labels;
  String imgUrl;
  bool isMine;

  Product({
    required this.barCode,
    required this.productName,
    required this.brands,
    required this.genericName,
    required this.imgUrl,
    required this.ingredients,
    required this.labels,
    required this.nutriments,
    required this.quantity,
    required this.servingSize,
    required this.servingString,
    required this.traces,
    required this.isMine,
  }) {
    if (!isMine) {
      servingSize = _convertServingSize();
      _convertCalories();
      _calcServingMacros();
    }
  }

  factory Product.fromJson(Map<String, dynamic> json, bool isMine) {
    return Product(
      barCode: json['code'] ?? '',
      productName: json['product_name'] ?? '',
      genericName: json['generic_name'] ?? '',
      brands: json['brands'] ?? '',
      quantity: json['quantity'] ?? '',
      servingSize: double.tryParse(
              json['serving_size']?.toString().replaceAll('g', '') ?? '') ??
          0,
      servingString: json['serving_size'] ?? '',
      nutriments: NutritionFacts.fromJson(json['nutriments'] ?? {}),
      ingredients: json['ingredients_text'] ?? '',
      traces: json['traces'] ?? '',
      labels: json['labels'] ?? '',
      imgUrl: json['image_url'] ?? '',
      isMine: isMine,
    );
  }

  void _calcServingMacros() {
    // Only calculate if we have a valid serving size
    if (servingSize > 0) {
      // Convert from per-100g to per-serving
      // Formula: (value_per_100g * serving_size_in_grams) / 100

      nutriments.carbohydrates100g =
          (nutriments.carbohydrates100g * servingSize) / 100;

      nutriments.fat100g = (nutriments.fat100g * servingSize) / 100;

      nutriments.fiber100g = (nutriments.fiber100g * servingSize) / 100;

      nutriments.proteins100g = (nutriments.proteins100g * servingSize) / 100;

      nutriments.salt100g = (nutriments.salt100g * servingSize) / 100;

      nutriments.saturatedFat100g =
          (nutriments.saturatedFat100g * servingSize) / 100;

      nutriments.sugars100g = (nutriments.sugars100g * servingSize) / 100;

      // Also convert energy to per-serving
      nutriments.energy100g = (nutriments.energy100g * servingSize) / 100;
    }
  }

  void _convertCalories() {
    // Convert from kJ to kcal if needed
    if (nutriments.energyUnit.toLowerCase() == 'kj') {
      nutriments.energy100g /= 4.184;
      nutriments.energyUnit = 'kcal';
    }
  }

  double _convertServingSize() {
    double parsedServingSize = _parseQuantityString(servingString);

    if (parsedServingSize == 0) {
      parsedServingSize = _parseQuantityString(quantity);
    }

    return parsedServingSize;
  }

  double _parseQuantityString(String quantityStr) {
    if (quantityStr.isEmpty) return 0;

    String cleaned = quantityStr
        .toLowerCase()
        .replaceAll(RegExp(r'[^0-9.,a-z]'), '')
        .replaceAll(',', '.');

    String numericPart = cleaned.replaceAll(RegExp(r'[a-z]'), '');
    double? value = double.tryParse(numericPart);

    if (value == null || value == 0) return 0;

    // Convert all units to grams
    if (cleaned.contains(RegExp(r'(^|[^a-z])kg'))) {
      return value * 1000;
    } else if (cleaned.contains(RegExp(r'(^|[^a-z])g'))) {
      return value;
    } else if (cleaned.contains(RegExp(r'(^|[^a-z])ml'))) {
      return value; // Assume 1ml ≈ 1g for most food products
    } else if (cleaned.contains(RegExp(r'(^|[^a-z])cl'))) {
      return value * 10;
    } else if (cleaned.contains(RegExp(r'(^|[^a-z])l'))) {
      return value * 1000;
    }

    // If no unit specified, assume grams
    return value;
  }

  // Helper method to get per-100g values (useful for comparisons)
  NutritionFacts getPer100gNutrition() {
    if (isMine || servingSize <= 0) {
      return nutriments;
    }

    // Convert back to per-100g if this is a serving-based product
    NutritionFacts per100g = NutritionFacts(
      energy100g: (nutriments.energy100g * 100) / servingSize,
      energyUnit: nutriments.energyUnit,
      carbohydrates100g: (nutriments.carbohydrates100g * 100) / servingSize,
      fat100g: (nutriments.fat100g * 100) / servingSize,
      fiber100g: (nutriments.fiber100g * 100) / servingSize,
      proteins100g: (nutriments.proteins100g * 100) / servingSize,
      salt100g: (nutriments.salt100g * 100) / servingSize,
      saturatedFat100g: (nutriments.saturatedFat100g * 100) / servingSize,
      sugars100g: (nutriments.sugars100g * 100) / servingSize,
    );

    return per100g;
  }

  Map<String, dynamic> toJson() {
    return {
      'code': barCode,
      'product_name': productName,
      'generic_name': genericName,
      'brands': brands,
      'quantity': quantity,
      'serving_size': servingString,
      'ingredients_text': ingredients,
      'traces': traces,
      'labels': labels,
      'image_url': imgUrl,
      'nutriments': nutriments.toJson(),
    };
  }
}
