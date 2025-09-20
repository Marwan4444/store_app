import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:store_app/components/intro_button.dart';
import 'package:store_app/pages/login_page.dart';



class IntroPage extends StatelessWidget {
  static const String id = 'intro_page';
  const IntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    final primaryColor = Colors.grey.shade900;
    final secondaryColor = Colors.grey.shade600;

    return Scaffold(
      backgroundColor: Colors.grey.shade400,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
  
              Column(
                children: [
                  SizedBox(
                    height: 500,
                    child: Lottie.asset('assets/Cart Animation Upgrades.json' ,repeat: true),
                  ),
                  const SizedBox(height: 40),
                  Text(
                    "Minimal Store",
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: primaryColor,
                     letterSpacing: 1.2,
                      fontFamily: "DMSerifDisplay"
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    "Your one stop shop for all your needs",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: secondaryColor,
                      height: 1.5,
                    ),
                  ),
                ],
              ),

              // 🔘 CTA Button
              MyButton(
                text: "Get Started",
                icon: Icons.arrow_forward_ios_rounded,
                onTap: () {
                  Navigator.pushNamed(context, LoginPage.id);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
