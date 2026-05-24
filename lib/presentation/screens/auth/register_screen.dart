import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/auth_provider.dart';
import '../main_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() =>
      _RegisterScreenState();
}

class _RegisterScreenState
    extends State<RegisterScreen> {
  final emailController =
      TextEditingController();

  final passwordController =
      TextEditingController();

  final confirmController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    final auth =
        context.watch<AuthProvider>();

    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,
      ),

      body: Padding(
        padding: const EdgeInsets.all(24),

        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.center,

          children: [
            const Text(
              "Create Account",

              style: TextStyle(
                fontSize: 30,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 40),

            TextField(
              controller: emailController,

              style:
                  const TextStyle(
                color: Colors.white,
              ),

              decoration:
                  InputDecoration(
                hintText: "Email",

                hintStyle:
                    const TextStyle(
                  color:
                      Colors.white54,
                ),

                filled: true,
                fillColor:
                    Colors.grey[900],

                border:
                    OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(
                    14,
                  ),

                  borderSide:
                      BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller:
                  passwordController,

              obscureText: true,

              style:
                  const TextStyle(
                color: Colors.white,
              ),

              decoration:
                  InputDecoration(
                hintText: "Password",

                hintStyle:
                    const TextStyle(
                  color:
                      Colors.white54,
                ),

                filled: true,
                fillColor:
                    Colors.grey[900],

                border:
                    OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(
                    14,
                  ),

                  borderSide:
                      BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller:
                  confirmController,

              obscureText: true,

              style:
                  const TextStyle(
                color: Colors.white,
              ),

              decoration:
                  InputDecoration(
                hintText:
                    "Confirm Password",

                hintStyle:
                    const TextStyle(
                  color:
                      Colors.white54,
                ),

                filled: true,
                fillColor:
                    Colors.grey[900],

                border:
                    OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(
                    14,
                  ),

                  borderSide:
                      BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,

              child: ElevatedButton(
                style:
                    ElevatedButton
                        .styleFrom(
                  backgroundColor:
                      Colors.red,

                  padding:
                      const EdgeInsets
                          .symmetric(
                    vertical: 16,
                  ),

                  shape:
                      RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius
                            .circular(
                      14,
                    ),
                  ),
                ),

                onPressed:
                    auth.loading
                        ? null
                        : () async {
                            if (passwordController
                                    .text !=
                                confirmController
                                    .text) {
                              ScaffoldMessenger.of(
                                context,
                              ).showSnackBar(
                                const SnackBar(
                                  content:
                                      Text(
                                    "Passwords do not match",
                                  ),
                                ),
                              );

                              return;
                            }

                            final error =
                                await auth
                                    .register(
                              email:
                                  emailController
                                      .text,
                              password:
                                  passwordController
                                      .text,
                            );

                            if (error !=
                                null) {
                              ScaffoldMessenger.of(
                                context,
                              ).showSnackBar(
                                SnackBar(
                                  content:
                                      Text(
                                    error,
                                  ),
                                ),
                              );
                            } else {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder:
                                      (_) =>
                                          const MainScreen(),
                                ),
                              );
                            }
                          },

                child:
                    auth.loading
                        ? const CircularProgressIndicator(
                            color:
                                Colors.white,
                          )
                        : const Text(
                            "Register",
                          ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}