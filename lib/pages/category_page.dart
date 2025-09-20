import 'package:flutter/material.dart';
import 'package:store_app/components/Product_card.dart';
import 'package:store_app/models/product.dart';
import 'package:store_app/services/categories.dart';

class CategoryPage extends StatelessWidget {
  final String categoryName;

  const CategoryPage({Key? key, required this.categoryName}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          categoryName,
          style: theme.textTheme.headlineSmall?.copyWith(
            color: colors.onBackground,
            fontFamily: "DMSerifDisplay",
          ),
        ),
        centerTitle: true,
        backgroundColor: colors.background,
        elevation: 1,
      ),
      backgroundColor: colors.background,
      body: FutureBuilder<List<Product>>(
        future: Categories().getCateogires(categoryName: categoryName),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            List<Product> products = snapshot.data!;
            return GridView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: products.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 20,
                childAspectRatio: 0.65,
              ),
              itemBuilder: (context, index) {
                return ProductCard(product: products[index]);
              },
            );
          } else if (snapshot.hasError) {
            return Center(
              child: Text(
                "${snapshot.error}",
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colors.error,
                ),
              ),
            );
          } else {
            return const Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }
}
