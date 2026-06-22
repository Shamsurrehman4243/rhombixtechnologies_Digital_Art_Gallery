import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/auth_provider.dart';
import '../../widgets/auth/auth_button.dart';

import '../../widgets/auth/auth_textfield.dart';

class SignupScreen extends ConsumerStatefulWidget {
  const SignupScreen({super.key});

  @override
  ConsumerState<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends ConsumerState<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();

  final confirmController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool isLoading = false;
  bool obscure = true;

  @override
  void dispose() {
    nameController.dispose();

    emailController.dispose();

    passwordController.dispose();

    confirmController.dispose();

    super.dispose();
  }

  Future<void> signup() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      await ref
          .read(authProvider)
          .signup(
            email: emailController.text.trim(),
            password: passwordController.text.trim(),
          );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          duration: Duration(seconds: 4),
          content: Text("Verification email sent. Check your inbox."),
        ),
      );

      Navigator.pushReplacementNamed(context, "/verify-email");
    } on FirebaseAuthException catch (e) {
      String message = "Signup failed";

      switch (e.code) {
        case "email-already-in-use":
          message = "Email already exists";
          break;

        case "weak-password":
          message = "Password too weak";
          break;

        case "invalid-email":
          message = "Invalid email";
          break;

        default:
          message = e.message ?? "Signup failed";
      }

      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(message)));
      }
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F4EF),

      body: SafeArea(
        child: Stack(
          children: [
            Positioned(
              top: -40,
              right: -30,
              child: Container(
                width: 140,
                height: 140,

                decoration: BoxDecoration(
                  color: const Color(0xffFFB43A),

                  borderRadius: BorderRadius.circular(40),
                ),
              ),
            ),

            Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(25),

                child: Container(
                  padding: const EdgeInsets.all(25),

                  decoration: BoxDecoration(
                    color: Colors.white,

                    borderRadius: BorderRadius.circular(35),
                  ),

                  child: Form(
                    key: _formKey,

                    child: Column(
                      children: [
                        const SizedBox(height: 10),

                        const Text(
                          "Create Account",

                          style: TextStyle(
                            fontSize: 32,

                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 30),

                        AuthTextField(
                          controller: nameController,

                          label: "Full Name",

                          icon: Icons.person,
                        ),

                        const SizedBox(height: 16),

                        AuthTextField(
                          controller: emailController,

                          label: "Email",

                          icon: Icons.email,

                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Enter email";
                            }

                            return null;
                          },
                        ),

                        const SizedBox(height: 16),

                        AuthTextField(
                          controller: passwordController,

                          label: "Password",

                          obscure: obscure,

                          icon: Icons.lock,

                          suffix: IconButton(
                            icon: Icon(
                              obscure ? Icons.visibility : Icons.visibility_off,
                            ),

                            onPressed: () {
                              setState(() {
                                obscure = !obscure;
                              });
                            },
                          ),

                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Enter password";
                            }

                            if (value.length < 8) {
                              return "Minimum 8 chars";
                            }

                            return null;
                          },
                        ),

                        const SizedBox(height: 16),

                        AuthTextField(
                          controller: confirmController,

                          label: "Confirm Password",

                          obscure: true,

                          icon: Icons.lock,

                          validator: (value) {
                            if (value != passwordController.text) {
                              return "Passwords do not match";
                            }

                            return null;
                          },
                        ),

                        const SizedBox(height: 30),

                        AuthButton(
                          title: "SIGN UP →",

                          loading: isLoading,

                          onPressed: signup,
                        ),

                        const SizedBox(height: 20),

                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },

                          child: const Text("Already have account?"),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
