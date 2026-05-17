import 'package:flutter/material.dart';

import '../services/firestore_service.dart';

import 'timetable_screen.dart';
import 'attendance_screen.dart';
import 'analytics_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {

  final VoidCallback toggleTheme;

  final bool isDarkMode;

  const HomeScreen({

    super.key,

    required this.toggleTheme,

    required this.isDarkMode,
  });

  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}

class _HomeScreenState
    extends State<HomeScreen> {

  int currentIndex = 0;

  late final List<Widget> screens;

  @override
  void initState() {

    super.initState();

    screens = [

      const HomePage(),

      const TimetableScreen(),

      const AttendanceScreen(),

      const AnalyticsScreen(),

      const ProfileScreen(),
    ];
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
          Theme.of(context)
              .scaffoldBackgroundColor,

      appBar: AppBar(

        title: const Text(
          "ClassPulse",
        ),

        centerTitle: true,

        elevation: 0,

        backgroundColor:
            Colors.transparent,

        actions: [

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

      body: screens[currentIndex],

      bottomNavigationBar:
          BottomNavigationBar(

        currentIndex: currentIndex,

        selectedItemColor:
            Colors.indigo,

        unselectedItemColor:
            Colors.grey,

        type:
            BottomNavigationBarType.fixed,

        onTap: (index) {

          setState(() {

            currentIndex = index;
          });
        },

        items: const [

          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month),
            label: "Timetable",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.check_circle),
            label: "Attendance",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: "Analytics",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  String getTodayDay() {

    DateTime now = DateTime.now();

    List<String> days = [

      "Monday",

      "Tuesday",

      "Wednesday",

      "Thursday",

      "Friday",

      "Saturday",

      "Sunday",
    ];

    return days[now.weekday - 1];
  }

  @override
  Widget build(BuildContext context) {

    final FirestoreService firestoreService =
        FirestoreService();

    String today = getTodayDay();

    return SafeArea(

      child: StreamBuilder(

        stream:
            firestoreService.getSubjects(),

        builder: (context, snapshot) {

          if (!snapshot.hasData) {

            return const Center(
              child:
                  CircularProgressIndicator(),
            );
          }

          List subjects =
              snapshot.data!.docs.map((doc) {

            return doc.data()
                as Map<String, dynamic>;

          }).toList();

          List todaySubjects =
              subjects.where((subject) {

            return subject['day'] == today;

          }).toList();

          return SingleChildScrollView(

            padding:
                const EdgeInsets.all(20),

            child: Column(

              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [

                const SizedBox(height: 10),

                Text(

                  "Welcome Back 👋",

                  style: TextStyle(

                    fontSize: 30,

                    fontWeight:
                        FontWeight.bold,

                    color:
                        Theme.of(context)
                            .textTheme
                            .bodyLarge
                            ?.color,
                  ),
                ),

                const SizedBox(height: 10),

                Text(

                  "Manage your attendance smartly",

                  style: TextStyle(

                    fontSize: 16,

                    color: Colors.grey[600],
                  ),
                ),

                const SizedBox(height: 30),

                Container(

                  width: double.infinity,

                  padding:
                      const EdgeInsets.all(24),

                  decoration: BoxDecoration(

                    gradient:
                        const LinearGradient(

                      colors: [

                        Colors.indigo,

                        Colors.blue,
                      ],
                    ),

                    borderRadius:
                        BorderRadius.circular(
                      28,
                    ),
                  ),

                  child: Column(

                    crossAxisAlignment:
                        CrossAxisAlignment
                            .start,

                    children: [

                      Text(

                        "$today's Schedule",

                        style:
                            const TextStyle(

                          color: Colors.white,

                          fontSize: 24,

                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 20),

                      if (todaySubjects.isEmpty)

                        const Text(

                          "No Classes Today 🎉",

                          style: TextStyle(

                            color: Colors.white,

                            fontSize: 18,
                          ),
                        ),

                      ...todaySubjects.map((subject) {

                        return Container(

                          margin:
                              const EdgeInsets.only(
                            bottom: 15,
                          ),

                          padding:
                              const EdgeInsets.all(
                            18,
                          ),

                          decoration:
                              BoxDecoration(

                            color: Colors.white
                                .withOpacity(
                              0.15,
                            ),

                            borderRadius:
                                BorderRadius
                                    .circular(
                              20,
                            ),
                          ),

                          child: Row(

                            children: [

                              const CircleAvatar(

                                backgroundColor:
                                    Colors.white,

                                child: Icon(

                                  Icons.book,

                                  color:
                                      Colors.indigo,
                                ),
                              ),

                              const SizedBox(
                                width: 15,
                              ),

                              Expanded(

                                child: Column(

                                  crossAxisAlignment:
                                      CrossAxisAlignment
                                          .start,

                                  children: [

                                    Text(

                                      subject[
                                          'subject'],

                                      style:
                                          const TextStyle(

                                        color:
                                            Colors
                                                .white,

                                        fontSize:
                                            20,

                                        fontWeight:
                                            FontWeight
                                                .bold,
                                      ),
                                    ),

                                    const SizedBox(
                                      height: 4,
                                    ),

                                    Text(

                                      subject[
                                          'time'],

                                      style:
                                          const TextStyle(

                                        color:
                                            Colors
                                                .white70,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                const Text(

                  "Quick Tips",

                  style: TextStyle(

                    fontSize: 24,

                    fontWeight:
                        FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                tipCard(

                  context: context,

                  icon: Icons.lightbulb,

                  color: Colors.orange,

                  title:
                      "Maintain Above 75% Attendance",
                ),

                const SizedBox(height: 15),

                tipCard(

                  context: context,

                  icon: Icons.check_circle,

                  color: Colors.green,

                  title:
                      "Mark Attendance Daily",
                ),

                const SizedBox(height: 15),

                tipCard(

                  context: context,

                  icon: Icons.analytics,

                  color: Colors.indigo,

                  title:
                      "Track Analytics Regularly",
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget tipCard({

    required BuildContext context,

    required IconData icon,

    required Color color,

    required String title,
  }) {

    return Container(

      padding:
          const EdgeInsets.all(18),

      decoration: BoxDecoration(

        color:
            Theme.of(context).cardColor,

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
                color.withOpacity(0.15),

            child: Icon(
              icon,
              color: color,
            ),
          ),

          const SizedBox(width: 15),

          Expanded(

            child: Text(

              title,

              style: const TextStyle(

                fontSize: 16,

                fontWeight:
                    FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}