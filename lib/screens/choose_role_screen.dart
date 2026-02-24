// lib/screens/choose_role_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/reusable_widgets.dart';

class ChooseRoleScreen extends StatefulWidget {
  const ChooseRoleScreen({super.key});

  @override
  State<ChooseRoleScreen> createState() => _ChooseRoleScreenState();
}

class _ChooseRoleScreenState extends State<ChooseRoleScreen> {
  String? _selectedRole; // 'student' or 'landlord'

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
                'ជ្រើសរើសប្រភេទគណនី',
                style: GoogleFonts.bayon(
                  fontSize: 32,
                  color: const Color(0xFF0D2A5C),
                  height: 1.1,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'តើអ្នកចុះឈ្មោះដើម្បីគោលបំណងអ្វី?',
                style: GoogleFonts.kantumruyPro(
                  fontSize: 16,
                  color: const Color(0xFF6B6B6B),
                ),
              ),
              const SizedBox(height: 48),

              // Student Role
              GestureDetector(
                onTap: () {
                  setState(() => _selectedRole = 'student');
                  Navigator.pushNamed(
                    context,
                    '/otp-verification',
                    arguments: {'role': 'student'},
                  );
                },
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: _selectedRole == 'student' ? const Color(0xFF0D2A5C) : const Color(0xFFE5E5E5),
                      width: _selectedRole == 'student' ? 2.5 : 1.5,
                    ),
                    borderRadius: BorderRadius.circular(20),
                    color: _selectedRole == 'student' ? const Color(0xFFF0F4FF) : Colors.white,
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: Colors.blue.shade100,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Icon(
                          Icons.school_rounded,
                          size: 32,
                          color: Color(0xFF0D2A5C),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'និស្សិត',
                              style: GoogleFonts.kantumruyPro(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: const Color(0xFF0D2A5C),
                              ),
                            ),
                            Text(
                              'ស្វែងរកបន្ទប់ជួល និងដៃគូរួមបន្ទប់',
                              style: GoogleFonts.kantumruyPro(
                                fontSize: 13,
                                color: const Color(0xFF6B6B6B),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        _selectedRole == 'student' ? Icons.radio_button_checked_rounded : Icons.radio_button_unchecked_rounded,
                        color: _selectedRole == 'student' ? const Color(0xFF0D2A5C) : const Color(0xFFE5E5E5),
                        size: 28,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Landlord Role
              GestureDetector(
                onTap: () {
                  setState(() => _selectedRole = 'landlord');
                  Navigator.pushNamed(
                    context,
                    '/otp-verification',
                    arguments: {'role': 'landlord'},
                  );
                },
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: _selectedRole == 'landlord' ? const Color(0xFF0D2A5C) : const Color(0xFFE5E5E5),
                      width: _selectedRole == 'landlord' ? 2.5 : 1.5,
                    ),
                    borderRadius: BorderRadius.circular(20),
                    color: _selectedRole == 'landlord' ? const Color(0xFFF0F4FF) : Colors.white,
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: Colors.red.shade100,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Icon(
                          Icons.home_work_rounded,
                          size: 32,
                          color: Color(0xFFA32020),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'ម្ចាស់ផ្ទះ',
                              style: GoogleFonts.kantumruyPro(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: const Color(0xFF1C1C1C),
                              ),
                            ),
                            Text(
                              'ដាក់ជួលបន្ទប់ និងគ្រប់គ្រងការកក់',
                              style: GoogleFonts.kantumruyPro(
                                fontSize: 13,
                                color: const Color(0xFF6B6B6B),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        _selectedRole == 'landlord' ? Icons.radio_button_checked_rounded : Icons.radio_button_unchecked_rounded,
                        color: _selectedRole == 'landlord' ? const Color(0xFF0D2A5C) : const Color(0xFFE5E5E5),
                        size: 28,
                      ),
                    ],
                  ),
                ),
              ),

              const Spacer(),

              PrimaryButton(
                text: 'បន្ត',
                onPressed: _selectedRole != null
                    ? () {
                        Navigator.pushNamed(
                          context,
                          '/otp-verification',
                          arguments: {'role': _selectedRole},
                        );
                      }
                    : null,
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}