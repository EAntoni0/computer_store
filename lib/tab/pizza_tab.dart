import 'package:donut_app/utils/pizza_tile.dart';
import 'package:flutter/material.dart';


class PizzaTab extends StatelessWidget {
  final Function(double) onAddToCart; // 👈 recibe función del HomePage

  PizzaTab({super.key, required this.onAddToCart});

  final List pizzaOnSale = [
    
  ["NVIDIA GeForce RTX 4090", "1599", Colors.greenAccent, "lib/images/gpus/gpu1.jpg", "NVIDIA"],
  ["AMD Radeon RX 7900 XT", "999", Colors.redAccent, "lib/images/gpus/gpu2.jpg", "AMD"],
  ["ASUS ROG Strix RTX 4080", "1399", Colors.blueAccent, "lib/images/gpus/gpu3.jpg", "ASUS"],
  ["MSI Ventus RTX 4070 Ti", "899", Colors.grey, "lib/images/gpus/gpu4.jpg", "MSI"],

  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,       // número de columnas
        childAspectRatio: 1 / 1.4,     // proporción de cada celda
      ),
      itemCount: pizzaOnSale.length, //
      itemBuilder: (context, index) {
        return PizzaTile(
          pizza: pizzaOnSale[index][0],
          pizzaPrice: pizzaOnSale[index][1],
          pizzaColor: pizzaOnSale[index][2],
          imagePath: pizzaOnSale[index][3],
          pizzaProvider: pizzaOnSale[index][4],
          onAddToCart: () {
            double price = double.parse(pizzaOnSale[index][1]);
            onAddToCart(price);
          },
        );
      },
    );
  }
}
