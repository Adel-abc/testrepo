import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:e_commerce/models/product_model.dart';

class ProductService
{
  static Dio dio = Dio();

  static Future<ProductModel> getAllProducts( ) async
  {
    try{
      Response res = await dio.get('https://ecommerceflutter2.runasp.net/api/Product/all');
      // return ProductModel.fromJson(json: [res.data]);
      return ProductModel.fromJson(json: res.data);
    } on DioException catch(dioError)
    {
      throw Exception(dioError);
    } catch(otherError)
    {
      throw Exception(otherError);
    }
  }
}