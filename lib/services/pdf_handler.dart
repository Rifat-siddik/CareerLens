import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';

class PDFHandler {
  /// এই ফাংশনটি ইউজারকে ফাইল সিলেক্ট করতে দেবে এবং সরাসরি টেক্সট রিটার্ন করবে।
  static Future<String?> pickAndExtractText() async {
    try {
      // ১. ফাইল পিকার দিয়ে পিডিএফ সিলেক্ট করা
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf'],
      );

      // ২. ইউজার যদি ফাইল সিলেক্ট না করে ব্যাক করে
      if (result == null || result.files.single.path == null) {
        return null;
      }

      final File file = File(result.files.single.path!);

      // ৩. পিডিএফ ডকুমেন্ট লোড করা
      final List<int> bytes = await file.readAsBytes();
      final PdfDocument document = PdfDocument(inputBytes: bytes);

      // ৪. টেক্সট এক্সট্রাকশন
      String text = PdfTextExtractor(document).extractText();

      // ৫. মেমোরি রিলিজ
      document.dispose();

      // ৬. টেক্সট ক্লিনিং (অপ্রয়োজনীয় স্পেস এবং নিউ-লাইন সরানো)
      String cleanedText = text.replaceAll(RegExp(r'\s+'), ' ').trim();

      if (cleanedText.isEmpty) {
        return "Error: পিডিএফ থেকে কোনো লেখা পাওয়া যায়নি। এটি কি স্ক্যান করা ছবি?";
      }

      print("Success: Extracted ${cleanedText.length} characters.");
      return cleanedText;

    } catch (e) {
      print("Detailed PDF Extraction Error: $e");
      return "Error: পিডিএফটি পড়তে সমস্যা হয়েছে। নিশ্চিত করুন ফাইলটি পাসওয়ার্ড লকড নয়।";
    }
  }
}