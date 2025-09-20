import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:store_app/components/Product_card.dart';
import 'package:store_app/components/cart_with_badag.dart';

import 'package:store_app/components/category_button.dart';
import 'package:store_app/components/custom_drawer.dart';
import 'package:store_app/cubit/cart_cubit/cart_cubit.dart';
import 'package:store_app/cubit/cart_cubit/cart_state_cubit.dart';
import 'package:store_app/models/product.dart';
import 'package:store_app/pages/cart_page.dart';
import 'package:store_app/pages/category_page.dart';
import 'package:store_app/services/all_products.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);
  static String id = "HomePage";

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final categories = const [
    {"name": "electronics", "icon": Icons.devices},
    {"name": "jewelery", "icon": Icons.diamond_outlined},
    {"name": "men's clothing", "icon": Icons.male},
    {"name": "women's clothing", "icon": Icons.female},
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        leading: Builder(
          builder: (context) => IconButton(
            icon: Icon(Icons.menu, color: colors.onBackground),
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
          ),
        ),
        title: Text(
          "Shop",
          style: theme.textTheme.titleLarge?.copyWith(
            color: colors.onBackground, 
            fontWeight: FontWeight.bold,
            fontSize: 30,
            fontFamily: "DMSerifDisplay",
          ),
        ),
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
      drawer: const CustomDrawer(),
      body: Column(
        children: [
         
          Padding(
            padding: const EdgeInsets.all(10),
            child: SizedBox(
              height: 60,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(height: 20, width: 10),
                itemBuilder: (context, index) {
                  final category = categories[index];
                  return CategoryButton(
                    title: category["name"] as String,
                    icon: category["icon"] as IconData,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CategoryPage(
                            categoryName: category["name"] as String,
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ),

          Divider(thickness: 3, color: colors.outline), // 🔹 لون حسب الثيم

          // 🔹 المنتجات
          Flexible(
            child: FutureBuilder<List<Product>>(
              future: AllProducts().getAllProducts(),
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  List<Product> products = snapshot.data!;
                  return Column(
                    children: [
                      Expanded(
                        child: PageView.builder(
                          controller: PageController(viewportFraction: 0.9),
                          itemCount: products.length,
                          itemBuilder: (context, index) {
                            return Padding(
                              padding: const EdgeInsets.all(40),
                              child: ProductCard(product: products[index]),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 100),
                      Container(
                        height: 100,
                        margin: const EdgeInsets.only(top: 20),
                        child: Text(
                          "Minimal x shop",
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colors.onSurfaceVariant, // 🔹 لون ديناميكي
                            letterSpacing: 1.2,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                    ],
                  );
                } else if (snapshot.hasError) {
                  return Center(
                    child: Text(
                      "${snapshot.error}",
                      style: TextStyle(color: colors.error), // 🔹 خطأ بلون الثيم
                    ),
                  );
                } else {
                  return const Center(child: CircularProgressIndicator());
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
