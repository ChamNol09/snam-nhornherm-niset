// lib/screens/favorites_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/mock_data.dart';
import '../widgets/reusable_widgets.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: Column(
          children: [
            // Header (matches your HTML)
            Container(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(bottom: BorderSide(color: Color(0xFFE5E5E5))),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'ចំណូលចិត្ត',
                    style: GoogleFonts.bayon(
                      fontSize: 26,
                      color: const Color(0xFF0D2A5C),
                    ),
                  ),
                  Text(
                    'បានរក្សាទុក ៣ កន្លែង',
                    style: GoogleFonts.kantumruyPro(
                      fontSize: 13,
                      color: const Color(0xFF6B6B6B),
                    ),
                  ),
                ],
              ),
            ),

            // Full scrollable list - horizontal cards like your HTML
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(20),
                itemCount: mockFavorites.length,
                itemBuilder: (context, index) {
                  final fav = mockFavorites[index];
                  return _buildFavoriteCard(context, fav);
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: 1,
        onTap: (index) {
          if (index == 0) Navigator.pushReplacementNamed(context, '/student-home');
          if (index == 2) Navigator.pushNamed(context, '/chat-list');
          if (index == 3) Navigator.pushNamed(context, '/student-profile');
        },
      ),
    );
  }

  Widget _buildFavoriteCard(BuildContext context, Map<String, dynamic> fav) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5E5E5)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Image (left side)
          ClipRRect(
            borderRadius: const BorderRadius.horizontal(left: Radius.circular(16)),
            child: Image.network(
              fav['image'],
              width: 110,
              height: 110,
              fit: BoxFit.cover,
            ),
          ),

          // Content (right side)
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    fav['title'],
                    style: GoogleFonts.bayon(fontSize: 16),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'សង្កាត់ទឹកល្អក់ ២, ទួលគោក',
                    style: GoogleFonts.kantumruyPro(
                      fontSize: 12,
                      color: const Color(0xFF6B6B6B),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: '\$${fav['price']}',
                              style: GoogleFonts.bayon(
                                fontSize: 18,
                                color: const Color(0xFF0D2A5C),
                              ),
                            ),
                            const TextSpan(
                              text: '/ខែ',
                              style: TextStyle(fontSize: 12, color: Color(0xFF6B6B6B)),
                            ),
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: () => Navigator.pushNamed(
                          context,
                          '/listing-detail',
                          arguments: mockListings[0],
                        ),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(
                            color: const Color(0xFF0D2A5C).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Text(
                            'មើល',
                            style: GoogleFonts.kantumruyPro(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF0D2A5C),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Red Heart (top right)
          Padding(
            padding: const EdgeInsets.only(right: 12, top: 12),
            child: IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.favorite_rounded,
                color: Color(0xFFA32020),
                size: 22,
              ),
            ),
          ),
        ],
      ),
    );
  }
}