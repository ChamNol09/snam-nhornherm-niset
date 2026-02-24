// lib/screens/faq_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class FaqScreen extends StatelessWidget {
  const FaqScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.fromLTRB(16, 48, 16, 16),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(bottom: BorderSide(color: Color(0xFFE5E5E5))),
            ),
            child: Row(
              children: [
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back_ios_new_rounded),
                ),
                Expanded(
                  child: Text(
                    'សំណួរញឹកញាប់',
                    style: GoogleFonts.bayon(
                      fontSize: 20,
                      color: const Color(0xFF0D2A5C),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(width: 48),
              ],
            ),
          ),

          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                _buildFaqItem(
                  question: 'តើខ្ញុំត្រូវកក់បន្ទប់យ៉ាងដូចម្តេច?',
                  answer: 'អ្នកអាចស្វែងរកបន្ទប់ដែលអ្នកពេញចិត្ត បន្ទាប់មកចុចលើប៊ូតុង "ស្នើសុំកក់" នៅផ្នែកខាងក្រោម។ អ្នកត្រូវបំពេញព័ត៌មានលម្អិត ហើយម្ចាស់ផ្ទះនឹងទាក់ទងមកអ្នកវិញ។',
                ),
                const SizedBox(height: 12),
                _buildFaqItem(
                  question: 'តើសេវាកម្មនេះគិតថ្លៃដែរឬទេ?',
                  answer: 'សម្រាប់ការស្វែងរកបន្ទប់គឺឥតគិតថ្លៃសម្រាប់និស្សិត។ យើងគ្រាន់តែជាស្ពានតភ្ជាប់រវាងអ្នក និងម្ចាស់ផ្ទះប៉ុណ្ណោះ។',
                ),
                const SizedBox(height: 12),
                _buildFaqItem(
                  question: 'តើខ្ញុំអាចទាក់ទងម្ចាស់ផ្ទះដោយផ្ទាល់បានទេ?',
                  answer: 'បាទ/ចាស អ្នកអាចប្រើប្រាស់ប្រព័ន្ធសារ (Chat) នៅក្នុងកម្មវិធី ឬចុចលើប៊ូតុងទូរស័ព្ទដើម្បីហៅទៅម្ចាស់ផ្ទះដោយផ្ទាល់។',
                ),
                const SizedBox(height: 12),
                _buildFaqItem(
                  question: 'តើខ្ញុំអាចស្វែងរកដៃគូរួមបន្ទប់បានដោយរបៀបណា?',
                  answer: 'សូមចូលទៅកាន់ផ្នែក "ដៃគូរួមបន្ទប់" ពីទំព័រដើម។ អ្នកអាចបង្កើតប្រវត្តិរូបរបស់អ្នក និងស្វែងរកអ្នកដទៃដែលមានចំណូលចិត្តដូចគ្នា។',
                ),
              ],
            ),
          ),

          // Bottom Help
          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Color(0xFFE5E5E5))),
            ),
            child: Column(
              children: [
                Text(
                  'រកមិនឃើញចម្លើយដែលអ្នកចង់បាន?',
                  style: GoogleFonts.kantumruyPro(
                    fontSize: 13,
                    color: const Color(0xFF6B6B6B),
                  ),
                ),
                const SizedBox(height: 12),
                GestureDetector(
                  onTap: () => Navigator.pushNamed(context, '/contact-support'),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    decoration: BoxDecoration(
                      border: Border.all(color: const Color(0xFF0D2A5C)),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Center(
                      child: Text(
                        'ទាក់ទងផ្នែកជំនួយ',
                        style: GoogleFonts.kantumruyPro(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF0D2A5C),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFaqItem({required String question, required String answer}) {
    return ExpansionTile(
      title: Text(
        question,
        style: GoogleFonts.kantumruyPro(
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ),
      ),
      childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      children: [
        Text(
          answer,
          style: GoogleFonts.kantumruyPro(
            fontSize: 14,
            color: const Color(0xFF6B6B6B),
            height: 1.5,
          ),
        ),
      ],
      tilePadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: Color(0xFFE5E5E5)),
      ),
    );
  }
}