import 'package:donut_app/utils/pancake_tile.dart';
import 'package:flutter/material.dart';


class PancakeTab extends StatelessWidget {
  final Function(double) onAddToCart; // 👈 recibe función del HomePage

  PancakeTab({super.key, required this.onAddToCart});

  final List pancakeOnSale = [
   ["Headset SonicWave", "150", Colors.blueGrey, "lib/images/auriculares/auricular1.jpg", "Logitech"],
  ["Headset ThunderBass", "130", Colors.redAccent, "lib/images/auriculares/auricular2.jpg", "HyperX"],
  ["Headset CrystalSound", "170", Colors.purpleAccent, "lib/images/auriculares/auricular3.jpg", "Razer"],
  ["Headset AirLite", "120", Colors.teal, "lib/images/auriculares/auricular4.jpg", "Corsair"],

  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,       // número de columnas
        childAspectRatio: 1 / 1.4,     // proporción de cada celda
      ),
      itemCount: pancakeOnSale.length, //
      itemBuilder: (context, index) {
        return PancakeTile(
          pancakeFlavor: pancakeOnSale[index][0],
          pancakePrice: pancakeOnSale[index][1],
          pancakeColor: pancakeOnSale[index][2],
          imagePath: pancakeOnSale[index][3],
          pancakeProvider: pancakeOnSale[index][4],
          onAddToCart: () {
            double price = double.parse(pancakeOnSale[index][1]);
            onAddToCart(price);
          },
        );
      },
    );
  }
}
