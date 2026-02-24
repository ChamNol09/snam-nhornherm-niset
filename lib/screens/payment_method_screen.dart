// lib/screens/payment_method_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/reusable_widgets.dart';

class PaymentMethodScreen extends StatefulWidget {
  const PaymentMethodScreen({super.key});

  @override
  State<PaymentMethodScreen> createState() => _PaymentMethodScreenState();
}

class _PaymentMethodScreenState extends State<PaymentMethodScreen> {
  String _selectedMethod = 'KHQR';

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
                    'ការទូទាត់',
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Amount Summary
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: const Color(0xFFE5E5E5)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'សរុបត្រូវបង់',
                          style: GoogleFonts.kantumruyPro(
                            fontSize: 13,
                            color: const Color(0xFF6B6B6B),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '\$2.00',
                          style: GoogleFonts.bayon(
                            fontSize: 32,
                            color: const Color(0xFF0D2A5C),
                          ),
                        ),
                        Text(
                          'Premium Boost (7 ថ្ងៃ)',
                          style: GoogleFonts.kantumruyPro(fontSize: 13),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 28),

                  Text(
                    'ជ្រើសរើសវិធីបង់ប្រាក់',
                    style: GoogleFonts.kantumruyPro(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Payment Methods
                  _buildPaymentOption(
                    'KHQR',
                    'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/KHQR_Logo.svg/1200px-KHQR_Logo.svg.png',
                    'ស្កេន KHQR',
                    true,
                  ),
                  const SizedBox(height: 12),
                  _buildPaymentOption(
                    'ABA',
                    'https://upload.wikimedia.org/wikipedia/commons/thumb/0/0f/ABA_Bank_Logo.svg/2560px-ABA_Bank_Logo.svg.png',
                    'ABA Pay',
                    false,
                  ),
                  const SizedBox(height: 12),
                  _buildPaymentOption(
                    'Wing',
                    'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8f/Wing_Bank_Logo.svg/2560px-Wing_Bank_Logo.svg.png',
                    'Wing Bank',
                    false,
                  ),

                  const SizedBox(height: 40),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.lock_rounded, size: 16, color: Color(0xFF6B6B6B)),
                      const SizedBox(width: 6),
                      Text(
                        'ប្រតិបត្តិការមានសុវត្ថិភាព 100%',
                        style: GoogleFonts.kantumruyPro(
                          fontSize: 12,
                          color: const Color(0xFF6B6B6B),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Pay Button
          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Color(0xFFE5E5E5))),
            ),
            child: PrimaryButton(
              text: 'បង់ប្រាក់ឥឡូវនេះ',
              onPressed: () => Navigator.pushNamed(context, '/success'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentOption(
    String code,
    String logoUrl,
    String name,
    bool selected,
  ) {
    return GestureDetector(
      onTap: () => setState(() => _selectedMethod = code),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFF0D2A5C).withOpacity(0.05) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? const Color(0xFF0D2A5C) : const Color(0xFFE5E5E5),
            width: selected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Image.network(
              logoUrl,
              width: 48,
              height: 48,
              errorBuilder: (context, error, stackTrace) => Container(
                width: 48,
                height: 48,
                color: Colors.grey.shade200,
                child: Center(
                  child: Text(
                    code,
                    style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                name,
                style: GoogleFonts.kantumruyPro(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            if (selected)
              const Icon(
                Icons.check_circle_rounded,
                color: Color(0xFF0D2A5C),
              ),
          ],
        ),
      ),
    );
  }
}