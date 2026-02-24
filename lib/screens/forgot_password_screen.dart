// lib/screens/forgot_password_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/reusable_widgets.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),

              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.arrow_back_ios_new_rounded,
                    size: 20,
                    color: Color(0xFF1C1C1C),
                  ),
                ),
              ),

              const SizedBox(height: 32),

              Text(
                'ភ្លេចពាក្យសម្ងាត់?',
                style: GoogleFonts.bayon(
                  fontSize: 32,
                  color: const Color(0xFF0D2A5C),
                  height: 1.1,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                'បញ្ចូលអ៊ីមែល ឬលេខទូរស័ព្ទរបស់អ្នក យើងនឹងផ្ញើលេខកូដផ្លាស់ប្តូរ',
                style: GoogleFonts.kantumruyPro(
                  fontSize: 16,
                  color: const Color(0xFF6B6B6B),
                ),
              ),

              const SizedBox(height: 48),

              Text(
                'អ៊ីមែល ឬលេខទូរស័ព្ទ',
                style: GoogleFonts.kantumruyPro(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF1C1C1C),
                ),
              ),

              const SizedBox(height: 8),

              TextField(
                decoration: InputDecoration(
                  hintText: 'ឧ. visal.sok@gmail.com ឬ 012 345 678',
                ),
              ),

              const Spacer(),

              PrimaryButton(
                text: 'ផ្ញើលេខកូដ',
                onPressed: () => Navigator.pushNamed(context, '/reset-password'),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}