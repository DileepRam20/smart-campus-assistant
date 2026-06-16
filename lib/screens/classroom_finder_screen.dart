import 'package:flutter/material.dart';

class ClassroomFinderScreen extends StatefulWidget {
  const ClassroomFinderScreen({super.key});

  @override
  State<ClassroomFinderScreen> createState() =>
      _ClassroomFinderScreenState();
}

class _ClassroomFinderScreenState
    extends State<ClassroomFinderScreen> {
  final TextEditingController roomController =
      TextEditingController();

  String result = "";

  final Map<String, String> rooms = {
    "101":
        "📍 Block A\n🏢 1st Floor\n🚪 Near Main Entrance",

    "102":
        "📍 Block A\n🏢 1st Floor\n👨‍🏫 Opposite Staff Room",

    "201":
        "📍 Block B\n🏢 2nd Floor\n📚 Near Library",

    "202":
        "📍 Block B\n🏢 2nd Floor\n➡️ Next to Room 201",

    "203":
        "📍 Block B\n🏢 2nd Floor\n🛗 Near Lift",

    "204":
        "📍 Block B\n🏢 2nd Floor\n💻 Near Computer Lab",

    "205":
        "📍 Block B\n🏢 2nd Floor\n🚪 End of Corridor",

    "Lab 1":
        "📍 Block C\n🏢 Ground Floor\n💻 Programming Lab",

    "Lab 2":
        "📍 Block C\n🏢 Ground Floor\n🌐 Networking Lab",

    "Lab 3":
        "📍 Block C\n🏢 Ground Floor\n🖥 Project Lab",

    "Seminar Hall":
        "📍 Admin Block\n🏢 1st Floor\n🎤 Seminar Area",

    "Library":
        "📍 Central Block\n🏢 Ground Floor\n📚 Reading Section",
  };

  void findRoom() {
    String search =
        roomController.text.trim().toLowerCase();

    bool found = false;

    rooms.forEach((key, value) {
      if (key.toLowerCase() == search) {
        result = value;
        found = true;
      }
    });

    if (!found) {
      result =
          "❌ Room Not Found\n\nTry one of the suggested rooms below.";
    }

    setState(() {});
  }

  void selectRoom(String room) {
    roomController.text = room;

    setState(() {
      result = rooms[room]!;
    });
  }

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
                      "Classroom Finder",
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
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          const Icon(
                            Icons.location_on,
                            size: 80,
                            color: Color(0xFF1565C0),
                          ),

                          const SizedBox(height: 15),

                          const Text(
                            "Find Your Classroom",
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 8),

                          const Text(
                            "Enter room number or location",
                            style: TextStyle(
                              color: Colors.grey,
                            ),
                          ),

                          const SizedBox(height: 25),

                          TextField(
                            controller: roomController,
                            decoration: InputDecoration(
                              prefixIcon:
                                  const Icon(Icons.search),
                              labelText:
                                  "Room Number / Name",
                              border:
                                  OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.circular(
                                        15),
                              ),
                            ),
                          ),

                          const SizedBox(height: 20),

                          SizedBox(
                            width: double.infinity,
                            height: 55,
                            child: ElevatedButton(
                              style:
                                  ElevatedButton.styleFrom(
                                backgroundColor:
                                    const Color(
                                        0xFF1565C0),
                                shape:
                                    RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius
                                          .circular(15),
                                ),
                              ),
                              onPressed: findRoom,
                              child: const Text(
                                "FIND CLASSROOM",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight:
                                      FontWeight.bold,
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 25),

                          const Align(
                            alignment:
                                Alignment.centerLeft,
                            child: Text(
                              "Quick Access",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight:
                                    FontWeight.bold,
                              ),
                            ),
                          ),

                          const SizedBox(height: 10),

                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: rooms.keys.map(
                              (room) {
                                return ActionChip(
                                  label: Text(room),
                                  onPressed: () {
                                    selectRoom(room);
                                  },
                                );
                              },
                            ).toList(),
                          ),

                          const SizedBox(height: 25),

                          if (result.isNotEmpty)
                            Container(
                              width: double.infinity,
                              padding:
                                  const EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                color:
                                    Colors.blue.shade50,
                                borderRadius:
                                    BorderRadius
                                        .circular(15),
                                border: Border.all(
                                  color: Colors.blue,
                                ),
                              ),
                              child: Column(
                                children: [
                                  const Row(
                                    children: [
                                      Icon(
                                        Icons.location_on,
                                        color: Colors.blue,
                                      ),
                                      SizedBox(width: 8),
                                      Text(
                                        "Location Details",
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight:
                                              FontWeight
                                                  .bold,
                                        ),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(
                                      height: 15),

                                  Text(
                                    result,
                                    textAlign:
                                        TextAlign.center,
                                    style:
                                        const TextStyle(
                                      fontSize: 18,
                                      fontWeight:
                                          FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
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