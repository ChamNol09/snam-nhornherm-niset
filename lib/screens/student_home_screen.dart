// lib/screens/student_home_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/mock_data.dart';
import '../widgets/reusable_widgets.dart';

class StudentHomeScreen extends StatelessWidget {
  const StudentHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header - Location + Notification (matches your HTML)
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'ទីតាំងបច្ចុប្បន្ន',
                          style: GoogleFonts.kantumruyPro(
                            fontSize: 12,
                            color: const Color(0xFF6B6B6B),
                          ),
                        ),
                        Row(
                          children: [
                            Text(
                              'ទួលគោក, ភ្នំពេញ',
                              style: GoogleFonts.bayon(
                                fontSize: 20,
                                color: const Color(0xFF0D2A5C),
                              ),
                            ),
                            const Icon(
                              Icons.keyboard_arrow_down_rounded,
                              color: Color(0xFFC9A24D),
                              size: 22,
                            ),
                          ],
                        ),
                      ],
                    ),
                    Stack(
                      children: [
                        IconButton(
                          onPressed: () => Navigator.pushNamed(context, '/notifications'),
                          icon: const Icon(Icons.notifications_outlined, size: 28),
                        ),
                        const Positioned(
                          right: 10,
                          top: 10,
                          child: CircleAvatar(
                            radius: 4,
                            backgroundColor: Color(0xFFA32020),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Search Bar + Filter + Map (matches HTML)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'ស្វែងរកសាកលវិទ្យាល័យ, តំបន់...',
                          prefixIcon: const Icon(Icons.search, color: Color(0xFF9CA3AF)),
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.tune_rounded, color: Color(0xFF0D2A5C)),
                        onPressed: () => Navigator.pushNamed(context, '/filters'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.map_rounded, color: Color(0xFF0D2A5C)),
                        onPressed: () => Navigator.pushNamed(context, '/map-view'),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Categories Horizontal - Different routing for each
              SizedBox(
                height: 110,
                child: ListView(
                  padding: const EdgeInsets.only(left: 24),
                  scrollDirection: Axis.horizontal,
                  children: [
                    // All → general search
                    GestureDetector(
                      onTap: () => Navigator.pushNamed(
                        context,
                        '/search-results',
                        arguments: {'filter': null},
                      ),
                      child: _buildCategoryItem(Icons.home_rounded, 'ទាំងអស់', true),
                    ),
                    // Apartment → filtered search
                    GestureDetector(
                      onTap: () => Navigator.pushNamed(
                        context,
                        '/search-results',
                        arguments: {'filter': 'apartment'},
                      ),
                      child: _buildCategoryItem(Icons.apartment_rounded, 'អាផាតមិន', false),
                    ),
                    // Roommate/Shared → roommate finder screen
                    GestureDetector(
                      onTap: () => Navigator.pushNamed(context, '/roommate-finder'),
                      child: _buildCategoryItem(Icons.group_rounded, 'រួមបន្ទប់', false),
                    ),
                    // University → filtered search
                    GestureDetector(
                      onTap: () => Navigator.pushNamed(
                        context,
                        '/search-results',
                        arguments: {'filter': 'university'},
                      ),
                      child: _buildCategoryItem(Icons.school_rounded, 'សាកលវិទ្យាល័យ', false),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Popular Section
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 8, 24, 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'ពេញនិយមបំផុត',
                      style: GoogleFonts.bayon(fontSize: 20, color: const Color(0xFF0D2A5C)),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.pushNamed(context, '/search-results'),
                      child: Text(
                        'មើលទាំងអស់',
                        style: GoogleFonts.kantumruyPro(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFFA32020),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(
                height: 240,
                child: ListView.builder(
                  padding: const EdgeInsets.only(left: 24),
                  scrollDirection: Axis.horizontal,
                  itemCount: mockListings.length,
                  itemBuilder: (context, index) {
                    final listing = mockListings[index];
                    return Padding(
                      padding: const EdgeInsets.only(right: 16),
                      child: SizedBox(
                        width: 220,
                        child: ListingCard(
                          listing: listing,
                          onTap: () => Navigator.pushNamed(
                            context,
                            '/listing-detail',
                            arguments: listing,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 24),

              // Nearby Section
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'នៅក្បែរអ្នក',
                      style: GoogleFonts.bayon(fontSize: 20, color: const Color(0xFF0D2A5C)),
                    ),
                  ],
                ),
              ),

              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 24),
                itemCount: mockListings.length,
                itemBuilder: (context, index) {
                  final listing = mockListings[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: ListingCard(
                      listing: listing,
                      onTap: () => Navigator.pushNamed(
                        context,
                        '/listing-detail',
                        arguments: listing,
                      ),
                    ),
                  );
                },
              ),

              const SizedBox(height: 100), // Extra space for bottom nav
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: 0,
        onTap: (index) {
          if (index == 1) Navigator.pushNamed(context, '/favorites');
          if (index == 2) Navigator.pushNamed(context, '/chat-list');
          if (index == 3) Navigator.pushNamed(context, '/student-profile');
        },
      ),
    );
  }

  // Clean category item widget (no context param needed anymore)
  Widget _buildCategoryItem(IconData icon, String label, bool isActive) {
    return Container(
      width: 80,
      margin: const EdgeInsets.only(right: 16),
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: isActive ? const Color(0xFF0D2A5C) : Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: isActive ? null : Border.all(color: const Color(0xFFE5E5E5)),
            ),
            child: Icon(
              icon,
              color: isActive ? Colors.white : const Color(0xFF6B6B6B),
              size: 32,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: GoogleFonts.kantumruyPro(
              fontSize: 12,
              fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
              color: isActive ? const Color(0xFF0D2A5C) : const Color(0xFF6B6B6B),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}