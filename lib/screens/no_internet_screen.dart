// lib/screens/no_internet_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/reusable_widgets.dart';

class NoInternetScreen extends StatelessWidget {
  const NoInternetScreen({super.key});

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
                // Icon
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: const Color(0xFFA32020).withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.wifi_off_rounded,
                    size: 58,
                    color: Color(0xFFA32020),
                  ),
                ),
                const SizedBox(height: 32),

                Text(
                  'គ្មានអ៊ីនធឺណិត',
                  style: GoogleFonts.bayon(
                    fontSize: 26,
                    color: const Color(0xFF0D2A5C),
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 12),

                Text(
                  'សូមពិនិត្យការតភ្ជាប់អ៊ីនធឺណិតរបស់អ្នក ហើយព្យាយាមម្តងទៀត',
                  style: GoogleFonts.kantumruyPro(
                    fontSize: 15,
                    color: const Color(0xFF6B6B6B),
                    height: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 48),

                PrimaryButton(
                  text: 'ព្យាយាមម្តងទៀត',
                  onPressed: () {
                    // Mock retry - navigate back or refresh
                    Navigator.pop(context);
                  },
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