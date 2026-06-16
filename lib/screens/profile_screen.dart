import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() =>
      _ProfileScreenState();
}

class _ProfileScreenState
    extends State<ProfileScreen> {

  String username = "Loading...";
  String email = "Loading...";

  @override
  void initState() {
    super.initState();
    loadUser();
  }

  Future<void> loadUser() async {
    try {
      final uid =
          FirebaseAuth.instance.currentUser!.uid;

      final doc =
          await FirebaseFirestore.instance
              .collection('users')
              .doc(uid)
              .get();

      setState(() {
        username = doc['username'];
        email = doc['email'];
      });
    } catch (e) {
      setState(() {
        username = "Student";
        email = "No Email";
      });
    }
  }

  Widget profileTile(
    IconData icon,
    String title,
    String value,
    Color color,
  ) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor:
              color.withOpacity(0.2),
          child: Icon(
            icon,
            color: color,
          ),
        ),
        title: Text(title),
        subtitle: Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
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
                      "Student Profile",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight:
                            FontWeight.bold,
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

                          const CircleAvatar(
                            radius: 60,
                            backgroundColor:
                                Color(0xFF1565C0),
                            child: Icon(
                              Icons.person,
                              size: 70,
                              color: Colors.white,
                            ),
                          ),

                          const SizedBox(height: 20),

                          Text(
                            username,
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 5),

                          Text(
                            email,
                            style: const TextStyle(
                              color: Colors.grey,
                              fontSize: 16,
                            ),
                          ),

                          const SizedBox(height: 25),

                          profileTile(
                            Icons.person,
                            "Username",
                            username,
                            Colors.blue,
                          ),

                          profileTile(
                            Icons.email,
                            "Email",
                            email,
                            Colors.purple,
                          ),

                          profileTile(
                            Icons.school,
                            "Department",
                            "Computer Science",
                            Colors.green,
                          ),

                          profileTile(
                            Icons.calendar_month,
                            "Semester",
                            "7",
                            Colors.orange,
                          ),

                          profileTile(
                            Icons.badge,
                            "Register Number",
                            "22CS001",
                            Colors.teal,
                          ),

                          profileTile(
                            Icons.phone,
                            "Phone",
                            "+91 9876543210",
                            Colors.red,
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