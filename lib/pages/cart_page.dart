import 'package:coffee_shop_v/models/coffee_model.dart';
import 'package:coffee_shop_v/models/coffee_shop_model.dart';
import 'package:coffee_shop_v/utils/coffee_tile.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  
  @override
  Widget build(BuildContext context) {
    return Consumer<CoffeeShopModel> (
      builder: (context, value, child) {
        if (value.coffeeListInCart.isEmpty){
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("SORRY...! \nYour Cart is Empty..!", style: TextStyle(fontWeight: FontWeight.w500, fontSize: 25, color: Theme.of(context).colorScheme.inversePrimary.withOpacity(.6)),),
                Icon(Icons.trolley, size: 150, color: Theme.of(context).colorScheme.inversePrimary.withOpacity(.6),)
              ],
            ),
          );
        }
        return SafeArea(
          child: Column(
              children: [
                const SizedBox(height: 10,),
                const Text(
                  "Don't Wait...! \nYour Coffe is waiting for you",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500, letterSpacing: 1,),
                ),
                const SizedBox(height: 10,),
                Expanded(
                  child: ListView.builder(
                      itemCount: value.getCoffeeListForCart.length,
                      itemBuilder: (context, index){
                        CoffeeModel coffee = value.getCoffeeListForCart[index];
                        return CoffeeTile(
                            coffee: coffee,
                            icon: Icon(Icons.delete),
                            function: (){
                              _deleteFromCart(coffee: coffee);
                            },
                        );
                      }
                  ),
                ),

                Row(
                  children: [
                    Expanded(
                        child: ElevatedButton(
                          onPressed: (){

                          },
                          style: ButtonStyle(
                            backgroundColor: MaterialStateColor.resolveWith((states) => Colors.brown),
                          ),
                          child: const Text(
                            "Make It to Drink",
                            // style: TextStyle(color: Theme.of(context).colorScheme.inversePrimary.withOpacity(.8)),
                            style: TextStyle(color: Colors.white),
                          ),

                        )
                    )
                  ],
                )
              ]
          ),
        );
      },
    );
  }

  void _deleteFromCart({required CoffeeModel coffee}){
    Provider.of<CoffeeShopModel>(context, listen: false).deleteCoffeeFromCart(coffee: coffee);
  }
}