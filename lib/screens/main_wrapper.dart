import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart'; // এই লাইনটি যোগ করুন
import 'package:firebase_auth/firebase_auth.dart';    // এই লাইনটি যোগ করুন
import 'package:careerlens/screens/home_screen.dart';
import 'package:careerlens/screens/resume_builder_screen.dart';
import 'package:careerlens/screens/profile_screen.dart';
import 'package:careerlens/screens/history_screen.dart';

class MainWrapper extends StatefulWidget {
  @override
  _MainWrapperState createState() => _MainWrapperState();
}

class _MainWrapperState extends State<MainWrapper> {
  int _selectedIndex = 0;

  // স্ক্রিনগুলোর লিস্ট আপডেট করা হলো
  final List<Widget> _pages = [
    HomeScreen(),
    HistoryScreen(), // ২ নম্বর ইনডেক্সে এটি দিন
    ResumeBuilderScreen(),
    ProfileScreen(),
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true, // ফ্লোটিং বাটন এবং নেভিগেশনের লুক সুন্দর করার জন্য
// main_wrapper.dart এর AppBar অংশটি রিপ্লেস করুন
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: StreamBuilder<DocumentSnapshot>(
          stream: FirebaseFirestore.instance
              .collection('resumes')
              .doc(FirebaseAuth.instance.currentUser!.uid)
              .snapshots(),
          builder: (context, snapshot) {
            String displayName = "CareerLens AI"; // ডিফল্ট নাম
            if (snapshot.hasData && snapshot.data!.exists) {
              var data = snapshot.data!.data() as Map<String, dynamic>;
              // personal_info এর ভেতর থেকে fullName বের করা
              displayName = "Hi, ${data['personal_info']?['fullName']?.split(' ')[0] ?? "User"}";
            }
            return Text(
              displayName,
              style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
            );
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.black),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("কোনো নতুন নোটিফিকেশন নেই"))
              );
            },
          ),
          GestureDetector(
            onTap: () {
              setState(() {
                _selectedIndex = 3; // প্রোফাইল পেজে নিয়ে যাবে
              });
            },
            child: const Padding(
              padding: EdgeInsets.only(right: 16),
              child: CircleAvatar(
                radius: 18,
                backgroundColor: Colors.indigoAccent,
                child: Icon(Icons.person, size: 20, color: Colors.white),
              ),
            ),
          ),
        ],
      ),

      // বর্তমানে সিলেক্ট করা পেইজটি দেখাবে
      body: _pages[_selectedIndex],

      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          boxShadow: [
            BoxShadow(color: Colors.black12, blurRadius: 10, spreadRadius: 1),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.indigoAccent,
          unselectedItemColor: Colors.grey,
          showSelectedLabels: true,
          showUnselectedLabels: false,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.dashboard_rounded), label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.history_rounded), label: "History"),
            BottomNavigationBarItem(icon: Icon(Icons.description_rounded), label: "Builder"),
            BottomNavigationBarItem(icon: Icon(Icons.person_outline_rounded), label: "Profile"),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        shape: const CircleBorder(),
        onPressed: () async {
          // এটি সরাসরি HomeScreen এর আপলোড মেথডকে কল করার জন্য হোম পেজে নিয়ে যাবে
          setState(() {
            _selectedIndex = 0;
          });
          // আপনি চাইলে এখানে সরাসরি ফাইল পিকার কল করতে পারেন যদি লজিকটি গ্লোবাল করেন
        },
        backgroundColor: Colors.indigoAccent,
        child: const Icon(Icons.document_scanner_rounded, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}