import 'package:flutter/material.dart';
import 'package:meal_app/classes/product.dart';
import 'package:meal_app/screens/macro_indicator.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

class ProductCard extends StatelessWidget {
  Product product;
  ProductCard({super.key, required this.product, required this.elevatedButton});

  ElevatedButton elevatedButton;

  @override
  Widget build(BuildContext context) {
    String name =
        product.productName != '' ? product.productName : product.genericName;
    if (name == '') {
      name = product.brands;
    }
    if (name == '') {
      name = product.servingString;
    }
    return LayoutBuilder(
      builder: (context, constraints) => Card(
        color: Theme.of(context).brightness == Brightness.light
            ? Color(0xFF64B5F6)
            : const Color.fromARGB(255, 1, 39, 70),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                height: 80,
                child: SizedBox(
                  height: constraints.maxHeight * 0.35,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                            fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                      ),
                      if (product.labels != '') ...[
                        SizedBox(height: 4),
                        Expanded(
                          child: Text(
                            product.labels,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.white,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: MacroIndicator(max: 5000,
                      radius: 20,
                      num: product.nutriments.energy100g,
                      color: Colors.red.shade700,
                      icon: Icon(
                        Icons.local_fire_department,
                        color: Colors.red.shade700,
                        size: 17,
                      ),
                    ),
                  ),
                  Expanded(
                    child: MacroIndicator(max: 200,
                      radius: 20,
                      num: product.nutriments.proteins100g,
                      color: Colors.blue.shade700,
                      icon: Icon(
                        Icons.fitness_center,
                        color: Colors.blue.shade700,
                        size: 17,
                      ),
                    ),
                  ),
                  Expanded(
                    child: MacroIndicator(max: 1000,
                        radius: 20,
                        num: product.nutriments.carbohydrates100g,
                        color: Colors.orangeAccent.shade700,
                        icon: Icon(
                          Icons.breakfast_dining,
                          color: Colors.orangeAccent.shade700,
                          size: 17,
                        )),
                  ),
                ],
              ),
              SizedBox(width: double.infinity, child: elevatedButton),
            ],
          ),
        ),
      ),
    );
  }
}
