import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:store_app/pages/category_page.dart';
import 'package:store_app/pages/favorite_page.dart';
import 'package:store_app/pages/login_page.dart';
import 'package:store_app/pages/profile_page.dart';

import 'package:store_app/pages/setting_page.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final categories = const [
      {"name": "electronics", "icon": Icons.devices},
      {"name": "jewelery", "icon": Icons.diamond_outlined},
      {"name": "men's clothing", "icon": Icons.male},
      {"name": "women's clothing", "icon": Icons.female},
    ];

    return Drawer(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.horizontal(right: Radius.circular(30)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // 🔹 الهيدر بتاع البروفايل
         UserAccountsDrawerHeader(
  decoration: BoxDecoration(
    color: colors.onBackground,
    borderRadius: const BorderRadius.vertical(bottom: Radius.circular(30)),
  ),
  accountName: Text(
    user?.displayName ?? "No Name", // 👈 الاسم من البروفايل
    style: theme.textTheme.bodyLarge?.copyWith(
      fontSize: 18,
      fontWeight: FontWeight.bold,
      color: colors.onPrimary,
    ),
  ),
  accountEmail: Text(
    user?.email ?? "No Email", // 👈 الايميل من Firebase
    style: theme.textTheme.bodyMedium?.copyWith(
      color: colors.onPrimary,
    ),
  ),
  currentAccountPicture: CircleAvatar(
    backgroundColor: colors.onPrimary,
    backgroundImage: user?.photoURL != null
        ? NetworkImage(user!.photoURL!) // 👈 صورة البروفايل لو موجودة
        : null,
    child: user?.photoURL == null
        ? Icon(Icons.person, size: 40, color: colors.primary)
        : null,
  ),
),

          // 🔹 القايمة
          ListTile(
            leading: Icon(Icons.person, color: colors.primary),
            title: const Text("Profile"),
            onTap: () {
              Navigator.pushNamed(context, ProfilePage.id);
              // روح لصفحة البروفايل
            },
          ),
          ExpansionTile(
            leading: Icon(FontAwesomeIcons.list, color: colors.onSurface),
            title: const Text("Categories"),
            children: [
              for (var category in categories)
                ListTile(
                  leading: Icon(category["icon"] as IconData,
                      color: colors.secondary),
                  title: Text(category["name"] as String),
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
                ),
            ],
          ),
          ListTile(
            leading: Icon(Icons.favorite, color: colors.error),
            title: const Text("Favorites"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => FavoritePage()),
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.settings, color: colors.onSurfaceVariant),
            title: const Text("Settings"),
            onTap: () {
              Navigator.pushNamed(context, SettingsPage.id);
            },
          ),

          const Spacer(),

          ListTile(
            leading: Icon(Icons.logout, color: colors.error),
            title: const Text("Logout"),
            onTap: () {
              FirebaseAuth.instance.signOut();
              Navigator.pushNamed(context, LoginPage.id);
            },
          ),


        ],
      ),
    );
  }
}
