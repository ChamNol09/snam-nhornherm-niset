// lib/screens/help_center_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/reusable_widgets.dart';

class HelpCenterScreen extends StatelessWidget {
  const HelpCenterScreen({super.key});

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
                    'មជ្ឈមណ្ឌលជំនួយ',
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
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Search
                  TextField(
                    decoration: InputDecoration(
                      hintText: 'តើអ្នកត្រូវការជំនួយអ្វី?',
                      prefixIcon: const Icon(Icons.search, color: Color(0xFF9CA3AF)),
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Popular Topics
                  Text(
                    'ប្រធានបទពេញនិយម',
                    style: GoogleFonts.kantumruyPro(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () => Navigator.pushNamed(context, '/faq'),
                          child: Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: const Color(0xFF0D2A5C).withOpacity(0.05),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: const Color(0xFF0D2A5C).withOpacity(0.1)),
                            ),
                            child: Column(
                              children: [
                                const Icon(Icons.question_answer_rounded, size: 32, color: Color(0xFF0D2A5C)),
                                const SizedBox(height: 12),
                                Text(
                                  'សំណួរញឹកញាប់',
                                  style: GoogleFonts.kantumruyPro(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: const Color(0xFF0D2A5C),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: GestureDetector(
                          onTap: () => Navigator.pushNamed(context, '/contact-support'),
                          child: Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: const Color(0xFF10B981).withOpacity(0.05),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: const Color(0xFF10B981).withOpacity(0.1)),
                            ),
                            child: Column(
                              children: [
                                const Icon(Icons.support_agent_rounded, size: 32, color: Color(0xFF10B981)),
                                const SizedBox(height: 12),
                                Text(
                                  'ទាក់ទងមកយើង',
                                  style: GoogleFonts.kantumruyPro(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: const Color(0xFF10B981),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 32),

                  // Quick Links
                  Text(
                    'សំណួរដែលសួរញឹកញាប់',
                    style: GoogleFonts.kantumruyPro(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildQuickLink('របៀបកក់បន្ទប់', () => Navigator.pushNamed(context, '/faq')),
                  _buildQuickLink('របៀបក្លាយជាម្ចាស់ផ្ទះ', () => Navigator.pushNamed(context, '/faq')),
                  _buildQuickLink('សុវត្ថិភាព និងគោលការណ៍', () => Navigator.pushNamed(context, '/faq')),
                  _buildQuickLink('លក្ខខណ្ឌនៃការប្រើប្រាស់', () => Navigator.pushNamed(context, '/terms')),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickLink(String title, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFFE5E5E5)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: GoogleFonts.kantumruyPro(fontSize: 15),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              color: Color(0xFF9CA3AF),
            ),
          ],
        ),
      ),
    );
  }
}