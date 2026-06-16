import 'package:flutter/material.dart';

class TimetableScreen extends StatelessWidget {
  const TimetableScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF1565C0),
              Color(0xFF42A5F5),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // Header
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(
                        Icons.arrow_back,
                        color: Colors.white,
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                    const Text(
                      "Weekly Timetable",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                          BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Scrollbar(
                      thumbVisibility: true,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: SingleChildScrollView(
                          child: DataTable(
                            headingRowColor:
                                MaterialStateProperty.all(
                              Colors.blue.shade100,
                            ),
                            border: TableBorder.all(
                              color: Colors.grey.shade300,
                            ),
                            columnSpacing: 25,
                            columns: const [
                              DataColumn(
                                label: Text(
                                  "Time",
                                  style: TextStyle(
                                    fontWeight:
                                        FontWeight.bold,
                                  ),
                                ),
                              ),
                              DataColumn(
                                label: Text("Monday"),
                              ),
                              DataColumn(
                                label: Text("Tuesday"),
                              ),
                              DataColumn(
                                label: Text("Wednesday"),
                              ),
                              DataColumn(
                                label: Text("Thursday"),
                              ),
                              DataColumn(
                                label: Text("Friday"),
                              ),
                            ],
                            rows: const [
                              DataRow(
                                cells: [
                                  DataCell(Text("9-10")),
                                  DataCell(Text("Java")),
                                  DataCell(Text("DBMS")),
                                  DataCell(Text("Flutter")),
                                  DataCell(Text("Java")),
                                  DataCell(Text("Networks")),
                                ],
                              ),
                              DataRow(
                                cells: [
                                  DataCell(Text("10-11")),
                                  DataCell(Text("Flutter")),
                                  DataCell(Text("Java")),
                                  DataCell(Text("DBMS")),
                                  DataCell(Text("Flutter")),
                                  DataCell(Text("OS")),
                                ],
                              ),
                              DataRow(
                                cells: [
                                  DataCell(Text("11-12")),
                                  DataCell(Text("DBMS")),
                                  DataCell(Text("Networks")),
                                  DataCell(Text("Java")),
                                  DataCell(Text("DBMS")),
                                  DataCell(Text("Flutter")),
                                ],
                              ),
                              DataRow(
                                cells: [
                                  DataCell(Text("12-1")),
                                  DataCell(Text("Lunch")),
                                  DataCell(Text("Lunch")),
                                  DataCell(Text("Lunch")),
                                  DataCell(Text("Lunch")),
                                  DataCell(Text("Lunch")),
                                ],
                              ),
                              DataRow(
                                cells: [
                                  DataCell(Text("1-2")),
                                  DataCell(Text("Networks")),
                                  DataCell(Text("Flutter")),
                                  DataCell(Text("OS")),
                                  DataCell(Text("Networks")),
                                  DataCell(Text("Java")),
                                ],
                              ),
                              DataRow(
                                cells: [
                                  DataCell(Text("2-3")),
                                  DataCell(Text("OS")),
                                  DataCell(Text("DBMS")),
                                  DataCell(Text("Networks")),
                                  DataCell(Text("OS")),
                                  DataCell(Text("Project")),
                                ],
                              ),
                              DataRow(
                                cells: [
                                  DataCell(Text("3-4")),
                                  DataCell(Text("Project")),
                                  DataCell(Text("Lab")),
                                  DataCell(Text("Project")),
                                  DataCell(Text("Lab")),
                                  DataCell(Text("Sports")),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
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