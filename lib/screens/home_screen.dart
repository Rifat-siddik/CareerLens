import 'package:flutter/material.dart';
import '../services/pdf_handler.dart';
import '../services/ml_service.dart';
import '../services/pdf_handler.dart';
class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final MLService _mlService = MLService();
  String _feedback = "আপনার রেজ্যুমে (PDF) আপলোড করে এআই এনালাইসিস দেখুন";
  double _score = 0;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _mlService.initializeModel(); // অ্যাপ ওপেন হলে মডেল রেডি হবে
  }

  Future<void> _handleUpload() async {
    setState(() => _isLoading = true);

    try {
      // ১. PDF থেকে টেক্সট বের করা
      String? text = await PDFHandler.pickAndExtractText();

      if (text != null && text.isNotEmpty) {
        // ২. মডেল দিয়ে প্রেডিকশন
        String result = await _mlService.predictResume(text);

        setState(() {
          _feedback = "আপনার রেজ্যুমেটি '$result' ক্যাটাগরির জন্য উপযুক্ত।";
          _score = 85; // উদাহরণস্বরূপ স্কোর
        });
      }
    } catch (e) {
      setState(() => _feedback = "Error: $e");
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("CareerLens AI Analyzer"), centerTitle: true),
      body: Column(
        children: [
          SizedBox(height: 40),
          // আপনার স্ক্রিনশটের মতো স্কোর সার্কেল
          Center(
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 200, height: 200,
                  child: CircularProgressIndicator(
                    value: _score / 100,
                    strokeWidth: 10,
                    backgroundColor: Colors.grey[200],
                  ),
                ),
                Text("${_score.toInt()}%", style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          SizedBox(height: 50),
          // ফিডব্যাক কার্ড
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.blueGrey[50],
                borderRadius: BorderRadius.circular(15),
              ),
              child: Text(_feedback, textAlign: TextAlign.center),
            ),
          ),
          Spacer(),
          // আপলোড বাটন
          Padding(
            padding: EdgeInsets.all(20),
            child: ElevatedButton.icon(
              onPressed: _isLoading ? null : _handleUpload,
              icon: Icon(Icons.file_upload),
              label: Text("Upload Resume (PDF)"),
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 60),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}