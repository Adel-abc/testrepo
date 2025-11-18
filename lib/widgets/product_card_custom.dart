import 'package:e_commerce/models/product_model.dart';
import 'package:flutter/material.dart';

class ProductCardCustom extends StatelessWidget {
   Product p;
   ProductCardCustom({

    required this.p
  }
);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 8,
      color: Colors.grey,
      borderOnForeground: true,
      child: Container(
        height: 100,
        width: 80,
        child: Column(
          children: [
            Image.network(p.imagePath),
            Text(p.name),
            Text(p.description),
            Text(p.price.toString()),
            Text(p.categoryName),
            Text(p.stockQuantity),
          ],
        ),
      ),
    );
  }
}
