import 'package:flutter/material.dart';

import '../services/firestore_service.dart';

class TimetableScreen extends StatefulWidget {
  const TimetableScreen({super.key});

  @override
  State<TimetableScreen> createState() =>
      _TimetableScreenState();
}

class _TimetableScreenState
    extends State<TimetableScreen> {

  final FirestoreService firestoreService =
      FirestoreService();

  final TextEditingController subjectController =
      TextEditingController();

  final TextEditingController timeController =
      TextEditingController();

  final TextEditingController searchController =
      TextEditingController();

  String selectedDay = "Monday";

  String filterDay = "All";

  final List<String> days = [

    "All",

    "Monday",

    "Tuesday",

    "Wednesday",

    "Thursday",

    "Friday",
  ];

  void showAddDialog() {

    subjectController.clear();

    timeController.clear();

    selectedDay = "Monday";

    showDialog(

      context: context,

      builder: (context) {

        return AlertDialog(

          shape: RoundedRectangleBorder(

            borderRadius:
                BorderRadius.circular(24),
          ),

          title: const Text(
            "Add Subject",
          ),

          content: SingleChildScrollView(

            child: Column(

              mainAxisSize:
                  MainAxisSize.min,

              children: [

                TextField(

                  controller:
                      subjectController,

                  decoration:
                      InputDecoration(

                    labelText:
                        "Subject Name",

                    border:
                        OutlineInputBorder(

                      borderRadius:
                          BorderRadius.circular(
                        16,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                TextField(

                  controller:
                      timeController,

                  decoration:
                      InputDecoration(

                    labelText:
                        "Time",

                    border:
                        OutlineInputBorder(

                      borderRadius:
                          BorderRadius.circular(
                        16,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                DropdownButtonFormField(

                  value: selectedDay,

                  items: days
                      .where(
                        (day) =>
                            day != "All",
                      )
                      .map((day) {

                    return DropdownMenuItem(

                      value: day,

                      child: Text(day),
                    );

                  }).toList(),

                  onChanged: (value) {

                    setState(() {

                      selectedDay = value!;
                    });
                  },

                  decoration:
                      InputDecoration(

                    labelText:
                        "Select Day",

                    border:
                        OutlineInputBorder(

                      borderRadius:
                          BorderRadius.circular(
                        16,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          actions: [

            SizedBox(

              width: double.infinity,

              child: ElevatedButton(

                onPressed: () async {

                  await firestoreService
                      .addSubject(

                    subject:
                        subjectController.text,

                    day: selectedDay,

                    time: timeController.text,
                  );

                  Navigator.pop(context);
                },

                style:
                    ElevatedButton.styleFrom(

                  backgroundColor:
                      Colors.indigo,

                  foregroundColor:
                      Colors.white,

                  padding:
                      const EdgeInsets.symmetric(
                    vertical: 14,
                  ),

                  shape:
                      RoundedRectangleBorder(

                    borderRadius:
                        BorderRadius.circular(
                      16,
                    ),
                  ),
                ),

                child: const Text(
                  "Add Subject",
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
          const Color(0xFFF5F7FB),

      appBar: AppBar(

        title: const Text(
          "Timetable",
        ),

        centerTitle: true,

        elevation: 0,

        backgroundColor:
            Colors.transparent,

        foregroundColor:
            Colors.black,
      ),

      floatingActionButton:
          FloatingActionButton(

        onPressed: showAddDialog,

        backgroundColor:
            Colors.indigo,

        child: const Icon(
          Icons.add,
          color: Colors.white,
        ),
      ),

      body: Column(

        children: [

          Padding(

            padding:
                const EdgeInsets.all(20),

            child: TextField(

              controller: searchController,

              onChanged: (value) {

                setState(() {});
              },

              decoration: InputDecoration(

                hintText:
                    "Search Subject",

                prefixIcon:
                    const Icon(Icons.search),

                filled: true,

                fillColor: Colors.white,

                border:
                    OutlineInputBorder(

                  borderRadius:
                      BorderRadius.circular(
                    18,
                  ),

                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          SizedBox(

            height: 50,

            child: ListView.builder(

              scrollDirection:
                  Axis.horizontal,

              itemCount: days.length,

              itemBuilder:
                  (context, index) {

                String day = days[index];

                bool isSelected =
                    filterDay == day;

                return Padding(

                  padding:
                      const EdgeInsets.only(
                    left: 12,
                  ),

                  child: ChoiceChip(

                    label: Text(day),

                    selected: isSelected,

                    onSelected: (value) {

                      setState(() {

                        filterDay = day;
                      });
                    },

                    selectedColor:
                        Colors.indigo,

                    labelStyle: TextStyle(

                      color: isSelected

                          ? Colors.white

                          : Colors.black,
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 10),

          Expanded(

            child: StreamBuilder(

              stream:
                  firestoreService
                      .getSubjects(),

              builder:
                  (context, snapshot) {

                if (!snapshot.hasData) {

                  return const Center(
                    child:
                        CircularProgressIndicator(),
                  );
                }

                List subjects =
                    snapshot.data!.docs.map(
                  (doc) {

                    Map data =
                        doc.data()
                            as Map<String,
                                dynamic>;

                    data['id'] = doc.id;

                    return data;

                  },
                ).toList();

                subjects = subjects.where(
                  (subject) {

                    String subjectName =
                        subject['subject']
                            .toString()
                            .toLowerCase();

                    String searchText =
                        searchController
                            .text
                            .toLowerCase();

                    bool matchesSearch =
                        subjectName.contains(
                      searchText,
                    );

                    bool matchesDay =
                        filterDay == "All"

                            ? true

                            : subject['day'] ==
                                filterDay;

                    return matchesSearch &&
                        matchesDay;
                  },
                ).toList();

                if (subjects.isEmpty) {

                  return const Center(

                    child: Text(
                      "No Subjects Found",
                    ),
                  );
                }

                return ListView.builder(

                  padding:
                      const EdgeInsets.all(
                    20,
                  ),

                  itemCount:
                      subjects.length,

                  itemBuilder:
                      (context, index) {

                    Map subject =
                        subjects[index];

                    return Container(

                      margin:
                          const EdgeInsets.only(
                        bottom: 18,
                      ),

                      decoration:
                          BoxDecoration(

                        color: Colors.white,

                        borderRadius:
                            BorderRadius.circular(
                          24,
                        ),

                        boxShadow: [

                          BoxShadow(

                            color: Colors
                                .black
                                .withOpacity(
                              0.05,
                            ),

                            blurRadius: 10,
                          ),
                        ],
                      ),

                      child: ListTile(

                        contentPadding:
                            const EdgeInsets
                                .all(20),

                        leading:
                            CircleAvatar(

                          backgroundColor:
                              Colors.indigo
                                  .withOpacity(
                            0.15,
                          ),

                          child: const Icon(

                            Icons.book,

                            color:
                                Colors.indigo,
                          ),
                        ),

                        title: Text(

                          subject['subject'],

                          style:
                              const TextStyle(

                            fontWeight:
                                FontWeight
                                    .bold,

                            fontSize: 20,
                          ),
                        ),

                        subtitle: Padding(

                          padding:
                              const EdgeInsets
                                  .only(
                            top: 8,
                          ),

                          child: Column(

                            crossAxisAlignment:
                                CrossAxisAlignment
                                    .start,

                            children: [

                              Text(
                                subject['day'],
                              ),

                              Text(
                                subject['time'],
                              ),
                            ],
                          ),
                        ),

                        trailing:
                            IconButton(

                          onPressed:
                              () async {

                            await firestoreService
                                .deleteSubject(

                              subject['id'],
                            );
                          },

                          icon: const Icon(

                            Icons.delete,

                            color: Colors.red,
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}