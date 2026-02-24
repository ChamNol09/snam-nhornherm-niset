// lib/screens/contact_support_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/reusable_widgets.dart';

class ContactSupportScreen extends StatelessWidget {
  const ContactSupportScreen({super.key});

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
                    'ទាក់ទងជំនួយ',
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
                  Text(
                    'មានបញ្ហាក្នុងការប្រើប្រាស់ ឬត្រូវការជំនួយបន្ថែម? ក្រុមការងារយើងរីករាយនឹងជួយអ្នកជានិច្ច។',
                    style: GoogleFonts.kantumruyPro(
                      fontSize: 15,
                      color: const Color(0xFF6B6B6B),
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 28),

                  // Contact Options
                  _buildContactOption(
                    icon: Icons.phone_rounded,
                    title: 'លេខទូរស័ព្ទ',
                    subtitle: '012 345 678 (8:00ព្រឹក - 5:00ល្ងាច)',
                    onTap: () {},
                  ),
                  const SizedBox(height: 12),
                  _buildContactOption(
                    icon: Icons.email_rounded,
                    title: 'អ៊ីមែល',
                    subtitle: 'support@studenthoms.com',
                    onTap: () {},
                  ),
                  const SizedBox(height: 12),
                  _buildContactOption(
                    icon: Icons.chat_bubble_rounded,
                    title: 'ផ្ញើសារ (Live Chat)',
                    subtitle: 'ឆ្លើយតបក្នុងរយៈពេល ៥ នាទី',
                    onTap: () {},
                  ),

                  const SizedBox(height: 36),

                  // Send Message Form
                  Text(
                    'ផ្ញើសារមកយើង',
                    style: GoogleFonts.kantumruyPro(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    decoration: const InputDecoration(
                      labelText: 'ឈ្មោះ',
                    ),
                    controller: TextEditingController(text: 'សុខ វិសាល'),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    maxLines: 5,
                    decoration: const InputDecoration(
                      labelText: 'សាររបស់អ្នក',
                      hintText: 'សូមសរសេរអំពីបញ្ហារបស់អ្នក...',
                    ),
                  ),
                  const SizedBox(height: 24),
                  PrimaryButton(
                    text: 'ផ្ញើសារ',
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('សារត្រូវបានផ្ញើ')),
                      );
                      Navigator.pop(context);
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactOption({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFE5E5E5)),
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: const Color(0xFF0D2A5C).withOpacity(0.08),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: const Color(0xFF0D2A5C)),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.kantumruyPro(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: GoogleFonts.kantumruyPro(
                      fontSize: 13,
                      color: const Color(0xFF6B6B6B),
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded, color: Color(0xFF9CA3AF)),
          ],
        ),
      ),
    );
  }
}