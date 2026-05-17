import 'package:flutter/material.dart';

import 'package:firebase_auth/firebase_auth.dart';

import 'home_screen.dart';
import 'signup_screen.dart';

class LoginScreen extends StatefulWidget {

  final VoidCallback toggleTheme;

  final bool isDarkMode;

  const LoginScreen({

    super.key,

    required this.toggleTheme,

    required this.isDarkMode,
  });

  @override
  State<LoginScreen> createState() =>
      _LoginScreenState();
}

class _LoginScreenState
    extends State<LoginScreen> {

  final TextEditingController emailController =
      TextEditingController();

  final TextEditingController passwordController =
      TextEditingController();

  bool isLoading = false;

  Future<void> loginUser() async {

    try {

      setState(() {

        isLoading = true;
      });

      await FirebaseAuth.instance
          .signInWithEmailAndPassword(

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
              Text(e.message ?? "Login Failed"),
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

                  Icons.school,

                  size: 80,

                  color: Colors.indigo,
                ),

                const SizedBox(height: 20),

                const Text(

                  'ClassPulse',

                  style: TextStyle(

                    fontSize: 32,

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

                          onPressed: loginUser,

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
                            'Login',
                          ),
                        ),
                      ),

                const SizedBox(height: 20),

                TextButton(

                  onPressed: () {

                    Navigator.push(

                      context,

                      MaterialPageRoute(

                        builder: (context) =>
                            SignupScreen(

                          toggleTheme:
                              widget.toggleTheme,

                          isDarkMode:
                              widget.isDarkMode,
                        ),
                      ),
                    );
                  },

                  child: const Text(

                    "Don't have an account? Signup",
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