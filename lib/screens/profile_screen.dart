import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ProfileScreen extends StatelessWidget {
  final String uid = FirebaseAuth.instance.currentUser!.uid;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance.collection('resumes').doc(uid).snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || !snapshot.data!.exists) {
            return const Center(child: Text("কোনো প্রোফাইল ডেটা পাওয়া যায়নি। আগে বিল্ডারে তথ্য দিন।"));
          }

          var data = snapshot.data!.data() as Map<String, dynamic>;
          var personal = data['personal_info'] ?? {};
          var education = data['education'] ?? {};
          var professional = data['professional_info'] ?? {};

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                // ১. হেডার সেকশন
                const CircleAvatar(
                  radius: 50,
                  backgroundColor: Colors.indigoAccent,
                  child: Icon(Icons.person, size: 50, color: Colors.white),
                ),
                const SizedBox(height: 15),
                Text(personal['fullName'] ?? "Name Not Found",
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                Text(personal['email'] ?? "", style: const TextStyle(color: Colors.grey)),

                const Divider(height: 40, thickness: 1),

                // ২. এডুকেশন কার্ড
                _buildInfoCard("শিক্ষাগত তথ্য", [
                  "University: ${education['university'] ?? 'N/A'}",
                  "Graduation CGPA: ${education['graduation_cgpa'] ?? 'N/A'}",
                  "HSC GPA: ${education['hsc_gpa'] ?? 'N/A'}",
                  "SSC GPA: ${education['ssc_gpa'] ?? 'N/A'}",
                ], Icons.school),

                const SizedBox(height: 20),

                // ৩. স্কিল কার্ড
                _buildInfoCard("প্রফেশনাল স্কিল", [
                  "Skills: ${professional['skills'] ?? 'N/A'}",
                  "Job Area: ${professional['previous_job'] ?? 'N/A'}",
                ], Icons.work),

                const SizedBox(height: 30),

                // ৪. লগআউট বাটন
                ElevatedButton.icon(
                  onPressed: () => FirebaseAuth.instance.signOut(),
                  icon: const Icon(Icons.logout),
                  label: const Text("লগআউট করুন"),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red[50], foregroundColor: Colors.red),
                ),
                const SizedBox(height: 100),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildInfoCard(String title, List<String> infoList, IconData icon) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: Colors.indigoAccent),
                const SizedBox(width: 10),
                Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ],
            ),
            const Divider(),
            ...infoList.map((info) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Text(info, style: const TextStyle(fontSize: 15)),
            )).toList(),
          ],
        ),
      ),
    );
  }
}