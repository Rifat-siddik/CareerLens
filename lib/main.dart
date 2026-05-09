import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:careerlens/screens/main_wrapper.dart';
import 'screens/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp();
  } catch (e) {
    debugPrint("Initialization Error: $e");
  }
  runApp(const CareerLens());
}

class CareerLens extends StatelessWidget {
  const CareerLens({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CareerLens AI',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigoAccent,
      ),
      // সরাসরি AuthGate কল করা হলো যাতে লগইন স্ট্যাটাস অনুযায়ী স্ক্রিন দেখায়
      home: const AuthGate(),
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
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            backgroundColor: Colors.white,
            body: Center(
              child: CircularProgressIndicator(color: Colors.indigoAccent),
            ),
          );
        }

        // ইউজার লগইন থাকলে MainWrapper (যা আপনার নতুন অ্যাস্থেটিক ডিজাইন হোল্ড করবে)
        if (snapshot.hasData && snapshot.data != null) {
          return MainWrapper();
        }

        // লগইন না থাকলে স্প্ল্যাশ স্ক্রিন
        return const SplashScreen();
      },
    );
  }
}