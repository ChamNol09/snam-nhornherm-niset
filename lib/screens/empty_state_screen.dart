// lib/screens/empty_state_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class EmptyStateScreen extends StatelessWidget {
  const EmptyStateScreen({super.key});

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
                Image.network(
                  'https://picsum.photos/id/1015/220/180',
                  width: 220,
                  height: 180,
                ),
                const SizedBox(height: 32),
                Text(
                  'មិនមានលទ្ធផល',
                  style: GoogleFonts.bayon(
                    fontSize: 24,
                    color: const Color(0xFF0D2A5C),
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                Text(
                  'សូមព្យាយាមស្វែងរកឡើងវិញ ឬផ្លាស់ប្តូរតម្រង',
                  style: GoogleFonts.kantumruyPro(
                    fontSize: 15,
                    color: const Color(0xFF6B6B6B),
                    height: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),
                GestureDetector(
                  onTap: () => Navigator.pushReplacementNamed(context, '/student-home'),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0D2A5C),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Text(
                      'ត្រឡប់ទៅទំព័រដើម',
                      style: GoogleFonts.kantumruyPro(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}