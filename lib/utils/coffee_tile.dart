import 'package:flutter/material.dart';

import '../models/coffee_model.dart';


class CoffeeTile extends StatelessWidget {
  final CoffeeModel coffee;
  final Function()? function;
  final Icon icon;
  const CoffeeTile({
    super.key,
    required this.coffee,
    required this.function,
    required this.icon
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Card(
            child: ListTile(
              contentPadding: const EdgeInsets.only(left: 30, right: 40, top: 20, bottom: 20),
              leading: Image.asset(coffee.imagePath),
              title: Text(coffee.name),
              subtitle: Text(coffee.price),
              trailing: GestureDetector(
                child: icon,
                onTap: function,
              ),
            )
        )
    );
  }
}
