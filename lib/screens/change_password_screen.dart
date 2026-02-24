// lib/screens/change_password_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/reusable_widgets.dart';

class ChangePasswordScreen extends StatelessWidget {
  const ChangePasswordScreen({super.key});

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
                    'ប្តូរពាក្យសម្ងាត់',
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
                  // Current Password
                  Text(
                    'ពាក្យសម្ងាត់បច្ចុប្បន្ន',
                    style: GoogleFonts.kantumruyPro(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    obscureText: true,
                    decoration: const InputDecoration(
                      hintText: '●●●●●●●●',
                    ),
                  ),

                  const SizedBox(height: 24),

                  // New Password
                  Text(
                    'ពាក្យសម្ងាត់ថ្មី',
                    style: GoogleFonts.kantumruyPro(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    obscureText: true,
                    decoration: const InputDecoration(
                      hintText: '●●●●●●●●',
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'ត្រូវមានយ៉ាងតិច ៨ តួអក្សរ',
                    style: GoogleFonts.kantumruyPro(
                      fontSize: 12,
                      color: const Color(0xFF6B6B6B),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Confirm New Password
                  Text(
                    'បញ្ជាក់ពាក្យសម្ងាត់ថ្មី',
                    style: GoogleFonts.kantumruyPro(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    obscureText: true,
                    decoration: const InputDecoration(
                      hintText: '●●●●●●●●',
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Forgot link
                  Align(
                    alignment: Alignment.centerRight,
                    child: GestureDetector(
                      onTap: () => Navigator.pushNamed(context, '/forgot-password'),
                      child: Text(
                        'ភ្លេចពាក្យសម្ងាត់?',
                        style: GoogleFonts.kantumruyPro(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFFA32020),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Save Button
          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Color(0xFFE5E5E5))),
            ),
            child: PrimaryButton(
              text: 'រក្សាទុក',
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('ពាក្យសម្ងាត់ត្រូវបានផ្លាស់ប្តូរ')),
                );
                Navigator.pop(context);
              },
            ),
          ),
        ],
      ),
    );
  }
}