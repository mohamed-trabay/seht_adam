// ignore_for_file: use_build_context_synchronously

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:unique_supplement/core/utiles/app_router.dart';
import 'package:unique_supplement/features/auth/presentation/views/widgets/app_logo.dart';
import 'package:unique_supplement/features/auth/presentation/views/widgets/auth_snack_bar.dart';
import 'package:unique_supplement/features/auth/presentation/views/widgets/auth_text_field.dart';
import 'package:unique_supplement/features/home/presentation/viwes/widgets/custom_buttom.dart';

class SignInView extends StatefulWidget {
  const SignInView({super.key});

  @override
  State<SignInView> createState() => _SignInViewState();
}

class _SignInViewState extends State<SignInView> {
  String? email;
  String? password;
  bool isLoading = false;

  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: isLoading,
      child: Scaffold(
        body: Center(
          child: Form(
            key: formKey,
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 50),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const AppLogo(),
                  const SizedBox(height: 50),

                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Sign In',
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),

                  // Email
                  AuthTextField(
                    hintText: 'Email',
                    icon: Icons.email,
                    keyboardType: TextInputType.emailAddress,
                    obscureText: false,
                    onChanged: (value) => email = value,
                  ),
                  const SizedBox(height: 20),

                  // Password
                  AuthTextField(
                    hintText: 'Password',
                    icon: Icons.lock,
                    keyboardType: TextInputType.visiblePassword,
                    obscureText: true,
                    onChanged: (value) => password = value,
                  ),
                  const SizedBox(height: 25),

                  // Sign In Button
                  SizedBox(
                    height: 50,
                    width: double.infinity,
                    child: CustomButton(
                      title: 'Sign In',
                      onPressed: () async {
                        if (formKey.currentState!.validate()) {
                          setState(() => isLoading = true);
                          try {
                            await logIn();
                            showSnackbar(context, 'Logged in successfully!');
                            GoRouter.of(context).go(AppRouter.kHomeView);
                          } on FirebaseAuthException catch (e) {
                            if (e.code == 'user-not-found') {
                              showSnackbar(
                                context,
                                'No user found for that email.',
                              );
                            } else if (e.code == 'wrong-password') {
                              showSnackbar(
                                context,
                                'Wrong password provided for that user.',
                              );
                            }
                          }
                          setState(() => isLoading = false);
                        }
                      },
                    ),
                  ),
                  const SizedBox(height: 15),

                  // Sign Up
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Don't have an account? ",
                        style: TextStyle(fontSize: 15),
                      ),
                      GestureDetector(
                        onTap: () {
                          GoRouter.of(context).push(AppRouter.ksignUpView);
                        },
                        child: Text(
                          'Sign Up',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> logIn() async {
    await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: email!,
      password: password!,
    );
  }
}
