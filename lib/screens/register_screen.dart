// lib/screens/register_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/reusable_widgets.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  bool _agreedToTerms = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: SingleChildScrollView(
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
                'បង្កើតគណនីថ្មី',
                style: GoogleFonts.bayon(
                  fontSize: 32,
                  color: const Color(0xFF0D2A5C),
                  height: 1.1,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'សូមបំពេញព័ត៌មានខាងក្រោមដើម្បីបន្ត',
                style: GoogleFonts.kantumruyPro(
                  fontSize: 16,
                  color: const Color(0xFF6B6B6B),
                ),
              ),
              const SizedBox(height: 48),

              // Full Name
              Text(
                'គោត្តនាម និងនាម',
                style: GoogleFonts.kantumruyPro(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF1C1C1C),
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                decoration: const InputDecoration(
                  hintText: 'ឈ្មោះរបស់អ្នក',
                ),
              ),
              const SizedBox(height: 24),

              // Phone
              Text(
                'លេខទូរស័ព្ទ',
                style: GoogleFonts.kantumruyPro(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF1C1C1C),
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  hintText: '012 345 678',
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
                decoration: const InputDecoration(
                  hintText: '●●●●●●●●',
                ),
              ),
              const SizedBox(height: 24),

              // Confirm Password
              Text(
                'បញ្ជាក់ពាក្យសម្ងាត់',
                style: GoogleFonts.kantumruyPro(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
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
              const SizedBox(height: 32),

              // Terms Checkbox
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Checkbox(
                    value: _agreedToTerms,
                    onChanged: (value) {
                      setState(() => _agreedToTerms = value ?? false);
                    },
                    activeColor: const Color(0xFF0D2A5C),
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _agreedToTerms = !_agreedToTerms),
                      child: Text.rich(
                        TextSpan(
                          text: 'ខ្ញុំយល់ព្រមជាមួយ ',
                          style: GoogleFonts.kantumruyPro(
                            fontSize: 13,
                            color: const Color(0xFF6B6B6B),
                          ),
                          children: [
                            TextSpan(
                              text: 'លក្ខខណ្ឌប្រើប្រាស់',
                              style: GoogleFonts.kantumruyPro(
                                fontSize: 13,
                                color: const Color(0xFF0D2A5C),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const TextSpan(text: ' និង '),
                            TextSpan(
                              text: 'គោលការណ៍ឯកជនភាព',
                              style: GoogleFonts.kantumruyPro(
                                fontSize: 13,
                                color: const Color(0xFF0D2A5C),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 40),

              // Continue Button
              PrimaryButton(
                text: 'បន្តទៅមុខ',
                onPressed: _agreedToTerms
                    ? () => Navigator.pushNamed(context, '/choose-role')
                    : null,
              ),

              const SizedBox(height: 24),

              // Already have account
              Center(
                child: GestureDetector(
                  onTap: () => Navigator.pushReplacementNamed(context, '/login'),
                  child: Text.rich(
                    TextSpan(
                      text: 'មានគណនីរួចហើយ? ',
                      style: GoogleFonts.kantumruyPro(
                        fontSize: 14,
                        color: const Color(0xFF6B6B6B),
                      ),
                      children: [
                        TextSpan(
                          text: 'ចូលគណនី',
                          style: GoogleFonts.kantumruyPro(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF0D2A5C),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}