import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart'; // ✅ استدعاء Firestore
import 'package:store_app/components/custom_button.dart';
import 'package:store_app/components/custom_textaction.dart';
import 'package:store_app/components/custom_textfeild.dart';
import 'package:store_app/pages/login_page.dart';

class RegisterPage extends StatefulWidget {
  static String id = 'register';
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  String? fullName;
  String? email;
  String? password;
  String? confirmPassword;

  bool isLoading = false;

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
                      'Create Account',
                      style: TextStyle(
                        fontSize: 30,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontFamily: "DMSerifDisplay",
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
                            hintText: 'Full Name',
                            icon: Icons.person,
                            onChanged: (data) => fullName = data,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Please enter your name";
                              }
                              return null;
                            },
                          ),

                          const SizedBox(height: 15),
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
                          const SizedBox(height: 15),
                          CustomTextField(
                            hintText: 'Confirm Password',
                            icon: Icons.lock,
                            obscure: true,
                            onChanged: (data) => confirmPassword = data,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Please confirm your password";
                              }
                              if (value != password) {
                                return "Passwords do not match";
                              }
                              return null;
                            },
                          ),

                          const SizedBox(height: 30),
                          CustomButton(
                            text: 'Sign Up',
                            onTap: () async {
                              if (formKey.currentState!.validate()) {

                                try {
                                  // ✅ إنشاء المستخدم
                                  UserCredential cred = await FirebaseAuth
                                      .instance
                                      .createUserWithEmailAndPassword(
                                        email: email!,
                                        password: password!,
                                      );

                                  
                                  await cred.user!.updateDisplayName(fullName);

                                  
                                  await FirebaseFirestore.instance
                                      .collection("users")
                                      .doc(cred.user!.uid)
                                      .set({
                                        "fullName": fullName,
                                        "email": email,
                                        "uid": cred.user!.uid,
                                        "createdAt": DateTime.now(),
                                      });

                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        "Account created successfully",
                                      ),
                                    ),
                                  );

                              Navigator.pop(context);
                              setState(() {
                                  isLoading = true;
                                });

                                  Navigator.pushNamed(context, LoginPage.id);
                                } on FirebaseAuthException catch (e) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        "Error: ${e.message ?? "Something went wrong"}",
                                      ),
                                    ),
                                  );
                                }

                                setState(() {
                                  isLoading = false;
                                });
                              }
                            },
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 25),
                    CustomTextAction(
                      questionText: "Already have an account?",
                      actionText: "Login",
                      onTap: () {
                        Navigator.pop(context);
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
