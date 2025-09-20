import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store_app/cubit/favorite_cubit/favorite_cubit.dart';
import 'package:store_app/cubit/favorite_cubit/favorite_state_cubit.dart';
import 'package:store_app/models/product.dart';

class FavoriteButton extends StatelessWidget {
  final Product product;

  const FavoriteButton({Key? key, required this.product}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavoriteCubit, FavoriteState>(
      builder: (context, state) {
        bool isFavorite = false;

        if (state is FavoriteLoaded) {
          isFavorite = state.favorites.contains(product);
        }

        return IconButton(
          icon: Icon(
            Icons.favorite,
            color: isFavorite ? Colors.red : Colors.grey,
            size: 28,
          ),
          onPressed: () {
            context.read<FavoriteCubit>().toggleFavorite(product);
          },
        );
      },
    );
  }
}
