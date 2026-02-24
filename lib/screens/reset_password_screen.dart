// lib/screens/reset_password_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/reusable_widgets.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key});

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
                'កំណត់ពាក្យសម្ងាត់ថ្មី',
                style: GoogleFonts.bayon(
                  fontSize: 32,
                  color: const Color(0xFF0D2A5C),
                  height: 1.1,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                'បញ្ចូលពាក្យសម្ងាត់ថ្មី និងបញ្ជាក់ម្តងទៀត',
                style: GoogleFonts.kantumruyPro(
                  fontSize: 16,
                  color: const Color(0xFF6B6B6B),
                ),
              ),

              const SizedBox(height: 48),

              Text(
                'ពាក្យសម្ងាត់ថ្មី',
                style: GoogleFonts.kantumruyPro(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF1C1C1C),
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

              Text(
                'បញ្ជាក់ពាក្យសម្ងាត់',
                style: GoogleFonts.kantumruyPro(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF1C1C1C),
                ),
              ),

              const SizedBox(height: 8),

              TextField(
                obscureText: true,
                decoration: const InputDecoration(
                  hintText: '●●●●●●●●',
                ),
              ),

              const Spacer(),

              PrimaryButton(
                text: 'ផ្លាស់ប្តូរពាក្យសម្ងាត់',
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('ពាក្យសម្ងាត់ត្រូវបានផ្លាស់ប្តូរ')),
                  );
                  Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
                },
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}