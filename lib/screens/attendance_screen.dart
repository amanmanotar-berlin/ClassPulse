import 'package:flutter/material.dart';

import '../services/firestore_service.dart';

class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({super.key});

  @override
  State<AttendanceScreen> createState() =>
      _AttendanceScreenState();
}

class _AttendanceScreenState
    extends State<AttendanceScreen> {

  final FirestoreService firestoreService =
      FirestoreService();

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

  int calculateSafeBunks({

    required int present,

    required int absent,
  }) {

    int total = present + absent;

    int safeBunks = 0;

    while (
      (present / (total + safeBunks + 1)) *
              100 >=
          75
    ) {

      safeBunks++;
    }

    return safeBunks;
  }

  int classesNeededFor75({

    required int present,

    required int absent,
  }) {

    int total = present + absent;

    int needed = 0;

    while (
      ((present + needed) /
                  (total + needed)) *
              100 <
          75
    ) {

      needed++;
    }

    return needed;
  }

  Future<void> markPresent({

    required String docId,

    required int present,

    required int absent,
  }) async {

    await firestoreService.updateAttendance(

      docId: docId,

      present: present + 1,

      absent: absent,
    );
  }

  Future<void> markAbsent({

    required String docId,

    required int present,

    required int absent,
  }) async {

    await firestoreService.updateAttendance(

      docId: docId,

      present: present,

      absent: absent + 1,
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
          const Color(0xFFF5F7FB),

      appBar: AppBar(

        title: const Text("Attendance"),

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

            Map data =
                doc.data() as Map<String, dynamic>;

            data['id'] = doc.id;

            return data;

          }).toList();

          if (subjects.isEmpty) {

            return const Center(

              child: Text(
                "No Subjects Added Yet",
              ),
            );
          }

          return ListView.builder(

            padding:
                const EdgeInsets.all(16),

            itemCount: subjects.length,

            itemBuilder: (context, index) {

              Map subject = subjects[index];

              int present =
                  subject['present'];

              int absent =
                  subject['absent'];

              double percentage =
                  calculateAttendance(

                present: present,

                absent: absent,
              );

              int safeBunks =
                  calculateSafeBunks(

                present: present,

                absent: absent,
              );

              int neededClasses =
                  classesNeededFor75(

                present: present,

                absent: absent,
              );

              return Container(

                margin:
                    const EdgeInsets.only(
                  bottom: 20,
                ),

                padding:
                    const EdgeInsets.all(20),

                decoration: BoxDecoration(

                  color: Colors.white,

                  borderRadius:
                      BorderRadius.circular(24),

                  boxShadow: [

                    BoxShadow(

                      color:
                          Colors.black.withOpacity(
                        0.05,
                      ),

                      blurRadius: 12,

                      offset:
                          const Offset(0, 5),
                    ),
                  ],
                ),

                child: Column(

                  crossAxisAlignment:
                      CrossAxisAlignment.start,

                  children: [

                    Row(

                      mainAxisAlignment:
                          MainAxisAlignment
                              .spaceBetween,

                      children: [

                        Text(

                          subject['subject'],

                          style:
                              const TextStyle(

                            fontSize: 24,

                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),

                        CircleAvatar(

                          backgroundColor:
                              percentage >= 75

                                  ? Colors.green
                                      .withOpacity(
                                          0.15)

                                  : Colors.red
                                      .withOpacity(
                                          0.15),

                          child: Icon(

                            percentage >= 75

                                ? Icons.check

                                : Icons.warning,

                            color:
                                percentage >= 75

                                    ? Colors.green

                                    : Colors.red,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    Text(

                      "Attendance",

                      style: TextStyle(
                        color:
                            Colors.grey[700],
                      ),
                    ),

                    const SizedBox(height: 8),

                    ClipRRect(

                      borderRadius:
                          BorderRadius.circular(
                        20,
                      ),

                      child:
                          LinearProgressIndicator(

                        value:
                            percentage / 100,

                        minHeight: 12,

                        backgroundColor:
                            Colors.grey[300],

                        valueColor:
                            AlwaysStoppedAnimation(

                          percentage >= 75

                              ? Colors.green

                              : Colors.red,
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(

                      "${percentage.toStringAsFixed(1)}%",

                      style:
                          const TextStyle(

                        fontSize: 22,

                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 20),

                    Row(

                      children: [

                        Expanded(

                          child: infoCard(

                            title: "Present",

                            value:
                                present.toString(),

                            color:
                                Colors.green,
                          ),
                        ),

                        const SizedBox(width: 12),

                        Expanded(

                          child: infoCard(

                            title: "Absent",

                            value:
                                absent.toString(),

                            color: Colors.red,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    Container(

                      padding:
                          const EdgeInsets.all(
                        16,
                      ),

                      decoration: BoxDecoration(

                        color:
                            percentage >= 75

                                ? Colors.orange
                                    .withOpacity(
                                        0.1)

                                : Colors.red
                                    .withOpacity(
                                        0.1),

                        borderRadius:
                            BorderRadius
                                .circular(18),
                      ),

                      child: Row(

                        children: [

                          Icon(

                            percentage >= 75

                                ? Icons.info

                                : Icons.warning,

                            color:
                                percentage >= 75

                                    ? Colors.orange

                                    : Colors.red,
                          ),

                          const SizedBox(
                            width: 12,
                          ),

                          Expanded(

                            child: Text(

                              percentage >= 75

                                  ? "You can miss $safeBunks more classes safely"

                                  : "Attend next $neededClasses classes to reach 75%",

                              style:
                                  const TextStyle(

                                fontWeight:
                                    FontWeight
                                        .w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    Row(

                      children: [

                        Expanded(

                          child:
                              ElevatedButton(

                            onPressed: () {

                              markPresent(

                                docId:
                                    subject['id'],

                                present:
                                    present,

                                absent:
                                    absent,
                              );
                            },

                            style:
                                ElevatedButton
                                    .styleFrom(

                              backgroundColor:
                                  Colors.green,

                              padding:
                                  const EdgeInsets
                                      .symmetric(
                                vertical: 14,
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

                              "Present",

                              style: TextStyle(
                                color:
                                    Colors.white,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(width: 15),

                        Expanded(

                          child:
                              ElevatedButton(

                            onPressed: () {

                              markAbsent(

                                docId:
                                    subject['id'],

                                present:
                                    present,

                                absent:
                                    absent,
                              );
                            },

                            style:
                                ElevatedButton
                                    .styleFrom(

                              backgroundColor:
                                  Colors.red,

                              padding:
                                  const EdgeInsets
                                      .symmetric(
                                vertical: 14,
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

                              "Absent",

                              style: TextStyle(
                                color:
                                    Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget infoCard({

    required String title,

    required String value,

    required Color color,
  }) {

    return Container(

      padding:
          const EdgeInsets.symmetric(
        vertical: 16,
      ),

      decoration: BoxDecoration(

        color: color.withOpacity(0.1),

        borderRadius:
            BorderRadius.circular(18),
      ),

      child: Column(

        children: [

          Text(

            value,

            style: TextStyle(

              fontSize: 24,

              fontWeight:
                  FontWeight.bold,

              color: color,
            ),
          ),

          const SizedBox(height: 5),

          Text(

            title,

            style: TextStyle(
              color: Colors.grey[700],
            ),
          ),
        ],
      ),
    );
  }
}