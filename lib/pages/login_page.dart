import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:store_app/components/custom_button.dart';
import 'package:store_app/components/custom_textaction.dart';
import 'package:store_app/components/custom_textfeild.dart';
import 'package:store_app/pages/home_page.dart';
import 'package:store_app/pages/register_page.dart';

class LoginPage extends StatefulWidget {
  static String id = 'LoginPage';

  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  String? email;
  String? password;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(255, 146, 144, 144),
              Color.fromARGB(255, 223, 223, 223),
              Colors.grey,
              Color.fromARGB(255, 204, 203, 203),
              Color.fromARGB(255, 146, 144, 144),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(height: 15),
                                        const Text(
                      "Welcome To ",
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.black,
                        fontFamily: 'Pacifico',
                        fontWeight: FontWeight.bold,
                        fontFamilyFallback: ['DMSerifDisplay'],
                        shadows: [
                          Shadow(
                            color: Colors.black54,
                            blurRadius: 6,
                            offset: Offset(2, 2),
                          ),
                        ],
                      ),
                    ),

                    const Text(
                      "Minimal Store",
                      style: TextStyle(
                        fontSize: 34,
                        color: Colors.black,
                        fontFamily: 'Pacifico',
                        fontWeight: FontWeight.bold,
                        fontFamilyFallback: ['DMSerifDisplay'],

                       
                      ),
                    ),

                    const SizedBox(height: 40),

                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.white24),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 8,
                            offset: Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          CustomTextField(
                            hintText: 'Email',
                            icon: Icons.email,
                            onChanged: (data) => email = data,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Please enter your email";
                              }
                              if (!value.contains('@')) {
                                return "Enter a valid email";
                              }
                              return null;
                            },
                          ),

                          const SizedBox(height: 15),

                          CustomTextField(
                            hintText: 'Password',
                            icon: Icons.lock,
                            obscure: true,
                            onChanged: (data) => password = data,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Please enter your password";
                              }
                              if (value.length < 6) {
                                return "Password must be at least 6 characters";
                              }
                              return null;
                            },
                          ),

                          const SizedBox(height: 30),

                          CustomButton(
                            text: 'Login',
                            onTap: () async {
                              if (formKey.currentState!.validate()) {
                                try {
                                  await FirebaseAuth.instance
                                      .signInWithEmailAndPassword(
                                        email: email!,
                                        password: password!,
                                      );

                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text("Login successfully"),
                                    ),
                                  );

                                  // Navigate لصفحة الهوم بعد تسجيل الدخول
                                  Navigator.pushReplacementNamed(
                                    context,
                                    HomePage.id,
                                  );
                                } on FirebaseAuthException catch (e) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        "Error: ${e.message ?? "Something went wrong"}",
                                      ),
                                    ),
                                  );
                                  print(e);
                                }
                              }
                            },
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 25),

                    CustomTextAction(
                      questionText: "Don't have an account? ",
                      actionText: "Sign Up",
                      onTap: () {
                        Navigator.pushNamed(context, RegisterPage.id);
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
