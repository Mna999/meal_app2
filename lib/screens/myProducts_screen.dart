import 'package:flutter/material.dart';
import 'package:meal_app/classes/product.dart';
import 'package:meal_app/screens/custom_fab.dart';
import 'package:meal_app/screens/product_card.dart';
import 'package:meal_app/screens/product_screen.dart';
import 'package:meal_app/classes/user.dart';

class MyproductsScreen extends StatefulWidget {
  MyproductsScreen({super.key, required this.user});
  User user;

  @override
  State<MyproductsScreen> createState() => _MyproductsScreenState();
}

class _MyproductsScreenState extends State<MyproductsScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: CustomFab(
        isMyProduct: true,
        user: widget.user,
        onSave: () {
          setState(() {});
        },
      ),
      appBar: AppBar(
        title: Text('Macro Buddy'),
        centerTitle: true,
        backgroundColor: Theme.of(context).brightness == Brightness.light
            ? Color(0xFF64B5F6)
            : const Color.fromARGB(255, 1, 48, 86),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: widget.user.userProducts.isEmpty
            ? Padding(
                padding: const EdgeInsets.all(8.0),
                child: Center(
                    child: Text(
                  'Your Daily Routine Is Empty Press + To Add A Custom Meal',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontWeight: FontWeight.bold),
                )),
              )
            : GridView.builder(
                gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 300,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 0.7),
                itemCount: widget.user.userProducts.length,
                itemBuilder: (context, index) {
                  final product = widget.user.userProducts[index];
                  if (product.productName != '' ||
                      product.genericName != '' ||
                      product.brands != '')
                    return InkWell(
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ProductScreen(
                                product: product,
                                elevatedButtons: [
                                  ElevatedButton.icon(
                                    style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.red,
                                        foregroundColor: Colors.white,
                                        iconColor: Colors.white),
                                    onPressed: () {
                                      widget.user.removeProductFromUserRoutine(
                                          product);
                                      setState(() {});
                                    },
                                    icon: Icon(Icons.delete),
                                    label: Text(
                                      'Delete Product From Daily Routin',
                                      style: TextStyle(height: 1, fontSize: 12),
                                    ),
                                  ),
                                ],
                              ),
                            ));
                      },
                      child: ProductCard(
                        product: product,
                        elevatedButton: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red,
                              foregroundColor: Colors.white,
                              iconColor: Colors.white),
                          onPressed: () {
                            widget.user.removeProductFromUserRoutine(product);
                            setState(() {});
                          },
                          icon: Icon(Icons.delete),
                          label: Text(
                            'Delete Product From Daily Routin',
                            style: TextStyle(height: 1, fontSize: 12),
                          ),
                        ),
                      ),
                    );
                },
              ),
      ),
    );
  }
}
