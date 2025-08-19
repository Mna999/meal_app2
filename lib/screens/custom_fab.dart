import 'package:flutter/material.dart';
import 'package:meal_app/classes/user.dart';
import 'package:meal_app/screens/custom_meal_form.dart';

class CustomFab extends StatelessWidget {
  CustomFab({super.key, required this.isMyProduct, required this.user,required this.onSave});
  User user;
  bool isMyProduct;
  VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: () {
        showModalBottomSheet(
          context: context,
          builder: (context) => CustomMealForm(onSave: onSave,
            user: user,
            isMyProduct: isMyProduct,
          ),
        );
      },
      child: Icon(Icons.add),
    );
  }
}
