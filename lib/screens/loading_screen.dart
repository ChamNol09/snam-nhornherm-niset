// lib/screens/loading_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LoadingScreen extends StatelessWidget {
  const LoadingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(
                width: 56,
                height: 56,
                child: CircularProgressIndicator(
                  strokeWidth: 6,
                  valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF0D2A5C)),
                ),
              ),
              const SizedBox(height: 32),
              Text(
                'កំពុងផ្ទុក...',
                style: GoogleFonts.kantumruyPro(
                  fontSize: 16,
                  color: const Color(0xFF6B6B6B),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'សូមរង់ចាំបន្តិច',
                style: GoogleFonts.kantumruyPro(
                  fontSize: 13,
                  color: const Color(0xFF9CA3AF),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}