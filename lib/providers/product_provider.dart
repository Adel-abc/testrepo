import 'package:e_commerce/models/product_model.dart';
import 'package:e_commerce/servces/product_service.dart';
import 'package:flutter/cupertino.dart';

class ProductProvider extends ChangeNotifier
{
  final String mina = "";
  ProductModel? proModel;

   Future<void> getProducts() async
  {
    proModel = await ProductService.getAllProducts();
    notifyListeners();
  }
}