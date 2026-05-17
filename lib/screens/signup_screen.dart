import 'package:flutter/material.dart';

import 'package:firebase_auth/firebase_auth.dart';

import 'home_screen.dart';

class SignupScreen extends StatefulWidget {

  final VoidCallback toggleTheme;

  final bool isDarkMode;

  const SignupScreen({

    super.key,

    required this.toggleTheme,

    required this.isDarkMode,
  });

  @override
  State<SignupScreen> createState() =>
      _SignupScreenState();
}

class _SignupScreenState
    extends State<SignupScreen> {

  final TextEditingController emailController =
      TextEditingController();

  final TextEditingController passwordController =
      TextEditingController();

  bool isLoading = false;

  Future<void> signupUser() async {

    try {

      setState(() {

        isLoading = true;
      });

      await FirebaseAuth.instance
          .createUserWithEmailAndPassword(

        email: emailController.text.trim(),

        password:
            passwordController.text.trim(),
      );

      if (mounted) {

        Navigator.pushReplacement(

          context,

          MaterialPageRoute(

            builder: (context) => HomeScreen(

              toggleTheme:
                  widget.toggleTheme,

              isDarkMode:
                  widget.isDarkMode,
            ),
          ),
        );
      }

    } on FirebaseAuthException catch (e) {

      ScaffoldMessenger.of(context)
          .showSnackBar(

        SnackBar(

          content:
              Text(e.message ?? "Signup Failed"),
        ),
      );

    } finally {

      setState(() {

        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: Center(

        child: SingleChildScrollView(

          padding: const EdgeInsets.all(24),

          child: Container(

            padding: const EdgeInsets.all(24),

            decoration: BoxDecoration(

              color: Theme.of(context).cardColor,

              borderRadius:
                  BorderRadius.circular(28),
            ),

            child: Column(

              children: [

                Row(

                  mainAxisAlignment:
                      MainAxisAlignment.end,

                  children: [

                    IconButton(

                      onPressed:
                          widget.toggleTheme,

                      icon: Icon(

                        widget.isDarkMode

                            ? Icons.light_mode

                            : Icons.dark_mode,
                      ),
                    ),
                  ],
                ),

                const Icon(

                  Icons.person_add,

                  size: 80,

                  color: Colors.indigo,
                ),

                const SizedBox(height: 20),

                const Text(

                  'Create Account',

                  style: TextStyle(

                    fontSize: 30,

                    fontWeight:
                        FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 30),

                TextField(

                  controller: emailController,

                  decoration: InputDecoration(

                    labelText: 'Email',

                    border: OutlineInputBorder(

                      borderRadius:
                          BorderRadius.circular(
                        18,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                TextField(

                  controller:
                      passwordController,

                  obscureText: true,

                  decoration: InputDecoration(

                    labelText: 'Password',

                    border: OutlineInputBorder(

                      borderRadius:
                          BorderRadius.circular(
                        18,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                isLoading

                    ? const CircularProgressIndicator()

                    : SizedBox(

                        width: double.infinity,

                        child: ElevatedButton(

                          onPressed: signupUser,

                          style:
                              ElevatedButton
                                  .styleFrom(

                            backgroundColor:
                                Colors.indigo,

                            foregroundColor:
                                Colors.white,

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
                                18,
                              ),
                            ),
                          ),

                          child: const Text(
                            'Signup',
                          ),
                        ),
                      ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}