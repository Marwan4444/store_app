import 'package:store_app/models/product.dart';

abstract class CartState {
  final List<Product> cartItems;
  CartState(this.cartItems);
}

class CartInitial extends CartState {
  CartInitial() : super([]); // cartItems starts empty ✅
}

class CartUpdated extends CartState {
  CartUpdated(List<Product> cartItems) : super(cartItems); // updated list
}




