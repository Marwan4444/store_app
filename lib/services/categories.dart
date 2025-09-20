

import 'package:store_app/helper/api.dart';
import 'package:store_app/models/product.dart';


class Categories {

  Future<List<Product>> getCateogires(
   {required String categoryName}) async 
   {
   List<dynamic> data =  await Api().get(url:'https://fakestoreapi.com/products/category/$categoryName');

   //  jsonDecode(response.body);
    List<Product> products = [];

    for(int i = 0; i < data.length; i++){
      products.add(Product.fromJson(data[i]));
    }
    return products;
   
  }
}

