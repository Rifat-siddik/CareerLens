import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'firebase_options.dart';

import 'screens/splash_screen.dart';
import 'screens/home_screen.dart';

void main() async {
  // এটি নিশ্চিত করে যে উইজেট বাইন্ডিং ঠিকভাবে হয়েছে
  WidgetsFlutterBinding.ensureInitialized();

  // ফায়ারবেস বা অন্যান্য সার্ভিস ব্যাকগ্রাউন্ডে লোড করুন
  try {
    await Firebase.initializeApp();
  } catch (e) {
    debugPrint("Initialization Error: $e");
  }

  runApp(const CareerLensApp ());
}

class CareerLens extends StatelessWidget {
  const CareerLensApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CareerLens AI',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blueAccent,
        // অ্যাপের ডিফল্ট ব্যাকগ্রাউন্ড সাদা করা হলো
        scaffoldBackgroundColor: Colors.white,
      ),
      // সরাসরি কন্টেইনার দিয়ে র‍্যাপ করা হলো যাতে ব্ল্যাক স্ক্রিন না আসে
      home: Container(
        color: Colors.white,
        child: const AuthGate(),
      ),
    );
  }
}

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        // কানেকশন চেক করার সময় সাদা স্ক্রিন দেখাবে
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            backgroundColor: Colors.white,
            body: Center(
              child: CircularProgressIndicator(color: Colors.blueAccent),
            ),
          );
        }

        // ইউজার লগইন থাকলে হোম
        if (snapshot.hasData && snapshot.data != null) {
          return  HomeScreen();
        }

        // লগইন না থাকলে স্প্ল্যাশ স্ক্রিন
        return const SplashScreen();
      },
    );
  }
}