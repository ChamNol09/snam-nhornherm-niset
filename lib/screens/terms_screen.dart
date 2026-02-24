// lib/screens/terms_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});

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
                    'លក្ខខណ្ឌប្រើប្រាស់',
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
                    'ការប្រើប្រាស់សេវាកម្ម',
                    style: GoogleFonts.bayon(
                      fontSize: 18,
                      color: const Color(0xFF0D2A5C),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'ដោយប្រើប្រាស់កម្មវិធីស្នាមញញឹមនិស្សិត អ្នកយល់ព្រមនឹងលក្ខខណ្ឌទាំងនេះ។ សូមអានដោយយកចិត្តទុកដាក់។',
                    style: GoogleFonts.kantumruyPro(
                      fontSize: 15,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 32),

                  _buildSection(
                    '1. គណនីនិងសុវត្ថិភាព',
                    'អ្នកត្រូវបានទទួលខុសត្រូវលើព័ត៌មានគណនីរបស់អ្នក។ កុំចែករំលែកពាក្យសម្ងាត់។',
                  ),
                  const SizedBox(height: 24),

                  _buildSection(
                    '2. ការផ្សព្វផ្សាយ',
                    'ម្ចាស់ផ្ទះត្រូវផ្តល់ព័ត៌មានពិត។ រូបភាពត្រូវតែជារូបភាពពិតនៃទ្រព្យសម្បត្តិ។',
                  ),
                  const SizedBox(height: 24),

                  _buildSection(
                    '3. ការទូទាត់និងការកក់',
                    'ការទូទាត់ត្រូវធ្វើតាមវិធីសុវត្ថិភាព។ យើងមិនទទួលខុសត្រូវលើការខូចខាតណាមួយទេ។',
                  ),
                  const SizedBox(height: 24),

                  _buildSection(
                    '4. ការលុបគណនី',
                    'អ្នកអាចលុបគណនីបានគ្រប់ពេល។ ទិន្នន័យនឹងត្រូវបានលុបចោលក្នុងរយៈពេល ៣០ ថ្ងៃ។',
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