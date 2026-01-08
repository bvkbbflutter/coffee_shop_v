import 'package:coffee_shop_v/models/coffee_model.dart';
import 'package:coffee_shop_v/models/coffee_shop_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProductPage extends StatefulWidget {
  final CoffeeModel coffee;
  const ProductPage({super.key, required this.coffee});

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> with SingleTickerProviderStateMixin {
  String _size = "";
  late AnimationController _controller;

  bool _isAddedToCart = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );
  }
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _playAnimation() {
    _isAddedToCart = true;
    _controller.forward(from: 0.0);
    setState(() {

    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.background,

      ),
      body: Padding(
        padding: const EdgeInsets.symmetric( horizontal : 15, vertical: 10),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Text(widget.coffee.name, style: const TextStyle(fontWeight: FontWeight.w500, letterSpacing: 1, fontSize: 20)),
              const SizedBox(height: 10,),
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.asset(widget.coffee.imagePath),
              ),
              const SizedBox(height: 15,),
              Column(
                children: [
                  Text("Quantity", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.inversePrimary.withOpacity(.3)),),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children:[
                      IconButton(onPressed: (){}, icon: Icon(Icons.remove, size: 30, color: Theme.of(context).colorScheme.inversePrimary.withOpacity(.7)),),
                      const Card(
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 6),
                            child: Text('1', style: TextStyle(color: Colors.green, fontSize: 24, fontWeight: FontWeight.bold,),),
                          )
                      ),
                      IconButton(onPressed: (){}, icon: Icon(Icons.add, size: 30, color: Theme.of(context).colorScheme.inversePrimary.withOpacity(.7)),),
                    ]
                  )
                ],
              ),
              const SizedBox(height: 10,),
              Column(
                children: [
                  Text("Size", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.inversePrimary.withOpacity(.3)),),
                  Center(
                    child: SegmentedButton<String>(
                      style: ButtonStyle(
                        backgroundColor: MaterialStateProperty.resolveWith<Color?>(
                              (Set<MaterialState> states) {
                            if (states.contains(MaterialState.selected)) {
                              return Colors.brown; // Background color for selected state
                            }
                            return Theme.of(context).colorScheme.primary.withOpacity(.2);
                          },
                        ),
                        foregroundColor: MaterialStateProperty.resolveWith<Color?>(
                              (Set<MaterialState> states) {
                            if (states.contains(MaterialState.selected)) {
                              return Colors.white; // Text color for selected state
                            }
                            return Theme.of(context).colorScheme.secondary; // Text color for unselected state
                          },
                        ),
                        side: MaterialStateProperty.resolveWith<BorderSide?>(
                              (Set<MaterialState> states) {
                            if (states.contains(MaterialState.selected)) {
                              return const BorderSide(color: Colors.brown, width: 2); // Border color for selected state
                            }
                            return const BorderSide(color: Colors.brown, width: 2); // Border color for unselected state
                          },
                        ),
                        shape: MaterialStateProperty.all(
                          const RoundedRectangleBorder(
                            borderRadius: BorderRadius.zero,
                            side: BorderSide.none, // Hide the border
                          ),
                        ),
                      ),
                      segments: const [
                        ButtonSegment(
                          value: 'S',
                          label: Text('S'),
                        ),
                        ButtonSegment(
                          value: 'M',
                          label: Text('M'),
                        ),
                        ButtonSegment(
                          value: 'L',
                          label: Text('L'),
                        ),
                      ],
                      showSelectedIcon: false,
                      selected: <String>{_size},
                      onSelectionChanged: (newSelection) {
                        setState(() {
                          _size = newSelection.first;
                        });
                      },
                    ),
                  ),
                ],
              ),

              const SizedBox(height:15),

              Row(
                children: [
                  // if (!_isAddedToCart)
                  // ...[
                  //   Expanded(
                  //     child: Lottie.asset(
                  //       'assets/lottie/add_to_cart_animation.json', // Replace with your Lottie file path
                  //       controller: _controller,
                  //       onLoaded: (composition) {
                  //         _controller.duration = composition.duration;
                  //       },
                  //     ),
                  //   ),
                  // ]
                  // else
                  ...[
                    Expanded(
                        child: ElevatedButton(
                          onPressed: (){
                            _playAnimation();
                            _addToCart(coffee: widget.coffee);
                          },
                          style: ButtonStyle(
                            backgroundColor: MaterialStateColor.resolveWith((states) => Colors.brown),
                          ),
                          child: const Text(
                            "Add to cart",
                            // style: TextStyle(color: Theme.of(context).colorScheme.inversePrimary.withOpacity(.8)),
                            style: TextStyle(color: Colors.white),
                          ),

                        )
                    )
                  ]
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  void _addToCart({required CoffeeModel coffee}){
    Provider.of<CoffeeShopModel>(context, listen: false).addCoffeeToCart(coffee: coffee);
  }
}
