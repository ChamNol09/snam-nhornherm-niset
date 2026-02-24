// lib/screens/landlord_profile_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/reusable_widgets.dart';

class LandlordProfileScreen extends StatelessWidget {
  const LandlordProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: Column(
        children: [
          // Gradient Header
          Container(
            height: 200,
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
                          radius: 52,
                          backgroundImage: NetworkImage(
                            'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?ixlib=rb-1.2.1&auto=format&fit=facearea&facepad=2&w=256&h=256&q=80',
                          ),
                        ),
                        Positioned(
                          bottom: 6,
                          right: 6,
                          child: GestureDetector(
                            onTap: () {},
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

          const SizedBox(height: 52),

          // Name & Role
          Text(
            'ពូ សុខា',
            style: GoogleFonts.bayon(
              fontSize: 24,
              color: const Color(0xFF0D2A5C),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'ម្ចាស់ផ្ទះ (Landlord)',
            style: GoogleFonts.kantumruyPro(
              fontSize: 15,
              color: const Color(0xFF6B6B6B),
            ),
          ),

          const SizedBox(height: 24),

          // Quick Stats
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStat('12', 'បន្ទប់'),
                _buildStat('4.8', 'ពិន្ទុ'),
                _buildStat('1h', 'ឆ្លើយតប'),
              ],
            ),
          ),

          const SizedBox(height: 32),

          // Menu
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: [
                _buildMenuItem(
                  icon: Icons.verified_user_rounded,
                  title: 'ការបញ្ជាក់អត្តសញ្ញាណ',
                  subtitle: 'បានបញ្ជាក់ (Verified)',
                  onTap: () => Navigator.pushNamed(context, '/verification'),
                ),
                _buildMenuItem(
                  icon: Icons.attach_money_rounded,
                  title: 'ប្រាក់ចំណូល',
                  subtitle: 'មើលរបាយការណ៍ហិរញ្ញវត្ថុ',
                  onTap: () => Navigator.pushNamed(context, '/earnings'),
                ),
                _buildMenuItem(
                  icon: Icons.star_rounded,
                  title: 'មតិយោបល់ (Reviews)',
                  subtitle: 'អ្វីដែលនិស្សិតនិយាយពីអ្នក',
                  onTap: () => Navigator.pushNamed(context, '/owner-reviews'),
                ),
                _buildMenuItem(
                  icon: Icons.rocket_launch_rounded,
                  title: 'ជំរុញការផ្សាយរបស់អ្នក',
                  subtitle: 'បង្ហាញបន្ទប់របស់អ្នកទៅកាន់និស្សិតរាប់ពាន់នាក់',
                  onTap: () => Navigator.pushNamed(context, '/upgrade'),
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
          if (index == 0) Navigator.pushReplacementNamed(context, '/landlord-dashboard');
          if (index == 1) Navigator.pushReplacementNamed(context, '/my-listings');
          if (index == 2) Navigator.pushReplacementNamed(context, '/booking-requests');
        },
        isLandlord: true,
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
        padding: const EdgeInsets.all(18),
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
                color: (color ?? const Color(0xFF0D2A5C)).withOpacity(0.08),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color ?? const Color(0xFF0D2A5C), size: 26),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.kantumruyPro(
                      fontSize: 16,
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