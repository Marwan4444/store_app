import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:store_app/components/cart_with_badag.dart';
import 'package:store_app/components/custom_rating_bar.dart';
import 'package:store_app/cubit/cart_cubit/cart_cubit.dart';
import 'package:store_app/cubit/cart_cubit/cart_state_cubit.dart';
import 'package:store_app/models/product.dart';
import 'package:store_app/pages/cart_page.dart';

class ProductDetailsPage extends StatelessWidget {
  static const String id = 'ProductDetailsPage';
  final Product product;

  const ProductDetailsPage({Key? key, required this.product}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        backgroundColor: colors.background,
        elevation: 0,
        iconTheme: IconThemeData(color: colors.onBackground),
        actions: [
          BlocBuilder<CartCubit, CartState>(
            builder: (context, state) {
              final count = state.cartItems.length;
              return CartIconWithBadge(
                count: count,
                onPressed: () {
                  Navigator.pushNamed(context, CartPage.id);
                },
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // صورة المنتج كبيرة
          Expanded(
            flex: 4,
            child: Center(
              child: Hero(
                tag: product.id,
                child: Image.network(
                  product.image,
                  height: 250,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),

          // باقي التفاصيل
          Expanded(
            flex: 6,
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
                boxShadow: [
                  BoxShadow(
                    color: colors.shadow.withOpacity(0.1),
                    blurRadius: 12,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // العنوان + السعر
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            product.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: colors.onSurface,
                            ),
                          ),
                        ),
                        Text(
                          "\$${product.price.toStringAsFixed(2)}",
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: colors.primary,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    // التقييم الأساسي
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.amber, size: 20),
                        const SizedBox(width: 4),
                        Text(
                          product.rating.rate.toString(),
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colors.onSurface,
                          ),
                        ),
                        Text(
                          " (${product.rating.count} reviews)",
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colors.onSurface.withOpacity(0.6),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // الوصف
                    Text(
                      product.description,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        height: 1.6,
                        color: colors.onSurface.withOpacity(0.8),
                      ),
                    ),

                    const SizedBox(height: 30),

                    // ⭐⭐⭐⭐⭐ Rating Distribution
                    Text(
                      "Customer Ratings",
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: colors.onSurface,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const CustomRatingBar(percent: 0.8, stars: 5),
                    const CustomRatingBar(percent: 0.5, stars: 4),
                    const CustomRatingBar(percent: 0.3, stars: 3),
                    const CustomRatingBar(percent: 0.2, stars: 2),
                    const CustomRatingBar(percent: 0.1, stars: 1),

                    const SizedBox(height: 30),

                    // الأزرار
                    Row(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: colors.primary,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: BlocBuilder<CartCubit, CartState>(
                            builder: (context, state) {
                              return IconButton(
                                icon: const Icon(
                                  FontAwesomeIcons.cartPlus,
                                  color: Colors.white,
                                ),
                                onPressed: () {
                                  context.read<CartCubit>().addToCart(product);
                                },
                              );
                            },
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: BlocBuilder<CartCubit, CartState>(
                            builder: (context, state) {
                              return ElevatedButton(
                                onPressed: () {
                                  context.read<CartCubit>().addToCart(product);
                                  Navigator.pushNamed(context, CartPage.id);
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: colors.primary,
                                  padding: const EdgeInsets.symmetric(vertical: 16),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: const Text(
                                  "Buy Now",
                                  style: TextStyle(fontSize: 16 ,color: Colors.white),
                                  
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
