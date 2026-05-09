import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'onboarding_screen.dart';
import 'login_screen.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // WidgetsBinding ব্যবহার করা হয়েছে যাতে ফ্রেম পুরোপুরি লোড হওয়ার পর নেভিগেশন শুরু হয়
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _navigateToNext();
    });
  }

  void _navigateToNext() async {
    // ২ সেকেন্ড সময় দিবে লোগো দেখার জন্য
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      bool seenOnboarding = prefs.getBool('seenOnboarding') ?? false;

      if (!mounted) return;

      if (seenOnboarding) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const LoginScreen()),
        );
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const OnboardingScreen()),
        );
      }
    } catch (e) {
      // যদি কোনো কারণে SharedPreferences এ সমস্যা হয়, তবে ডিফল্টভাবে লগইনে পাঠাবে
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const LoginScreen()),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ব্যাকগ্রাউন্ড কালার নীল দেওয়া আছে যাতে ব্ল্যাক স্ক্রিন না আসে
      backgroundColor: Colors.indigoAccent,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          color: Colors.indigoAccent, // নিশ্চিত করার জন্য আবার দেওয়া হলো
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/icon.png',
              height: 120,
              width: 120,
              // যদি ইমেজ লোড না হয় তবে আইকন দেখাবে
              errorBuilder: (context, error, stackTrace) => const Icon(
                  Icons.auto_awesome,
                  size: 100,
                  color: Colors.white
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "CareerLens",
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 50),
            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}