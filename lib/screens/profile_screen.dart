import 'package:flutter/material.dart';

import 'package:firebase_auth/firebase_auth.dart';

import 'login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Future<void> logout(
    BuildContext context,
  ) async {

    await FirebaseAuth.instance.signOut();

    Navigator.pushAndRemoveUntil(

      context,

      MaterialPageRoute(

        builder: (context) => LoginScreen(

          toggleTheme: () {},

          isDarkMode: false,
        ),
      ),

      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {

    final user =
        FirebaseAuth.instance.currentUser;

    return Scaffold(

      backgroundColor:
          Theme.of(context)
              .scaffoldBackgroundColor,

      body: SafeArea(

        child: Padding(

          padding: const EdgeInsets.all(24),

          child: Column(

            children: [

              const SizedBox(height: 30),

              CircleAvatar(

                radius: 55,

                backgroundColor:
                    Colors.indigo
                        .withOpacity(0.15),

                child: const Icon(

                  Icons.person,

                  size: 60,

                  color: Colors.indigo,
                ),
              ),

              const SizedBox(height: 20),

              const Text(

                "Student Profile",

                style: TextStyle(

                  fontSize: 28,

                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Text(

                user?.email ?? "No Email",

                style: TextStyle(

                  fontSize: 16,

                  color: Colors.grey[600],
                ),
              ),

              const SizedBox(height: 40),

              profileTile(

                icon: Icons.email,

                title: "Email",

                subtitle:
                    user?.email ?? "",
              ),

              const SizedBox(height: 20),

              profileTile(

                icon: Icons.school,

                title: "App",

                subtitle: "ClassPulse",
              ),

              const Spacer(),

              SizedBox(

                width: double.infinity,

                child: ElevatedButton.icon(

                  onPressed: () {

                    logout(context);
                  },

                  icon: const Icon(
                    Icons.logout,
                  ),

                  label: const Text(
                    "Logout",
                  ),

                  style:
                      ElevatedButton.styleFrom(

                    backgroundColor:
                        Colors.red,

                    foregroundColor:
                        Colors.white,

                    padding:
                        const EdgeInsets.symmetric(
                      vertical: 16,
                    ),

                    shape:
                        RoundedRectangleBorder(

                      borderRadius:
                          BorderRadius.circular(
                        20,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget profileTile({

    required IconData icon,

    required String title,

    required String subtitle,
  }) {

    return Container(

      padding:
          const EdgeInsets.all(18),

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius:
            BorderRadius.circular(22),

        boxShadow: [

          BoxShadow(

            color:
                Colors.black.withOpacity(0.05),

            blurRadius: 10,
          ),
        ],
      ),

      child: Row(

        children: [

          CircleAvatar(

            backgroundColor:
                Colors.indigo
                    .withOpacity(0.15),

            child: Icon(
              icon,
              color: Colors.indigo,
            ),
          ),

          const SizedBox(width: 15),

          Expanded(

            child: Column(

              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [

                Text(

                  title,

                  style: TextStyle(

                    color: Colors.grey[600],
                  ),
                ),

                const SizedBox(height: 5),

                Text(

                  subtitle,

                  style: const TextStyle(

                    fontSize: 16,

                    fontWeight:
                        FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}