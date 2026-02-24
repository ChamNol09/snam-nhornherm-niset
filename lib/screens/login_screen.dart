// lib/screens/login_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/reusable_widgets.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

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
                'សូមស្វាគមន៍!',
                style: GoogleFonts.bayon(
                  fontSize: 32,
                  color: const Color(0xFF0D2A5C),
                  height: 1.1,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                'សូមបញ្ចូលព័ត៌មានដើម្បីចូលប្រើប្រាស់',
                style: GoogleFonts.kantumruyPro(
                  fontSize: 16,
                  color: const Color(0xFF6B6B6B),
                ),
              ),

              const SizedBox(height: 48),

              // Phone / Email
              Text(
                'លេខទូរស័ព្ទ ឬ អ៊ីមែល',
                style: GoogleFonts.kantumruyPro(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF1C1C1C),
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                decoration: InputDecoration(
                  hintText: '012 345 678',
                  prefixIcon: const Icon(
                    Icons.phone_android_rounded,
                    color: Color(0xFF9CA3AF),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Password
              Text(
                'ពាក្យសម្ងាត់',
                style: GoogleFonts.kantumruyPro(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF1C1C1C),
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                obscureText: true,
                decoration: InputDecoration(
                  hintText: '●●●●●●●●',
                  prefixIcon: const Icon(
                    Icons.lock_outline_rounded,
                    color: Color(0xFF9CA3AF),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // Forgot Password Link (added here)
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

              const SizedBox(height: 40),

              // Login Button
              PrimaryButton(
                text: 'ចូលគណនី',
                onPressed: () => Navigator.pushNamed(context, '/choose-role'),
              ),

              const Spacer(),

              // Register link
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'មិនទាន់មានគណនី? ',
                    style: GoogleFonts.kantumruyPro(
                      fontSize: 14,
                      color: const Color(0xFF6B6B6B),
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.pushNamed(context, '/register'),
                    child: Text(
                      'ចុះឈ្មោះនៅទីនេះ',
                      style: GoogleFonts.kantumruyPro(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF0D2A5C),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}