

import 'package:store_app/models/product.dart';

abstract class FavoriteState {}

class FavoriteInitial extends FavoriteState {}

class FavoriteEmpty extends FavoriteState {}

class FavoriteLoaded extends FavoriteState {
  final List<Product> favorites;
  FavoriteLoaded(this.favorites);
}
