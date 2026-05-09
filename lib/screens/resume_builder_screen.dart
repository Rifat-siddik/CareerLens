import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ResumeBuilderScreen extends StatefulWidget {
  @override
  _ResumeBuilderScreenState createState() => _ResumeBuilderScreenState();
}

class _ResumeBuilderScreenState extends State<ResumeBuilderScreen> {
  final _formKey = GlobalKey<FormState>();

  // ১. পার্সোনাল ইনফো কন্ট্রোলার
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _fatherNameController = TextEditingController();
  final TextEditingController _motherNameController = TextEditingController();
  final TextEditingController _currentAddrController = TextEditingController();
  final TextEditingController _permAddrController = TextEditingController();
  final TextEditingController _nidController = TextEditingController();

  // ২. এডুকেশন কন্ট্রোলার
  final TextEditingController _universityController = TextEditingController();
  final TextEditingController _sscResultController = TextEditingController();
  final TextEditingController _hscResultController = TextEditingController();
  final TextEditingController _gradResultController = TextEditingController();
  final TextEditingController _mscResultController = TextEditingController();

  // ৩. প্রফেশনাল ইনফো ও স্কিল কন্ট্রোলার
  final TextEditingController _prevJobController = TextEditingController();
  final TextEditingController _companyTypeController = TextEditingController();
  final TextEditingController _skillsController = TextEditingController();
  final TextEditingController _activitiesController = TextEditingController();

  bool _isLoading = false;

  // ফায়ারবেসে অর্গানাইজড ভাবে ডেটা সেভ করার ফাংশন
  Future<void> _submitResumeData() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      try {
        final String? uid = FirebaseAuth.instance.currentUser?.uid;

        if (uid == null) throw "ইউজার লগইন নেই";

        await FirebaseFirestore.instance.collection('resumes').doc(uid).set({
          'personal_info': {
            'fullName': _nameController.text.trim(),
            'fatherName': _fatherNameController.text.trim(),
            'motherName': _motherNameController.text.trim(),
            'phone': _phoneController.text.trim(),
            'email': _emailController.text.trim(),
            'nid': _nidController.text.trim(),
            'currentAddress': _currentAddrController.text.trim(),
            'permanentAddress': _permAddrController.text.trim(),
          },
          'education': {
            'university': _universityController.text.trim(),
            'ssc_gpa': _sscResultController.text.trim(),
            'hsc_gpa': _hscResultController.text.trim(),
            'graduation_cgpa': _gradResultController.text.trim(),
            'msc_cgpa': _mscResultController.text.trim(),
          },
          'professional_info': {
            'previous_job': _prevJobController.text.trim(),
            'company_type': _companyTypeController.text.trim(),
            'skills': _skillsController.text.trim(),
            'extracurricular': _activitiesController.text.trim(),
          },
          'updatedAt': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("রেজুমে সফলভাবে অর্গানাইজড ফাইলে আপডেট হয়েছে!"), backgroundColor: Colors.green),
        );
      } catch (e) {
        debugPrint("Update Error: $e");
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error: $e"), backgroundColor: Colors.red),
        );
      } finally {
        if (mounted) setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),

              // --- ব্যক্তিগত তথ্য ---
              _buildSectionHeader("ব্যক্তিগত তথ্য", Icons.person_pin_rounded),
              _buildTextField(_nameController, "পুরো নাম", Icons.person, "নাম"),
              _buildTextField(_fatherNameController, "পিতার নাম", Icons.family_restroom, "পিতার নাম"),
              _buildTextField(_motherNameController, "মাতার নাম", Icons.woman, "মাতার নাম"),
              _buildTextField(_phoneController, "ফোন নম্বর", Icons.phone, "017xxxxxxxx", keyboardType: TextInputType.phone),
              _buildTextField(_emailController, "ইমেল", Icons.email, "example@mail.com", keyboardType: TextInputType.emailAddress),
              _buildTextField(_nidController, "জাতীয় পরিচয়পত্র (NID)", Icons.badge, "NID নম্বর"),
              _buildTextField(_currentAddrController, "বর্তমান ঠিকানা", Icons.home, "ঠিকানা লিখুন", maxLines: 2),
              _buildTextField(_permAddrController, "স্থায়ী ঠিকানা", Icons.location_on, "স্থায়ী ঠিকানা", maxLines: 2),

              // --- শিক্ষাগত যোগ্যতা ---
              _buildSectionHeader("শিক্ষাগত যোগ্যতা", Icons.school),
              _buildTextField(_universityController, "বিশ্ববিদ্যালয় / কলেজ", Icons.account_balance, "বিশ্ববিদ্যালয়ের নাম"),
              Row(
                children: [
                  Expanded(child: _buildTextField(_sscResultController, "SSC GPA", Icons.grade, "5.00", keyboardType: TextInputType.number)),
                  const SizedBox(width: 10),
                  Expanded(child: _buildTextField(_hscResultController, "HSC GPA", Icons.grade, "5.00", keyboardType: TextInputType.number)),
                ],
              ),
              Row(
                children: [
                  Expanded(child: _buildTextField(_gradResultController, "Graduation CGPA", Icons.history_edu, "4.00", keyboardType: TextInputType.number)),
                  const SizedBox(width: 10),
                  Expanded(child: _buildTextField(_mscResultController, "MSc CGPA (ঐচ্ছিক)", Icons.workspace_premium, "4.00", keyboardType: TextInputType.number, isRequired: false)),
                ],
              ),

              // --- প্রফেশনাল তথ্য ---
              _buildSectionHeader("পেশাগত ও অন্যান্য তথ্য", Icons.work),
              _buildTextField(_prevJobController, "পূর্ববর্তী কাজের এরিয়া", Icons.category, "যেমন: Mobile App Developer"),
              _buildTextField(_companyTypeController, "কোম্পানির ধরন", Icons.business, "যেমন: IT Company"),
              _buildTextField(_skillsController, "স্কিলসমূহ (কমা দিয়ে লিখুন)", Icons.code, "যেমন: Flutter, Firebase, Java", maxLines: 3),
              _buildTextField(_activitiesController, "অতিরিক্ত কার্যক্রম", Icons.auto_awesome, "অ্যাক্টিভিটি লিখুন", maxLines: 2),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigoAccent,
                    elevation: 5,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: _isLoading ? null : _submitResumeData,
                  child: _isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text("সব তথ্য জমা দিন", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(height: 100), // স্ক্রল স্পেসের জন্য
            ],
          ),
        ),
      ),
    );
  }

  // সেকশন হেডার উইজেট
  Widget _buildSectionHeader(String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Row(
        children: [
          Icon(icon, color: Colors.indigoAccent, size: 28),
          const SizedBox(width: 10),
          Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.indigoAccent)),
          const Expanded(child: Divider(thickness: 1.5, indent: 10, color: Colors.indigoAccent)),
        ],
      ),
    );
  }

  // ইনপুট ফিল্ডের জন্য রিইউজেবল উইজেট
  Widget _buildTextField(TextEditingController controller, String label, IconData icon, String hint, {int maxLines = 1, TextInputType keyboardType = TextInputType.text, bool isRequired = true}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          prefixIcon: Icon(icon, color: Colors.indigoAccent),
          filled: true,
          fillColor: Colors.grey[50],
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          focusedBorder: OutlineInputBorder(borderSide: const BorderSide(color: Colors.indigoAccent, width: 2), borderRadius: BorderRadius.circular(12)),
        ),
        validator: (value) {
          if (isRequired && (value == null || value.isEmpty)) {
            return "এই ঘরটি পূরণ করা আবশ্যক";
          }
          return null;
        },
      ),
    );
  }
}