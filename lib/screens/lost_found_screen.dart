import 'package:flutter/material.dart';

class LostFoundScreen extends StatefulWidget {
  const LostFoundScreen({super.key});

  @override
  State<LostFoundScreen> createState() =>
      _LostFoundScreenState();
}

class _LostFoundScreenState
    extends State<LostFoundScreen> {

  final TextEditingController itemController =
      TextEditingController();

  List<String> items = [
    "💧 Water Bottle - Library",
    "🪪 Student ID Card - CSE Block",
    "🧮 Calculator - Lab 2",
  ];

  void addItem() {
    if (itemController.text.isNotEmpty) {
      setState(() {
        items.add(itemController.text);
      });

      itemController.clear();
    }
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
                      "Lost & Found",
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
                          Icons.search,
                          size: 80,
                          color: Color(0xFF1565C0),
                        ),

                        const SizedBox(height: 10),

                        const Text(
                          "Lost & Found Center",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 20),

                        TextField(
                          controller: itemController,
                          decoration: InputDecoration(
                            prefixIcon:
                                const Icon(Icons.add),
                            labelText:
                                "Enter Lost/Found Item",
                            border:
                                OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.circular(
                                      15),
                            ),
                          ),
                        ),

                        const SizedBox(height: 15),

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
                                    BorderRadius.circular(
                                        15),
                              ),
                            ),
                            onPressed: addItem,
                            child: const Text(
                              "ADD ITEM",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight:
                                    FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        const Text(
                          "Reported Items",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Expanded(
                          child: ListView.builder(
                            itemCount: items.length,
                            itemBuilder:
                                (context, index) {
                              return Card(
                                elevation: 4,
                                shape:
                                    RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius
                                          .circular(
                                              15),
                                ),
                                child: ListTile(
                                  leading:
                                      const CircleAvatar(
                                    backgroundColor:
                                        Color(
                                            0xFFE3F2FD),
                                    child: Icon(
                                      Icons.search,
                                      color: Color(
                                          0xFF1565C0),
                                    ),
                                  ),
                                  title:
                                      Text(items[index]),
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