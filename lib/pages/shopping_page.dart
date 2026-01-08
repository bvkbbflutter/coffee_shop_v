import 'package:coffee_shop_v/pages/product_page.dart';
import 'package:coffee_shop_v/utils/coffee_tile.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/coffee_model.dart';
import '../models/coffee_shop_model.dart';

class ShoppingPage extends StatefulWidget {
  const ShoppingPage({super.key});

  @override
  State<ShoppingPage> createState() => _ShoppingPageState();
}

class _ShoppingPageState extends State<ShoppingPage> {
  @override
  Widget build(BuildContext context) {
    return Consumer<CoffeeShopModel>(
      builder: (context, value, child) => SafeArea(
          child: SafeArea(
            child: Column(
                children: [
                  const SizedBox(height: 10,),
                  const Text(
                    'How would like your Coffee...!',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500, letterSpacing: 1,),
                  ),
                  const SizedBox(height: 10,),
                  Expanded(
                    child: ListView.builder(
                      itemCount: value.getCoffeeListForSale.length,
                        itemBuilder: (context, index){
                          CoffeeModel coffee = value.getCoffeeListForSale[index];
                          return CoffeeTile(
                              coffee: coffee,
                              icon: const Icon(Icons.arrow_right_alt),
                            function: (){
                              Navigator.push(context, MaterialPageRoute(builder: (context)=> ProductPage(coffee: coffee,)));
                            },
                          );
                        }
                    ),
                  )
                ]
            ),
          )
      ),
    );
  }
}