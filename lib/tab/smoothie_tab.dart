import 'package:donut_app/utils/smoothie_tile.dart';
import 'package:flutter/material.dart';


class SmoothieTab extends StatelessWidget {
  final Function(double) onAddToCart; // 👈 recibe función del HomePage

  SmoothieTab({super.key, required this.onAddToCart});

  final List smoothieOnSale = [
    ["Mouse ErgoPro", "100", Colors.grey, "lib/images/ratones/raton1.jpg", "Logitech"],
  ["Mouse HyperSpeed", "89", Colors.redAccent, "lib/images/ratones/raton2.jpg", "Razer"],
  ["Mouse SilentClick", "95", Colors.blueGrey, "lib/images/ratones/raton3.jpg", "HP"],
  ["Mouse UltraLight", "30", Colors.indigo, "lib/images/ratones/raton4.jpg", "Corsair"],
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,       // número de columnas
        childAspectRatio: 1 / 1.4,     // proporción de cada celda
      ),
      itemCount: smoothieOnSale.length, //
      itemBuilder: (context, index) {
        return SmoothieTile(
          smoothieFlavor: smoothieOnSale[index][0],
          smoothiePrice: smoothieOnSale[index][1],
          smoothieColor: smoothieOnSale[index][2],
          imagePath: smoothieOnSale[index][3],
          smoothieProvider: smoothieOnSale[index][4],
          onAddToCart: () {
            double price = double.parse(smoothieOnSale[index][1]);
            onAddToCart(price);
          },
        );
      },
    );
  }
}
