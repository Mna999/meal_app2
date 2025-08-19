class NutritionFacts {
  double energy100g;
  String energyUnit;
  double fat100g;
  double saturatedFat100g;
  double carbohydrates100g;
  double sugars100g;
  double proteins100g;
  double salt100g;
  double fiber100g;

  NutritionFacts(
      {required this.energy100g,
      required this.energyUnit,
      required this.fat100g,
      required this.saturatedFat100g,
      required this.carbohydrates100g,
      required this.proteins100g,
      required this.salt100g,
      required this.sugars100g,
      required this.fiber100g});

  factory NutritionFacts.fromJson(Map<String, dynamic> json) {
    double toDouble(dynamic value) {
      if (value == null) return 0;
      return double.tryParse(value.toString()) ?? 0;
    }

    return NutritionFacts(
      energy100g: toDouble(json["energy_100g"]),
      energyUnit: json["energy_unit"] ?? '',
      fat100g: toDouble(json["fat_100g"]),
      saturatedFat100g: toDouble(json["saturated-fat_100g"]),
      carbohydrates100g: toDouble(json["carbohydrates_100g"]),
      proteins100g: toDouble(json["proteins_100g"]),
      salt100g: toDouble(json["salt_100g"]),
      sugars100g: toDouble(json["sugars_100g"]),
      fiber100g: toDouble(json["fiber_100g"]),
    );
  }

  Map<String, dynamic> toJson() {
  return {
    'energy_100g': energy100g,
    'energy_unit': energyUnit,
    'fat_100g': fat100g,
    'saturated-fat_100g': saturatedFat100g,
    'carbohydrates_100g': carbohydrates100g,
    'proteins_100g': proteins100g,
    'salt_100g': salt100g,
    'sugars_100g': sugars100g,
    'fiber_100g': fiber100g,
  };
}


}
