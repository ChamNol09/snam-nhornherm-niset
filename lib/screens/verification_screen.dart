// lib/screens/verification_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/reusable_widgets.dart';

class VerificationScreen extends StatelessWidget {
  const VerificationScreen({super.key});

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
                    'ការបញ្ជាក់អត្តសញ្ញាណ',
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
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 20),

                  // Success Banner
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: const Color(0xFF10B981).withOpacity(0.08),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: const Color(0xFF10B981).withOpacity(0.2)),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.verified_rounded,
                          color: Color(0xFF10B981),
                          size: 32,
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'បានបញ្ជាក់ជោគជ័យ',
                                style: GoogleFonts.kantumruyPro(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: const Color(0xFF10B981),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'ឯកសាររបស់អ្នកត្រូវបានត្រួតពិនិត្យ និងអនុម័ត។ ឥឡូវនេះអ្នកទទួលបានសញ្ញា "Verified Landlord" លើប្រវត្តិរូបរបស់អ្នក។',
                                style: GoogleFonts.kantumruyPro(
                                  fontSize: 13,
                                  color: const Color(0xFF10B981),
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 36),

                  Text(
                    'ឯកសារដែលបានបញ្ជូន',
                    style: GoogleFonts.bayon(
                      fontSize: 18,
                      color: const Color(0xFF0D2A5C),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ID Card
                  Text(
                    'អត្តសញ្ញាណប័ណ្ណ (National ID)',
                    style: GoogleFonts.kantumruyPro(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _buildDocumentCard('ផ្នែកខាងមុខ'),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildDocumentCard('ផ្នែកខាងក្រោយ'),
                      ),
                    ],
                  ),

                  const SizedBox(height: 28),

                  // Selfie
                  Text(
                    'រូបថតជាមួយអត្តសញ្ញាណប័ណ្ណ',
                    style: GoogleFonts.kantumruyPro(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildDocumentCard('បានបញ្ចូល', isSelfie: true),

                  const SizedBox(height: 40),

                  SecondaryButton(
                    text: 'ធ្វើបច្ចុប្បន្នភាពឯកសារ',
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDocumentCard(String title, {bool isSelfie = false}) {
    return Container(
      height: isSelfie ? 180 : 110,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5E5E5)),
        image: isSelfie
            ? const DecorationImage(
                image: NetworkImage(
                  'https://images.unsplash.com/photo-1544005313-94ddf0286df2?ixlib=rb-4.0.3&auto=format&fit=crop&w=400&q=80',
                ),
                fit: BoxFit.cover,
              )
            : null,
      ),
      child: isSelfie
          ? null
          : Center(
              child: Text(
                title,
                style: GoogleFonts.kantumruyPro(
                  fontSize: 13,
                  color: const Color(0xFF9CA3AF),
                ),
              ),
            ),
    );
  }
}