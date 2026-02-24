// lib/screens/booking_status_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/reusable_widgets.dart';

class BookingStatusScreen extends StatelessWidget {
  const BookingStatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final listing = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>? ?? 
        {
          'title': 'បន្ទប់ជួលទំនើប តែកែវ',
          'image': 'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?ixlib=rb-4.0.3&auto=format&fit=crop&w=200&q=80',
        };

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 60),

            // Success Animation
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: const Color(0xFF10B981).withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_circle_rounded,
                size: 80,
                color: Color(0xFF10B981),
              ),
            ),

            const SizedBox(height: 32),

            Text(
              'សំណើត្រូវបានផ្ញើ!',
              style: GoogleFonts.bayon(
                fontSize: 26,
                color: const Color(0xFF0D2A5C),
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 12),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Text(
                'សំណើសុំមើលបន្ទប់របស់អ្នកត្រូវបានផ្ញើទៅម្ចាស់ផ្ទះហើយ។ សូមរង់ចាំការឆ្លើយតបតាមរយៈសារ ឬការហៅចូល។',
                style: GoogleFonts.kantumruyPro(
                  fontSize: 15,
                  color: const Color(0xFF6B6B6B),
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
            ),

            const SizedBox(height: 40),

            // Booking Summary Card
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 24),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFE5E5E5)),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          listing['image'],
                          width: 56,
                          height: 56,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              listing['title'],
                              style: GoogleFonts.bayon(fontSize: 15),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              '14 មករា, 05:00 ល្ងាច',
                              style: GoogleFonts.kantumruyPro(
                                fontSize: 13,
                                color: const Color(0xFF6B6B6B),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'ស្ថានភាព',
                        style: GoogleFonts.kantumruyPro(
                          fontSize: 14,
                          color: const Color(0xFF6B6B6B),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xFFC9A24D).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          'កំពុងរង់ចាំ',
                          style: GoogleFonts.kantumruyPro(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFFC9A24D),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const Spacer(),

            // Action Buttons
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  PrimaryButton(
                    text: 'ឆាតទៅម្ចាស់ផ្ទះ',
                    onPressed: () => Navigator.pushNamed(context, '/chat-detail'),
                  ),
                  const SizedBox(height: 12),
                  SecondaryButton(
                    text: 'ត្រឡប់ទៅទំព័រដើម',
                    onPressed: () => Navigator.pushNamedAndRemoveUntil(
                      context,
                      '/student-home',
                      (route) => false,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}