import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store_app/cubit/cart_cubit/cart_state_cubit.dart';
import 'package:store_app/models/product.dart';


class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartInitial());
  

  void addToCart(Product product) {
    final updatedCart = List<Product>.from(state.cartItems)..add(product);
    emit(CartUpdated(updatedCart));
  }

  void removeFromCart(Product product) {
    final updatedCart = List<Product>.from(state.cartItems)..remove(product);
    emit(CartUpdated(updatedCart));
  }

  void clearCart() {
    emit(CartUpdated([]));
  }
}



