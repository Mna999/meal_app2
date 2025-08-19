import 'package:flutter/material.dart';
import 'package:meal_app/classes/product.dart';
import 'package:meal_app/screens/macro_indicator.dart';
import 'package:text_scroll/text_scroll.dart';

class ProductScreen extends StatelessWidget {
  ProductScreen(
      {super.key, required this.product, required this.elevatedButtons});
  Product product;
  List<ElevatedButton> elevatedButtons;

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
    return Scaffold(
      appBar: AppBar(
        title: Text('Macro Buddy'),
        centerTitle: true,
        backgroundColor: Theme.of(context).brightness == Brightness.light
            ? Color(0xFF64B5F6)
            : const Color.fromARGB(255, 1, 48, 86),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ListView(children: [
          LayoutBuilder(
            builder: (context, constraints) => Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                  color: Theme.of(context).brightness == Brightness.light
                      ? Color(0xFF64B5F6)
                      : const Color.fromARGB(255, 1, 39, 70),
                  borderRadius: BorderRadius.circular(20)),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Text(
                        name,
                        style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white),
                      ),
                    ),
                    SizedBox(
                      height: 12,
                    ),
                    if (product.imgUrl != '')
                      Center(
                        child: CircleAvatar(
                          radius: 110,
                          backgroundImage: NetworkImage(product.imgUrl),
                          backgroundColor: Colors.transparent,
                        ),
                      ),
                    if (product.ingredients != '') ...[
                      SizedBox(
                        height: 12,
                      ),
                      Text.rich(TextSpan(children: [
                        TextSpan(
                            text: 'Ingredients: ',
                            style: TextStyle(fontWeight: FontWeight.bold)),
                        TextSpan(text: '${product.ingredients}')
                      ])),
                    ],
                    if (product.brands != '') ...[
                      SizedBox(
                        height: 10,
                      ),
                      Text.rich(TextSpan(children: [
                        TextSpan(
                            text: 'Brands: ',
                            style: TextStyle(fontWeight: FontWeight.bold)),
                        TextSpan(text: '${product.brands}')
                      ]))
                    ],
                    if (product.labels != '') ...[
                      SizedBox(
                        height: 10,
                      ),
                      Text.rich(TextSpan(children: [
                        TextSpan(
                            text: 'Labels: ',
                            style: TextStyle(fontWeight: FontWeight.bold)),
                        TextSpan(text: '${product.labels}')
                      ])),
                      if (product.servingString != '') ...[
                        SizedBox(
                          height: 10,
                        ),
                        Text.rich(TextSpan(children: [
                          TextSpan(
                              text: 'Serving Size: ',
                              style: TextStyle(fontWeight: FontWeight.bold)),
                          TextSpan(text: '${product.servingString}')
                        ]))
                      ],
                      if (product.quantity != '') ...[
                        SizedBox(
                          height: 10,
                        ),
                        Text.rich(TextSpan(children: [
                          TextSpan(
                              text: 'Total Quantity: ',
                              style: TextStyle(fontWeight: FontWeight.bold)),
                          TextSpan(text: '${product.quantity}')
                        ]))
                      ],
                      SizedBox(
                        height: 20,
                      ),
                      // Replace the Column with nutrition rows with this fixed version:
                      Wrap(
                          alignment: WrapAlignment.center,
                          spacing: 10,
                          runSpacing: 15,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                // Main macros row (existing)
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    SizedBox(width: 5),
                                    _scrollLabel('Calories (kcal): ', context),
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
                                    SizedBox(width: 5),
                                    _scrollLabel('Protein (gm): ', context),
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
                                    SizedBox(width: 5),
                                    _scrollLabel(
                                        'Carbohydrates (gm): ', context),
                                    Expanded(
                                      child: MacroIndicator(max: 1000,
                                        radius: 20,
                                        num: product
                                            .nutriments.carbohydrates100g,
                                        color: Colors.orangeAccent.shade700,
                                        icon: Icon(
                                          Icons.breakfast_dining,
                                          color: Colors.orangeAccent.shade700,
                                          size: 17,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                                SizedBox(height: 8),

                                // Second row - Fats and Fiber
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    SizedBox(width: 5),
                                    _scrollLabel('Fats (gm): ', context),
                                    Expanded(
                                      child: MacroIndicator(max: 100,
                                        radius: 20,
                                        num: product.nutriments.fat100g,
                                        color: Colors.yellow.shade700,
                                        icon: Icon(
                                          Icons.water_drop,
                                          color: Colors.yellow.shade700,
                                          size: 17,
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 5),
                                    _scrollLabel(
                                        'Saturated Fats (gm): ', context),
                                    Expanded(
                                      child: MacroIndicator(max: 100,
                                        radius: 20,
                                        num:
                                            product.nutriments.saturatedFat100g,
                                        color: Colors.orange.shade800,
                                        icon: Icon(
                                          Icons.warning_amber_rounded,
                                          color: Colors.orange.shade800,
                                          size: 17,
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 5),
                                    _scrollLabel('Fibers (gm): ', context),
                                    Expanded(
                                      child: MacroIndicator(max: 100,
                                        radius: 20,
                                        num: product.nutriments.fiber100g,
                                        color: Colors.green.shade700,
                                        icon: Icon(
                                          Icons.grass,
                                          color: Colors.green.shade700,
                                          size: 17,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                                SizedBox(height: 8),

                                // Third row - Sugars, Salt, and empty space for alignment
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    SizedBox(width: 5),
                                    _scrollLabel('Sugar (gm): ', context),
                                    Expanded(
                                      child: MacroIndicator(max: 100,
                                        radius: 20,
                                        num: product.nutriments.sugars100g,
                                        color: Colors.pink.shade600,
                                        icon: Icon(
                                          Icons.cake,
                                          color: Colors.pink.shade600,
                                          size: 17,
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 5),
                                    _scrollLabel('Salt (gm): ', context),
                                    Expanded(
                                      child: MacroIndicator(max: 50,
                                        radius: 20,
                                        num: product.nutriments.salt100g,
                                        color: Colors.grey.shade700,
                                        icon: Icon(
                                          Icons.grain,
                                          color: Colors.grey.shade700,
                                          size: 17,
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 5),
                                    // Empty space to maintain alignment with rows above
                                    SizedBox(
                                      width: MediaQuery.of(context).size.width *
                                          0.07, // Same width as _scrollLabel
                                    ),
                                    Expanded(
                                      child:
                                          Container(), // Empty container to match the structure
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ])
                    ]
                  ]),
            ),
          ),
          SizedBox(
            height: 40,
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ...elevatedButtons.map(
                (e) => Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: MediaQuery.of(context).orientation ==
                                Orientation.portrait
                            ? 16
                            : 12,
                        vertical: 12),
                    child: e,
                  ),
                ),
              )
            ],
          )
        ]),
      ),
    );
  }

  Widget _scrollLabel(String text, context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.07,
      child: TextScroll(
        text,
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 10),
        velocity: const Velocity(pixelsPerSecond: Offset(8, 0)),
        intervalSpaces: 3,
        mode: TextScrollMode.endless,
        pauseBetween: Duration(seconds: 1),
      ),
    );
  }
}
