import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store_app/cubit/favorite_cubit/favorite_state_cubit.dart';
import 'package:store_app/models/product.dart';



class FavoriteCubit extends Cubit<FavoriteState> {
  FavoriteCubit() : super(FavoriteInitial());

  final List<Product> _favorites = [];

  List<Product> get favorites => _favorites;

  void toggleFavorite(Product product) {
    if (_favorites.contains(product)) {
      _favorites.remove(product);
    } else {
      _favorites.add(product);
    }

    if (_favorites.isEmpty) {
      emit(FavoriteEmpty());
    } else {
      emit(FavoriteLoaded(List.from(_favorites)));
    }
  }
}
