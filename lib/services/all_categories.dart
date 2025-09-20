


import 'package:store_app/helper/api.dart';
import 'package:store_app/models/product.dart';

class AllCategories {
  Future<List<dynamic>> getAllCategories() async {

 List<Product> data =  await Api().get(url:'https://fakestoreapi.com/products/categories');

    return data;
    
  }

}