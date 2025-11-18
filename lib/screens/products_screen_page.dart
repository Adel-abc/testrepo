import 'dart:js_interop';

import 'package:e_commerce/providers/product_provider.dart';
import 'package:e_commerce/widgets/product_card_custom.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProductsScreenPage extends StatelessWidget {
  ProductsScreenPage({super.key});
  @override

  Widget build(BuildContext context) {
    var p = Provider.of<ProductProvider>(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
        title: Text(p.mina),
      ),body: Consumer<ProductProvider>(
      builder: (context, value, child) {
        final productsso = value.proModel?.products;
        return GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
            itemCount: value.proModel?.products.length,
            itemBuilder: (context, index) => ProductCardCustom(p: productsso![index]));
      },
    ),
    );
  }
}
