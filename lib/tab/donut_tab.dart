import 'package:flutter/material.dart';
import 'package:donut_app/utils/donut_tile.dart';

class DonutTab extends StatelessWidget {
  final Function(double) onAddToCart; // 👈 recibe función del HomePage

  const DonutTab({super.key, required this.onAddToCart});

  final List donutOnSale = const [
    ["Monitor UltraView", "100", Colors.yellow, "lib/images/monitores/monitor1.jpg", "Samsung"],
    ["Monitor ProDisplay", "89", Colors.red, "lib/images/monitores/monitor2.jpg", "LG"],
    ["Monitor VisionX", "95", Colors.blueGrey, "lib/images/monitores/monitor3.jpg", "Dell"],
    ["Monitor NitroEdge", "30", Colors.indigo, "lib/images/monitores/monitor4.jpg", "Acer"],
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1 / 1.4,
      ),
      itemCount: donutOnSale.length,
      itemBuilder: (context, index) {
        return DonutTile(
          donutFlavor: donutOnSale[index][0],
          donutPrice: donutOnSale[index][1],
          donutColor: donutOnSale[index][2],
          imagePath: donutOnSale[index][3],
          donutProvider: donutOnSale[index][4],
          onAddToCart: () {
            double price = double.parse(donutOnSale[index][1]);
            onAddToCart(price); // 👈 suma al carrito
          },
        );
      },
    );
  }
}
