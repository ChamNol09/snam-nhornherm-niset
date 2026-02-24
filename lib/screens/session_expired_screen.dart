// lib/screens/session_expired_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/reusable_widgets.dart';

class SessionExpiredScreen extends StatelessWidget {
  const SessionExpiredScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 96,
                  height: 96,
                  decoration: BoxDecoration(
                    color: const Color(0xFFA32020).withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.lock_clock_rounded,
                    size: 52,
                    color: Color(0xFFA32020),
                  ),
                ),
                const SizedBox(height: 32),
                Text(
                  'សម័យកាលផុតកំណត់',
                  style: GoogleFonts.bayon(
                    fontSize: 26,
                    color: const Color(0xFF0D2A5C),
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                Text(
                  'សម័យកាលនៃការចូលប្រើប្រាស់របស់អ្នកត្រូវបានផុតកំណត់។ សូមចូលគណនីឡើងវិញដើម្បីបន្តប្រើប្រាស់។',
                  style: GoogleFonts.kantumruyPro(
                    fontSize: 15,
                    color: const Color(0xFF6B6B6B),
                    height: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 48),
                PrimaryButton(
                  text: 'ចូលគណនីឡើងវិញ',
                  onPressed: () => Navigator.pushReplacementNamed(context, '/login'),
                ),
                const SizedBox(height: 16),
                SecondaryButton(
                  text: 'ត្រឡប់ទៅទំព័រដើម',
                  onPressed: () => Navigator.pushReplacementNamed(context, '/student-home'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}