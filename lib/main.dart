import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store_app/cubit/cart_cubit/cart_cubit.dart';
import 'package:store_app/cubit/favorite_cubit/favorite_cubit.dart';
import 'package:store_app/cubit/theme_cubit/theme_cubit.dart';
import 'package:store_app/firebase_options.dart';
import 'package:store_app/pages/cart_page.dart';
import 'package:store_app/pages/home_page.dart';
import 'package:store_app/pages/intro_page.dart';
import 'package:store_app/pages/login_page.dart';
import 'package:store_app/pages/profile_page.dart';
import 'package:store_app/pages/register_page.dart';
import 'package:store_app/pages/setting_page.dart';

import 'package:store_app/themes/dark_mode.dart';
import 'package:store_app/themes/light_mode.dart';

void main()async {
       WidgetsFlutterBinding.ensureInitialized();
  if (Firebase.apps.isEmpty) {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
 } else {

 }

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => FavoriteCubit()),
        BlocProvider(create: (_) => CartCubit()),
        BlocProvider(create: (_) => ThemeCubit()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeMode>(
      builder: (context, state) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          routes: {
            IntroPage.id: (context) => const IntroPage(),
            HomePage.id: (context) => const HomePage(),
            CartPage.id: (context) => CartPage(),
            SettingsPage.id: (context) => const SettingsPage(),
            RegisterPage.id: (context) => const RegisterPage(),
            LoginPage.id: (context) => const LoginPage(),
            ProfilePage.id: (context) => const ProfilePage(),
          },
          initialRoute: IntroPage.id,
          theme: lightTheme,
          darkTheme: darkTheme,
          themeMode: state,
        );
      },
    );
  }
}
