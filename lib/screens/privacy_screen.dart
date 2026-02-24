// lib/screens/privacy_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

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
                    'គោលការណ៍ឯកជនភាព',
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
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'ការប្រមូលព័ត៌មាន',
                    style: GoogleFonts.bayon(
                      fontSize: 18,
                      color: const Color(0xFF0D2A5C),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'យើងប្រមូលព័ត៌មានផ្ទាល់ខ្លួនដូចជា ឈ្មោះ លេខទូរស័ព្ទ អ៊ីមែល និងទីតាំងសាកលវិទ្យាល័យ ដើម្បីផ្តល់សេវាកម្មដ៏ល្អបំផុត។',
                    style: GoogleFonts.kantumruyPro(
                      fontSize: 15,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 32),

                  _buildSection(
                    '1. ការប្រើប្រាស់ព័ត៌មាន',
                    'ព័ត៌មានរបស់អ្នកត្រូវបានប្រើប្រាស់សម្រាប់ការផ្សព្វផ្សាយ ការកក់ និងការទំនាក់ទំនងតែប៉ុណ្ណោះ។ យើងមិនលក់ ឬចែកចាយព័ត៌មានរបស់អ្នកទេ។',
                  ),
                  const SizedBox(height: 24),

                  _buildSection(
                    '2. សុវត្ថិភាព',
                    'យើងប្រើប្រាស់បច្ចេកវិទ្យាសុវត្ថិភាពកម្រិតខ្ពស់ដើម្បីការពារទិន្នន័យរបស់អ្នក។',
                  ),
                  const SizedBox(height: 24),

                  _buildSection(
                    '3. សិទ្ធិរបស់អ្នក',
                    'អ្នកអាចស្នើសុំមើល កែប្រែ ឬលុបព័ត៌មានផ្ទាល់ខ្លួនបានគ្រប់ពេលដោយទាក់ទងមកយើង។',
                  ),

                  const SizedBox(height: 40),

                  Text(
                    'ថ្ងៃធ្វើបច្ចុប្បន្នភាព៖ ២៣ កុម្ភៈ ២០២៦',
                    style: GoogleFonts.kantumruyPro(
                      fontSize: 12,
                      color: const Color(0xFF9CA3AF),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection(String title, String content) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.kantumruyPro(
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          content,
          style: GoogleFonts.kantumruyPro(
            fontSize: 14.5,
            height: 1.6,
            color: const Color(0xFF6B6B6B),
          ),
        ),
      ],
    );
  }
}