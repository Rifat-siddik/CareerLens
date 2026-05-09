import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:intl/intl.dart'; // তারিখ ফরম্যাট করার জন্য

class HistoryScreen extends StatelessWidget {
  final String uid = FirebaseAuth.instance.currentUser!.uid;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder<QuerySnapshot>(
        // 'scans' নামে একটি সাব-কালেকশন থেকে ডাটা নেওয়া হচ্ছে
        stream: FirebaseFirestore.instance
            .collection('resumes')
            .doc(uid)
            .collection('scans')
            .orderBy('timestamp', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text("এখনো কোনো স্ক্যান করা হয়নি।"),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(15),
            itemCount: snapshot.data!.docs.length,
            itemBuilder: (context, index) {
              var scan = snapshot.data!.docs[index];
              DateTime date = (scan['timestamp'] as Timestamp).toDate();
              String formattedDate = DateFormat('dd MMM yyyy, hh:mm a').format(date);

              return Card(
                elevation: 3,
                margin: const EdgeInsets.only(bottom: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.blueAccent.withOpacity(0.1),
                    child: const Icon(Icons.analytics, color: Colors.indigoAccent),
                  ),
                  title: Text(
                    "Score: ${scan['ats_score']}%",
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text("Category: ${scan['category']}\n$formattedDate"),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    // এখানে ক্লিক করলে বিস্তারিত রেজাল্ট দেখানোর লজিক দেওয়া যাবে
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}