import 'package:flutter/material.dart';

import 'package:fl_chart/fl_chart.dart';

import '../services/firestore_service.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  double calculateAttendance({

    required int present,

    required int absent,
  }) {

    int total = present + absent;

    if (total == 0) {

      return 0;
    }

    return (present / total) * 100;
  }

  @override
  Widget build(BuildContext context) {

    final FirestoreService firestoreService =
        FirestoreService();

    return Scaffold(

      backgroundColor:
          const Color(0xFFF5F7FB),

      appBar: AppBar(

        title: const Text(
          "Analytics Dashboard",
        ),

        centerTitle: true,

        elevation: 0,

        backgroundColor:
            Colors.transparent,

        foregroundColor: Colors.black,
      ),

      body: StreamBuilder(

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

          if (subjects.isEmpty) {

            return const Center(

              child: Text(
                "No Data Available",
              ),
            );
          }

          int totalPresent = 0;
          int totalAbsent = 0;

          for (var subject in subjects) {

            totalPresent +=
                subject['present'] as int;

            totalAbsent +=
                subject['absent'] as int;
          }

          int totalClasses =
              totalPresent + totalAbsent;

          double overallAttendance = 0;

          if (totalClasses > 0) {

            overallAttendance =
                (totalPresent / totalClasses) *
                    100;
          }

          List riskySubjects =
              subjects.where((subject) {

            double attendance =
                calculateAttendance(

              present:
                  subject['present'],

              absent:
                  subject['absent'],
            );

            return attendance < 75;

          }).toList();

          return SingleChildScrollView(

            padding:
                const EdgeInsets.all(20),

            child: Column(

              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [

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

                    children: [

                      const Text(

                        "Overall Attendance",

                        style: TextStyle(

                          color: Colors.white,

                          fontSize: 20,

                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 20),

                      Text(

                        "${overallAttendance.toStringAsFixed(1)}%",

                        style:
                            const TextStyle(

                          color: Colors.white,

                          fontSize: 42,

                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Text(

                        "$totalClasses Total Classes",

                        style: const TextStyle(
                          color:
                              Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                Container(

                  height: 280,

                  padding:
                      const EdgeInsets.all(20),

                  decoration: BoxDecoration(

                    color: Colors.white,

                    borderRadius:
                        BorderRadius.circular(
                      28,
                    ),

                    boxShadow: [

                      BoxShadow(

                        color:
                            Colors.black
                                .withOpacity(
                          0.05,
                        ),

                        blurRadius: 10,
                      ),
                    ],
                  ),

                  child: PieChart(

                    PieChartData(

                      sectionsSpace: 4,

                      centerSpaceRadius: 60,

                      sections: [

                        PieChartSectionData(

                          value:
                              totalPresent
                                  .toDouble(),

                          color: Colors.green,

                          radius: 60,

                          title:
                              "Present",

                          titleStyle:
                              const TextStyle(

                            color: Colors.white,

                            fontWeight:
                                FontWeight
                                    .bold,
                          ),
                        ),

                        PieChartSectionData(

                          value:
                              totalAbsent
                                  .toDouble(),

                          color: Colors.red,

                          radius: 60,

                          title:
                              "Absent",

                          titleStyle:
                              const TextStyle(

                            color: Colors.white,

                            fontWeight:
                                FontWeight
                                    .bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                const Text(

                  "Attendance Warnings",

                  style: TextStyle(

                    fontSize: 24,

                    fontWeight:
                        FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                if (riskySubjects.isEmpty)

                  Container(

                    width: double.infinity,

                    padding:
                        const EdgeInsets.all(
                      20,
                    ),

                    decoration: BoxDecoration(

                      color:
                          Colors.green
                              .withOpacity(0.1),

                      borderRadius:
                          BorderRadius.circular(
                        24,
                      ),
                    ),

                    child: const Row(

                      children: [

                        Icon(

                          Icons.check_circle,

                          color: Colors.green,
                        ),

                        SizedBox(width: 12),

                        Expanded(

                          child: Text(

                            "Great! No subjects below 75% attendance.",

                            style: TextStyle(

                              fontWeight:
                                  FontWeight
                                      .w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                ...riskySubjects.map((subject) {

                  double attendance =
                      calculateAttendance(

                    present:
                        subject['present'],

                    absent:
                        subject['absent'],
                  );

                  return Container(

                    margin:
                        const EdgeInsets.only(
                      bottom: 15,
                    ),

                    padding:
                        const EdgeInsets.all(
                      20,
                    ),

                    decoration: BoxDecoration(

                      color:
                          Colors.red
                              .withOpacity(0.08),

                      borderRadius:
                          BorderRadius.circular(
                        24,
                      ),
                    ),

                    child: Row(

                      children: [

                        const CircleAvatar(

                          backgroundColor:
                              Colors.red,

                          child: Icon(

                            Icons.warning,

                            color: Colors.white,
                          ),
                        ),

                        const SizedBox(width: 15),

                        Expanded(

                          child: Column(

                            crossAxisAlignment:
                                CrossAxisAlignment
                                    .start,

                            children: [

                              Text(

                                subject['subject'],

                                style:
                                    const TextStyle(

                                  fontSize: 18,

                                  fontWeight:
                                      FontWeight
                                          .bold,
                                ),
                              ),

                              const SizedBox(
                                height: 5,
                              ),

                              Text(

                                "Attendance: ${attendance.toStringAsFixed(1)}%",

                                style:
                                    const TextStyle(

                                  color: Colors.red,

                                  fontWeight:
                                      FontWeight
                                          .w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                }),

                const SizedBox(height: 20),

                const Text(

                  "Statistics",

                  style: TextStyle(

                    fontSize: 24,

                    fontWeight:
                        FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                Row(

                  children: [

                    Expanded(

                      child: statCard(

                        title: "Present",

                        value:
                            totalPresent
                                .toString(),

                        color:
                            Colors.green,
                      ),
                    ),

                    const SizedBox(width: 15),

                    Expanded(

                      child: statCard(

                        title: "Absent",

                        value:
                            totalAbsent
                                .toString(),

                        color: Colors.red,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                Row(

                  children: [

                    Expanded(

                      child: statCard(

                        title:
                            "Subjects",

                        value:
                            subjects.length
                                .toString(),

                        color:
                            Colors.indigo,
                      ),
                    ),

                    const SizedBox(width: 15),

                    Expanded(

                      child: statCard(

                        title:
                            "Classes",

                        value:
                            totalClasses
                                .toString(),

                        color:
                            Colors.orange,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget statCard({

    required String title,

    required String value,

    required Color color,
  }) {

    return Container(

      padding:
          const EdgeInsets.all(20),

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius:
            BorderRadius.circular(24),

        boxShadow: [

          BoxShadow(

            color:
                Colors.black.withOpacity(0.05),

            blurRadius: 10,
          ),
        ],
      ),

      child: Column(

        children: [

          CircleAvatar(

            backgroundColor:
                color.withOpacity(0.15),

            child: Icon(
              Icons.bar_chart,
              color: color,
            ),
          ),

          const SizedBox(height: 15),

          Text(

            value,

            style: TextStyle(

              fontSize: 28,

              fontWeight:
                  FontWeight.bold,

              color: color,
            ),
          ),

          const SizedBox(height: 5),

          Text(title),
        ],
      ),
    );
  }
}