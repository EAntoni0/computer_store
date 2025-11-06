import 'package:flutter/material.dart';
import 'package:donut_app/utils/burger_tile.dart';

class BurgerTab extends StatelessWidget {
  final Function(double) onAddToCart; // 👈 recibe función del HomePage

  BurgerTab({super.key, required this.onAddToCart});

  final List burgerOnSale = [
    
    ["Teclado Mecánico 1", "120", Colors.blueGrey, "lib/images/teclados/teclado1.jpg", "Logitech"],
    ["Teclado Gamer 2", "150", Colors.red, "lib/images/teclados/teclado2.jpg", "Razer"],
    ["Teclado Compacto 3", "110", Colors.orange, "lib/images/teclados/teclado3.jpg", "Corsair"],
    ["Teclado Inalámbrico 4", "130", Colors.green, "lib/images/teclados/teclado4.jpg", "SteelSeries"],

  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,       // número de columnas
        childAspectRatio: 1 / 1.4,     // proporción de cada celda
      ),
      itemCount: burgerOnSale.length,
      itemBuilder: (context, index) {
        return BurgerTile(
          burgerName: burgerOnSale[index][0],
          burgerPrice: burgerOnSale[index][1],
          burgerColor: burgerOnSale[index][2],
          imagePath: burgerOnSale[index][3],
          burgerProvider: burgerOnSale[index][4],
          onAddToCart: () {
            double price = double.parse(burgerOnSale[index][1]);
            onAddToCart(price); // 👈 suma al carrito
          },
        );
      },
    );
  }
}
