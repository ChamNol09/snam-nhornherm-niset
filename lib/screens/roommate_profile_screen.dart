// lib/screens/roommate_profile_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/reusable_widgets.dart';

class RoommateProfileScreen extends StatelessWidget {
  const RoommateProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: Column(
        children: [
          // Header Image
          Container(
            height: 160,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF0D2A5C), Color(0xFF1E4A9C)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: Stack(
              children: [
                Positioned(
                  top: 48,
                  left: 16,
                  child: IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
                  ),
                ),
                Positioned(
                  top: 48,
                  right: 16,
                  child: IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.flag_rounded, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Avatar
                  Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      const CircleAvatar(
                        radius: 52,
                        backgroundImage: NetworkImage(
                          'https://randomuser.me/api/portraits/women/44.jpg',
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Colors.pink,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 3),
                        ),
                        child: const Text(
                          '♀',
                          style: TextStyle(color: Colors.white, fontSize: 18),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  Text(
                    'កញ្ញា រតនា',
                    style: GoogleFonts.bayon(
                      fontSize: 26,
                      color: const Color(0xFF0D2A5C),
                    ),
                  ),
                  Text(
                    'និស្សិតឆ្នាំទី ២ @ IFL',
                    style: GoogleFonts.kantumruyPro(
                      fontSize: 15,
                      color: const Color(0xFF6B6B6B),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Stats Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildProfileStat('ថវិកា', '\$40-60'),
                      const SizedBox(width: 32),
                      _buildProfileStat('ភេទ', 'ស្រី'),
                      const SizedBox(width: 32),
                      _buildProfileStat('អាយុ', '២០'),
                    ],
                  ),

                  const SizedBox(height: 32),

                  // About
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'អំពីខ្ញុំ',
                      style: GoogleFonts.bayon(
                        fontSize: 18,
                        color: const Color(0xFF0D2A5C),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'សួស្តី! ខ្ញុំជានិស្សិតរៀនភាសាអង់គ្លេស។ ខ្ញុំចូលចិត្តភាពស្ងប់ស្ងាត់ដើម្បីរៀនសូត្រ។ ខ្ញុំស្វែងរកដៃគូរួមបន្ទប់ម្នាក់ដែលស្រលាញ់ភាពស្អាតបាត និងមិនជក់បារី។',
                    style: GoogleFonts.kantumruyPro(
                      fontSize: 15,
                      height: 1.6,
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Preferences
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'ចំណូលចិត្ត & ទម្លាប់',
                      style: GoogleFonts.bayon(
                        fontSize: 18,
                        color: const Color(0xFF0D2A5C),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _buildTag('ចូលគេងពីព្រលប់'),
                      _buildTag('មិនជក់បារី'),
                      _buildTag('អត់ចិញ្ចឹមសត្វ'),
                      _buildTag('ចូលចិត្តអានសៀវភៅ'),
                    ],
                  ),

                  const SizedBox(height: 32),

                  // Preferred Location
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'ទីតាំងដែលចង់បាន',
                      style: GoogleFonts.bayon(
                        fontSize: 18,
                        color: const Color(0xFF0D2A5C),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.location_on_outlined, color: Color(0xFF0D2A5C)),
                      const SizedBox(width: 8),
                      Text(
                        'ទួលគោក, ទឹកល្អក់ ១, ២ ឬ ៣',
                        style: GoogleFonts.kantumruyPro(fontSize: 15),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Bottom Action
          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Color(0xFFE5E5E5))),
            ),
            child: PrimaryButton(
              text: 'ផ្ញើសារសាកសួរ',
              onPressed: () => Navigator.pushNamed(context, '/chat-detail'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileStat(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: GoogleFonts.bayon(
            fontSize: 22,
            color: const Color(0xFF0D2A5C),
          ),
        ),
        Text(
          label,
          style: GoogleFonts.kantumruyPro(
            fontSize: 12,
            color: const Color(0xFF6B6B6B),
          ),
        ),
      ],
    );
  }

  Widget _buildTag(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF0D2A5C).withOpacity(0.08),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        text,
        style: GoogleFonts.kantumruyPro(
          fontSize: 13,
          color: const Color(0xFF0D2A5C),
        ),
      ),
    );
  }
}