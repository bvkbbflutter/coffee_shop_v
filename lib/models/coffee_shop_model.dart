import 'package:coffee_shop_v/models/coffee_model.dart';
import 'package:flutter/cupertino.dart';

class CoffeeShopModel extends ChangeNotifier{
  // coffee list for sale
  final List<CoffeeModel> coffeeList = [
    CoffeeModel(name: 'Black Coffee', price: '2.15', imagePath: 'assets/images/black_coffee.jpg'),
    CoffeeModel(name: 'Expresso', price: '10.19', imagePath: 'assets/images/expresso1.jpg'),
    CoffeeModel(name: 'Capiccino', price: '7.12', imagePath: 'assets/images/capiccino.jpg'),
    CoffeeModel(name: 'Iced Coffee', price: '36.12', imagePath: 'assets/images/iced_coffee.jpg'),
    CoffeeModel(name: 'Hot Coffee', price: '22.12', imagePath: 'assets/images/hot_coffee.jpg'),
  ];

  // coffee list in cart
  List<CoffeeModel> coffeeListInCart = [];

  // getter for coffee list for sale
  List<CoffeeModel> get getCoffeeListForSale => coffeeList;

  // getter for coffee list for cart
  List<CoffeeModel> get getCoffeeListForCart => coffeeListInCart;

  // add coffee to cart
  void addCoffeeToCart({required CoffeeModel coffee}){
    coffeeListInCart.add(coffee);
    notifyListeners();
  }

  // delete from cart
  void deleteCoffeeFromCart({required CoffeeModel coffee}){
    // if (coffeeListInCart.length == 1){
    //   coffeeListInCart.clear();
    // }
    coffeeListInCart.removeWhere(
      (item) => item == coffee
    );
    print(coffeeListInCart.length);
    notifyListeners();
  }
}