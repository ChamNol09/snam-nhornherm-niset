// lib/screens/roommate_finder_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/reusable_widgets.dart';

class RoommateFinderScreen extends StatelessWidget {
  const RoommateFinderScreen({super.key});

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
                    'ដៃគូរួមបន្ទប់',
                    style: GoogleFonts.bayon(
                      fontSize: 20,
                      color: const Color(0xFF0D2A5C),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.add_rounded, color: Color(0xFF0D2A5C)),
                ),
              ],
            ),
          ),

          // Filters
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            color: Colors.white,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0D2A5C),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Text(
                      'ទាំងអស់',
                      style: GoogleFonts.kantumruyPro(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      border: Border.all(color: const Color(0xFFE5E5E5)),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Text(
                      'ស្រី',
                      style: GoogleFonts.kantumruyPro(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      border: Border.all(color: const Color(0xFFE5E5E5)),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Text(
                      'ប្រុស',
                      style: GoogleFonts.kantumruyPro(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      border: Border.all(color: const Color(0xFFE5E5E5)),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Text(
                      'ថវិកា <\$50',
                      style: GoogleFonts.kantumruyPro(),
                    ),
                  ),
                ],
              ),
            ),
          ),

          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                _buildRoommateCard(
                  context: context,
                  name: 'កញ្ញា រតនា',
                  role: 'និស្សិតឆ្នាំទី ២ @ IFL',
                  price: 40,
                  avatar: 'https://randomuser.me/api/portraits/women/44.jpg',
                  gender: 'female',
                ),
                const SizedBox(height: 16),
                _buildRoommateCard(
                  context: context,
                  name: 'តារា វិបុល',
                  role: 'បុគ្គលិកធនាគារ',
                  price: 60,
                  avatar: 'https://randomuser.me/api/portraits/men/32.jpg',
                  gender: 'male',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRoommateCard({
    required BuildContext context,
    required String name,
    required String role,
    required int price,
    required String avatar,
    required String gender,
  }) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, '/roommate-profile'),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFE5E5E5)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                CircleAvatar(
                  radius: 32,
                  backgroundImage: NetworkImage(avatar),
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    width: 18,
                    height: 18,
                    decoration: BoxDecoration(
                      color: gender == 'female' ? Colors.pink : Colors.blue,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                    child: Center(
                      child: Text(
                        gender == 'female' ? '♀' : '♂',
                        style: const TextStyle(color: Colors.white, fontSize: 10),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: GoogleFonts.kantumruyPro(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    role,
                    style: GoogleFonts.kantumruyPro(
                      fontSize: 13,
                      color: const Color(0xFF6B6B6B),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 6,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF1F1F1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'ស្ងប់ស្ងាត់',
                          style: TextStyle(fontSize: 11),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF1F1F1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'មិនជក់បារី',
                          style: TextStyle(fontSize: 11),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: '\$$price',
                        style: GoogleFonts.bayon(
                          fontSize: 20,
                          color: const Color(0xFF0D2A5C),
                        ),
                      ),
                      const TextSpan(
                        text: '/ម្នាក់',
                        style: TextStyle(fontSize: 11, color: Color(0xFF6B6B6B)),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                Text(
                  'ទាក់ទង',
                  style: GoogleFonts.kantumruyPro(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF0D2A5C),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}