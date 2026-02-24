// lib/screens/student_profile_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/reusable_widgets.dart';

class StudentProfileScreen extends StatelessWidget {
  const StudentProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: Column(
        children: [
          // Profile Header with Gradient
          Container(
            height: 180,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF0D2A5C), Color(0xFF1E4A9C)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  top: 48,
                  left: 20,
                  child: IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
                  ),
                ),
                Positioned(
                  top: 48,
                  right: 20,
                  child: IconButton(
                    onPressed: () => Navigator.pushNamed(context, '/settings'),
                    icon: const Icon(Icons.settings_rounded, color: Colors.white),
                  ),
                ),
                Positioned(
                  bottom: -40,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: Stack(
                      children: [
                        const CircleAvatar(
                          radius: 50,
                          backgroundImage: NetworkImage(
                            'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?ixlib=rb-1.2.1&auto=format&fit=facearea&facepad=2&w=256&h=256&q=80',
                          ),
                        ),
                        Positioned(
                          bottom: 4,
                          right: 4,
                          child: GestureDetector(
                            onTap: () => Navigator.pushNamed(context, '/edit-profile'),
                            child: Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: const Color(0xFF0D2A5C),
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.white, width: 3),
                              ),
                              child: const Icon(
                                Icons.edit,
                                color: Colors.white,
                                size: 18,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 50),

          // User Info
          Text(
            'សុខ វិសាល',
            style: GoogleFonts.bayon(
              fontSize: 24,
              color: const Color(0xFF0D2A5C),
            ),
          ),
          Text(
            'និស្សិត @ RUPP',
            style: GoogleFonts.kantumruyPro(
              fontSize: 15,
              color: const Color(0xFF6B6B6B),
            ),
          ),

          const SizedBox(height: 24),

          // Stats
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStat('0', 'ការកក់'),
                _buildStat('3', 'ចូលចិត្ត'),
                _buildStat('5', 'មតិ'),
              ],
            ),
          ),

          const SizedBox(height: 32),

          // Menu Items
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: [
                _buildMenuItem(
                  icon: Icons.group_rounded,
                  title: 'ប្រវត្តិរូបដៃគូរួមបន្ទប់',
                  subtitle: 'គ្រប់គ្រងព័ត៌មានបង្ហាញខ្លួន',
                  onTap: () => Navigator.pushNamed(context, '/roommate-profile'),
                ),
                _buildMenuItem(
                  icon: Icons.request_page_rounded,
                  title: 'ប្រវត្តិការកក់',
                  subtitle: 'មើលស្ថានភាពសំណើរបស់អ្នក',
                  onTap: () => Navigator.pushNamed(context, '/booking-requests'),
                ),
                _buildMenuItem(
                  icon: Icons.help_outline_rounded,
                  title: 'មជ្ឈមណ្ឌលជំនួយ',
                  subtitle: 'សំណួរដែលសួរញឹកញាប់ & ទាក់ទង',
                  onTap: () => Navigator.pushNamed(context, '/help-center'),
                ),
                const SizedBox(height: 40),
                _buildMenuItem(
                  icon: Icons.logout_rounded,
                  title: 'ចាកចេញ',
                  subtitle: '',
                  color: const Color(0xFFA32020),
                  onTap: () => Navigator.pushReplacementNamed(context, '/login'),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: 3,
        onTap: (index) {
          if (index == 0) Navigator.pushReplacementNamed(context, '/student-home');
          if (index == 1) Navigator.pushReplacementNamed(context, '/favorites');
          if (index == 2) Navigator.pushReplacementNamed(context, '/chat-list');
        },
      ),
    );
  }

  Widget _buildStat(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: GoogleFonts.bayon(
            fontSize: 26,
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

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    Color? color,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFE5E5E5)),
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: (color ?? const Color(0xFF0D2A5C)).withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color ?? const Color(0xFF0D2A5C)),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.kantumruyPro(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: color ?? const Color(0xFF1C1C1C),
                    ),
                  ),
                  if (subtitle.isNotEmpty)
                    Text(
                      subtitle,
                      style: GoogleFonts.kantumruyPro(
                        fontSize: 12,
                        color: const Color(0xFF6B6B6B),
                      ),
                    ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded, color: Color(0xFF9CA3AF)),
          ],
        ),
      ),
    );
  }
}