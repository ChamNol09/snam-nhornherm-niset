// lib/screens/upgrade_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/reusable_widgets.dart';

class UpgradeScreen extends StatelessWidget {
  const UpgradeScreen({super.key});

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
                    'ជំរុញការផ្សាយរបស់អ្នក',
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
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 20),

                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: const Color(0xFFC9A24D).withOpacity(0.15),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.rocket_launch_rounded,
                      size: 42,
                      color: Color(0xFFC9A24D),
                    ),
                  ),

                  const SizedBox(height: 24),

                  Text(
                    'Premium Boost',
                    style: GoogleFonts.bayon(
                      fontSize: 28,
                      color: const Color(0xFF0D2A5C),
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    'បង្ហាញបន្ទប់របស់អ្នកទៅកាន់និស្សិតរាប់ពាន់នាក់នៅទំព័រមុខ។ ជួលបានលឿនជាងមុន ២ ដង។',
                    style: GoogleFonts.kantumruyPro(
                      fontSize: 15,
                      color: const Color(0xFF6B6B6B),
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 40),

                  // Pricing Cards
                  Row(
                    children: [
                      // Free Plan
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: const Color(0xFFE5E5E5)),
                          ),
                          child: Column(
                            children: [
                              Text(
                                'Free',
                                style: GoogleFonts.bayon(
                                  fontSize: 18,
                                  color: const Color(0xFF6B6B6B),
                                ),
                              ),
                              const SizedBox(height: 16),
                              const Text(
                                '\$0',
                                style: TextStyle(
                                  fontSize: 32,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 24),
                              const _FeatureItem(text: 'ដាក់ផ្សាយធម្មតា'),
                              const _FeatureItem(text: 'បង្ហាញក្នុងបញ្ជីស្វែងរក'),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(width: 12),

                      // Premium Plan
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: const Color(0xFFC9A24D), width: 2),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFFC9A24D).withOpacity(0.2),
                                blurRadius: 20,
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    'Premium',
                                    style: GoogleFonts.bayon(
                                      fontSize: 18,
                                      color: const Color(0xFFC9A24D),
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFC9A24D),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: const Text(
                                      'RECOMMENDED',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 9,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              const Text.rich(
                                TextSpan(
                                  children: [
                                    TextSpan(
                                      text: '\$2',
                                      style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
                                    ),
                                    TextSpan(
                                      text: '.00',
                                      style: TextStyle(fontSize: 18),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                '/ ៧ ថ្ងៃ',
                                style: GoogleFonts.kantumruyPro(fontSize: 13),
                              ),
                              const SizedBox(height: 24),
                              const _FeatureItem(text: 'បង្ហាញនៅកំពូលគេ', checked: true),
                              const _FeatureItem(text: 'ស្លាក "Boosted"', checked: true),
                              const _FeatureItem(text: 'កើនឡើងអ្នកមើល 3x', checked: true),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Bottom Button
          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Color(0xFFE5E5E5))),
            ),
            child: PrimaryButton(
              text: 'បន្តទៅការទូទាត់',
              onPressed: () => Navigator.pushNamed(context, '/payment-method'),
            ),
          ),
        ],
      ),
    );
  }
}

class _FeatureItem extends StatelessWidget {
  final String text;
  final bool checked;

  const _FeatureItem({required this.text, this.checked = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Icon(
            checked ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded,
            color: checked ? const Color(0xFFC9A24D) : const Color(0xFF9CA3AF),
            size: 20,
          ),
          const SizedBox(width: 12),
          Text(
            text,
            style: GoogleFonts.kantumruyPro(fontSize: 14),
          ),
        ],
      ),
    );
  }
}