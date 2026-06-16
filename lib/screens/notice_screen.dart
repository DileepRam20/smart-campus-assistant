import 'package:flutter/material.dart';

class NoticeScreen extends StatelessWidget {
  const NoticeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notices = [
      {
        "title": "Internal Exam Schedule Released",
        "date": "20 June 2026"
      },
      {
        "title": "TCS Placement Drive",
        "date": "25 June 2026"
      },
      {
        "title": "Flutter Workshop Registration Open",
        "date": "28 June 2026"
      },
      {
        "title": "Holiday on Friday",
        "date": "30 June 2026"
      },
      {
        "title": "Project Expo Registration",
        "date": "10 July 2026"
      },
    ];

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
                      "Notice Board",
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
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                          BorderRadius.circular(25),
                    ),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.campaign,
                          size: 80,
                          color: Color(0xFF1565C0),
                        ),

                        const SizedBox(height: 10),

                        const Text(
                          "Campus Announcements",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 20),

                        Expanded(
                          child: ListView.builder(
                            itemCount: notices.length,
                            itemBuilder: (context, index) {
                              return Card(
                                elevation: 4,
                                shape:
                                    RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius
                                          .circular(15),
                                ),
                                child: ListTile(
                                  leading:
                                      const CircleAvatar(
                                    backgroundColor:
                                        Color(
                                            0xFFFFF3E0),
                                    child: Icon(
                                      Icons.campaign,
                                      color: Colors.orange,
                                    ),
                                  ),
                                  title: Text(
                                    notices[index]
                                        ["title"]!,
                                    style:
                                        const TextStyle(
                                      fontWeight:
                                          FontWeight.bold,
                                    ),
                                  ),
                                  subtitle: Text(
                                    notices[index]
                                        ["date"]!,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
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