import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:meal_app/classes/product.dart';
import 'package:meal_app/screens/goal_set_sheet.dart';
import 'package:meal_app/screens/myProducts_screen.dart';
import 'package:meal_app/screens/product_card.dart';
import 'package:meal_app/screens/product_screen.dart';
import 'package:meal_app/screens/theme_manager.dart';
import 'package:meal_app/screens/today_intake.dart';
import 'package:meal_app/classes/user.dart';
import 'package:meal_app/main.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late User user;
  bool isLoading = true;
  bool isLoadingMore = false;
  List<Product> searchResults = [];
  late ScrollController scrollController;
  bool _isSearchVisable = true;
  List<Product> bufferUp = [];
  List<Product> bufferDown = [];
  bool _isFABVisable = false;
  ThemeMode newMode = ThemeMode.dark;

  @override
  @override
  void initState() {
    super.initState();
    user = User(
      calorieGoal: 5000,
      carbsGoal: 1000,
      proteinGoal: 200,
      currentDate: DateTime(
          DateTime.now().year, DateTime.now().month, DateTime.now().day),
    );

    _loadData();
  }

  Future<void> _loadData() async {
    await user.loadUserData();
    newMode = user.isDark ? ThemeMode.dark : ThemeMode.light;
    themeManager.setThemeMode(newMode);
    setState(() {});
    await user.getData();
    user.index++;

    await user.saveUserData();

    setState(() => isLoading = false);

    scrollController = ScrollController()..addListener(_onScroll);
  }

  void _onScroll() async {
    final position = scrollController.position;

    // --- Load more logic ---
    if (position.pixels >= position.maxScrollExtent - 100 && !isLoadingMore) {
      setState(() => isLoadingMore = true);

      await user.getData(); // Load new data

      // Update UI to show new data AND hide loading indicator
      setState(() => isLoadingMore = false);
    }

    // --- Show/hide FAB ---
    final shouldShowFAB = position.pixels >= position.minScrollExtent + 100;
    if (shouldShowFAB != _isFABVisable) {
      setState(() => _isFABVisable = shouldShowFAB);
    }

    // --- Show/hide search bar ---
    final shouldShowSearch = position.pixels < position.minScrollExtent + 100;
    if (shouldShowSearch != _isSearchVisable) {
      setState(() => _isSearchVisable = shouldShowSearch);
    }
  }

  @override
  void dispose() {
    scrollController.removeListener(_onScroll);
    scrollController.dispose();
    super.dispose();
  }

  Widget _buildDrawer(BuildContext context, VoidCallback onChanged) {
    return SafeArea(
      child: Drawer(
        child: ListView(
          padding: EdgeInsets.only(left: 12, top: 30),
          children: [
            Text(
              'Options',
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            ListTile(
              title: Text('My Products'),
              subtitle: Text('Go to my products'),
              trailing: Icon(Icons.arrow_forward_ios_sharp),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => MyproductsScreen(user: user),
                  ),
                );
              },
            ),
            ListTile(
              title: Text('Today\'s Intake'),
              subtitle: Text(
                  'Go to today\'s intake (doesn\'t include the daily routine products)'),
              trailing: Icon(Icons.arrow_forward_ios_sharp),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => TodayIntake(user: user),
                  ),
                );
              },
            ),
            ListTile(
              title: Text('Set Goals'),
              subtitle: Text('Set Macro Daily Goals'),
              trailing: Icon(Icons.arrow_forward_ios_sharp),
              onTap: () {
                showModalBottomSheet(
                  isScrollControlled: true,
                  context: context,
                  builder: (context) => GoalSetSheet(
                    user: user,
                  ),
                );
              },
            ),
            ListTile(
              title: Text('Dark Mode'),
              trailing: Transform.scale(
                scale: 0.7,
                child: Switch(
                  value: themeManager.themeMode == ThemeMode.dark,
                  onChanged: (value) {
                    newMode = value ? ThemeMode.dark : ThemeMode.light;
                    user.isDark = !user.isDark;
                    themeManager.setThemeMode(newMode);
                    user.themeMode = newMode;
                    user.saveUserData();
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<ElevatedButton> _getTheAppropriateButtons(Product product) {
    if (user.isInMyProducts(product)) {
      return [
        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
              iconColor: Colors.white),
          onPressed: () {
            user.removeProductFromUserRoutine(product);
            user.products.add(product);
            setState(() {});
          },
          icon: Icon(Icons.delete),
          label: Text(
            'Delete Product From Daily Routin',
            style: TextStyle(height: 1, fontSize: 12),
          ),
        )
      ];
    } else if (user.isInMyDaily(product)) {
      return [
        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
            iconColor: Colors.white,
          ),
          onPressed: () {
            user.removeFromTodayIntake(product);
            user.products.add(product);
            setState(() {});
          },
          icon: Icon(Icons.delete),
          label: Text(
            'Delete Product From Today\'s Intake',
            style: TextStyle(height: 1, fontSize: 12),
          ),
        )
      ];
    } else {
      return [
        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).brightness == Brightness.dark
                  ? Theme.of(context).colorScheme.primaryContainer
                  : Colors.blue,
              foregroundColor: Colors.white,
              iconColor: Colors.white),
          onPressed: () {
            user.addProductToUserRoutine(product);
            user.products.remove(product);
            setState(() {});
            Navigator.pop(context);
          },
          icon: Icon(Icons.add),
          label: SizedBox(
            child: Text(
              'Add product to daily routine',
              style: TextStyle(height: 1, fontSize: 12),
              textAlign: TextAlign.start,
            ),
          ),
        ),
        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).brightness == Brightness.dark
                  ? Theme.of(context).colorScheme.primaryContainer
                  : Colors.blue,
              foregroundColor: Colors.white,
              iconColor: Colors.white),
          onPressed: () {
            user.addToTodayIntake(product);
            user.products.remove(product);

            setState(() {});
            Navigator.pop(context);
          },
          icon: Icon(Icons.add),
          label: SizedBox(
            child: Text(
              'Add product to today\'s intake',
              style: TextStyle(height: 1, fontSize: 12),
              textAlign: TextAlign.start,
            ),
          ),
        ),
      ];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: _isFABVisable
          ? FloatingActionButton(
              onPressed: () {
                scrollController.jumpTo(scrollController.initialScrollOffset);
              },
              child: Icon(Icons.arrow_upward),
            )
          : null,
      drawer: _buildDrawer(
        context,
        () {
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
      body: isLoading
          ? Center(
              child: CircularProgressIndicator(
              color: Theme.of(context).brightness == Brightness.light
                  ? Color(0xFF64B5F6)
                  : const Color.fromARGB(255, 1, 39, 70),
            ))
          :
          // Products Grid
          RefreshIndicator(
              onRefresh: () async {
                user.products.shuffle();
                setState(() {});
              },
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: _isSearchVisable
                          ? SearchAnchor.bar(
                              barHintText: 'Search products...',
                              suggestionsBuilder: (context, controller) {
                                List<Product> products =
                                    user.searchByName(controller.text);
                                return [
                                  ...products
                                      .map(
                                        (e) => ListTile(
                                          trailing: Icon(
                                              Icons.arrow_forward_ios_sharp),
                                          title: Text(e.productName == ''
                                              ? e.genericName
                                              : e.productName),
                                          onTap: () {
                                            Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      ProductScreen(
                                                          product: e,
                                                          elevatedButtons:
                                                              _getTheAppropriateButtons(
                                                                  e)),
                                                ));
                                          },
                                        ),
                                      )
                                      .toList()
                                ];
                              },
                            )
                          : Container(
                              height: 0,
                            ),
                    ),
                    Expanded(
                        child: GridView.builder(
                      controller: scrollController,
                      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                        maxCrossAxisExtent: 300,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                        childAspectRatio: 0.7,
                      ),
                      itemCount: user.products.length,
                      itemBuilder: (context, index) {
                        final product = user.products[index];

                        // Always return a widget - use placeholder for invalid products
                        if (product.productName == '' &&
                            product.genericName == '' &&
                            product.brands == '') {
                          return Card(
                            child: Center(
                              child: Text(
                                'Product isn\'t available',
                                textAlign: TextAlign.center,
                              ),
                            ),
                            color:
                                Theme.of(context).brightness == Brightness.light
                                    ? Color(0xFF64B5F6)
                                    : const Color.fromARGB(255, 2, 62, 112),
                          );
                        }

                        return InkWell(
                          onTap: () {
                            Navigator.of(context).push(MaterialPageRoute(
                              builder: (context) => ProductScreen(
                                product: product,
                                elevatedButtons:
                                    _getTheAppropriateButtons(product),
                              ),
                            ));
                          },
                          child: ProductCard(
                            product: product,
                            elevatedButton: ElevatedButton.icon(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Theme.of(context).brightness ==
                                        Brightness.dark
                                    ? Theme.of(context)
                                        .colorScheme
                                        .primaryContainer
                                    : Colors.blue,
                                foregroundColor: Colors.white,
                                iconColor: Colors.white,
                              ),
                              onPressed: () {
                                user.addProductToUserRoutine(product);
                                user.products.remove(product);
                                setState(() {});
                              },
                              icon: Icon(Icons.add),
                              label: SizedBox(
                                child: Text(
                                  'Add product to daily routine',
                                  style: TextStyle(height: 1, fontSize: 12),
                                  textAlign: TextAlign.start,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    )),
                    if (isLoadingMore) ...[
                      SizedBox(
                        height: 10,
                      ),
                      Center(
                          child: CircularProgressIndicator(
                        color: Theme.of(context).brightness == Brightness.light
                            ? Color(0xFF64B5F6)
                            : const Color.fromARGB(255, 2, 62, 112),
                      ))
                    ]
                    // Loading indicator at bottom
                  ],
                ),
              ),
            ),
    );
  }
}
