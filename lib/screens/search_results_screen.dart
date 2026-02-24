// lib/screens/search_results_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/mock_data.dart';
import '../widgets/reusable_widgets.dart';

class SearchResultsScreen extends StatelessWidget {
  const SearchResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Read filter from navigation arguments
    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final String? filter = args?['filter']; // null = all, 'apartment', 'university'

    // Filter the listings
    List<Map<String, dynamic>> filteredListings = mockListings;

    if (filter == 'apartment') {
      filteredListings = mockListings.where((l) => l['type'] == 'apartment').toList();
    } else if (filter == 'university') {
      // Assuming mock data has a field like 'nearUniversity' or 'distance' 
      // If not, you can use any condition (example: take first few for demo)
      filteredListings = mockListings.where((l) => (l['distance'] ?? '').contains('km ពី')).toList();
      // Or simple demo filter:
      // filteredListings = mockListings.take(3).toList();
    }
    // 'shared' is handled by roommate-finder, so no need here

    // Header text based on filter
    String headerTitle = 'លទ្ធផលស្វែងរក';
    String subTitle = 'ទាំងអស់ (${filteredListings.length} កន្លែង)';
    if (filter == 'apartment') {
      headerTitle = 'អាផាតមិន';
      subTitle = 'អាផាតមិន (${filteredListings.length} កន្លែង)';
    } else if (filter == 'university') {
      headerTitle = 'ជិតសាកលវិទ្យាល័យ';
      subTitle = 'ជិតសាកលវិទ្យាល័យ (${filteredListings.length} កន្លែង)';
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: Column(
          children: [
            // Header with back + search + icons (matches your HTML)
            Container(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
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
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'ស្វែងរកបន្ទប់ជួល...',
                        prefixIcon: const Icon(Icons.search, color: Color(0xFF9CA3AF)),
                        filled: true,
                        fillColor: const Color(0xFFF8F8F8),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(vertical: 0),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    icon: const Icon(Icons.tune_rounded, color: Color(0xFF0D2A5C)),
                    onPressed: () => Navigator.pushNamed(context, '/filters'),
                  ),
                  IconButton(
                    icon: const Icon(Icons.map_rounded, color: Color(0xFF0D2A5C)),
                    onPressed: () => Navigator.pushNamed(context, '/map-view'),
                  ),
                ],
              ),
            ),

            // Results count + sort (dynamic based on filter)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text.rich(
                    TextSpan(
                      text: 'រកឃើញ ',
                      style: GoogleFonts.kantumruyPro(fontSize: 14, color: const Color(0xFF6B6B6B)),
                      children: [
                        TextSpan(
                          text: '${filteredListings.length}',
                          style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF0D2A5C)),
                        ),
                        TextSpan(text: ' កន្លែង'),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        'ថ្មីបំផុត',
                        style: GoogleFonts.kantumruyPro(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF0D2A5C),
                        ),
                      ),
                      const Icon(Icons.keyboard_arrow_down_rounded, size: 18),
                    ],
                  ),
                ],
              ),
            ),

            // Filtered Results
            Expanded(
              child: filteredListings.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.sentiment_dissatisfied_rounded, size: 60, color: Colors.grey),
                          const SizedBox(height: 16),
                          Text(
                            'មិនមានលទ្ធផលសម្រាប់តម្រងនេះទេ',
                            style: GoogleFonts.kantumruyPro(
                              fontSize: 16,
                              color: const Color(0xFF6B6B6B),
                            ),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      itemCount: filteredListings.length,
                      itemBuilder: (context, index) {
                        final listing = filteredListings[index];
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
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: 0, // Home tab
        onTap: (index) {
          if (index == 1) Navigator.pushNamed(context, '/favorites');
          if (index == 2) Navigator.pushNamed(context, '/chat-list');
          if (index == 3) Navigator.pushNamed(context, '/student-profile');
        },
      ),
    );
  }
}