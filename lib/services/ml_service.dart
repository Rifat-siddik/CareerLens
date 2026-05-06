import 'dart:io';
import 'package:firebase_ml_model_downloader/firebase_ml_model_downloader.dart';
import 'package:tflite_flutter/tflite_flutter.dart';

class MLService {
  Interpreter? _interpreter;
  List<String>? _labels;

  // ফায়ারবেস থেকে মডেল লোড করা
  Future<void> initializeModel() async {
    try {
      final model = await FirebaseModelDownloader.instance.getModel(
        "resume_expert_model", // Firebase Console-এ দেওয়া নাম
        FirebaseModelDownloadType.localModelUpdateInBackground,
      );

      _interpreter = Interpreter.fromFile(model.file);
      print("Model initialized successfully");
    } catch (e) {
      print("Error initializing model: $e");
    }
  }

  // রেজ্যুমে প্রেডিক্ট করা
  Future<String> predictResume(String text) async {
    if (_interpreter == null) return "Model not ready";

    // এখানে আপনার TF-IDF লজিক বা টেক্সট টু ভেক্টর কনভার্সন করতে হবে
    // আপাতত একটি ডামি ইনপুট স্ট্রাকচার (আপনার মডেলের ইনপুট শেপ অনুযায়ী)
    var input = _processText(text);
    var output = List<double>.filled(24, 0).reshape([1, 24]);
    _interpreter!.run(input, output);

    // আউটপুট থেকে সর্বোচ্চ ভ্যালু বের করা
    return _getCategoryFromOutput(output);
  }

  // টেক্সটকে সংখ্যায় রূপান্তর (আপনার পাইথন TF-IDF ভোকাবুলারি অনুযায়ী)
  List<double> _processText(String text) {
    // এখানে আপনার পিসিতে তৈরি করা টিএফ-আইডিএফ লজিক বসাতে হবে
    return List.filled(5000, 0.1);
  }

  String _getCategoryFromOutput(List<dynamic> output) {
    // আউটপুট ইনডেক্স থেকে ক্যাটাগরি নাম রিটার্ন করা
    return "Accountant";
  }
}