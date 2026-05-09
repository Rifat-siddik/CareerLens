import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'login_screen.dart'; // অনবোর্ডিং শেষে লগইন স্ক্রিনে পাঠানোর জন্য

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> onboardingData = [
    {
      "title": "Welcome to CareerLens",
      "desc": "আপনার রিজিউম এনালাইসিস করে ক্যারিয়ারে এক ধাপ এগিয়ে যান।",
      "icon": "📄"
    },
    {
      "title": "Custom ML Insights",
      "desc": "আমাদের কাস্টম-ট্রেইনড ইঞ্জিন আপনার রেজ্যুমে যাচাই করে নিখুঁত ইন্ডাস্ট্রি-স্ট্যান্ডার্ড ফিডব্যাক নিশ্চিত করবে।",
      "icon": "🤖"
    },
    {
      "title": "Ready to Start?",
      "desc": "এখনই আপনার পিডিএফ আপলোড করুন এবং ম্যাজিক দেখুন!",
      "icon": "🚀"
    },
  ];

  // অনবোর্ডিং শেষ হওয়ার লজিক
  void _completeOnboarding() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('seenOnboarding', true); // ডাটা সেভ হলো

    if (mounted) {
      // অনবোর্ডিং শেষে লগইন স্ক্রিনে পাঠানো হচ্ছে
      Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const LoginScreen())
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            controller: _controller,
            onPageChanged: (index) => setState(() => _currentPage = index),
            itemCount: onboardingData.length,
            itemBuilder: (context, index) => Padding(
              padding: const EdgeInsets.all(40.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(onboardingData[index]["icon"]!, style: const TextStyle(fontSize: 100)),
                  const SizedBox(height: 40),
                  Text(
                    onboardingData[index]["title"]!,
                    style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.indigoAccent),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    onboardingData[index]["desc"]!,
                    style: const TextStyle(fontSize: 18, color: Colors.grey),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),

          Positioned(
            bottom: 50,
            left: 20,
            right: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(
                  onPressed: () => _controller.jumpToPage(2),
                  child: const Text("SKIP"),
                ),
                Row(
                  children: List.generate(3, (index) => AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.only(right: 5),
                    height: 10,
                    width: _currentPage == index ? 20 : 10,
                    decoration: BoxDecoration(
                      color: _currentPage == index ? Colors.blueAccent : Colors.grey,
                      borderRadius: BorderRadius.circular(5),
                    ),
                  )),
                ),
                IconButton(
                  onPressed: () {
                    if (_currentPage == 2) {
                      _completeOnboarding(); // আপডেট করা ফাংশন
                    } else {
                      _controller.nextPage(duration: const Duration(milliseconds: 500), curve: Curves.ease);
                    }
                  },
                  icon: Icon(_currentPage == 2 ? Icons.check_circle : Icons.arrow_forward, size: 40, color: Colors.indigoAccent),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}