// lib/screens/listing_preview_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/reusable_widgets.dart';

class ListingPreviewScreen extends StatelessWidget {
  const ListingPreviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: Stack(
        children: [
          // Preview Banner
          Container(
            padding: const EdgeInsets.fromLTRB(0, 40, 0, 12),
            decoration: const BoxDecoration(
              color: Color(0xFFC9A24D),
            ),
            child: const Center(
              child: Text(
                'កំពុងមើលជាគំរូ (Preview Mode)',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ),
          ),

          Column(
            children: [
              const SizedBox(height: 80),

              // Listing Image
              Stack(
                children: [
                  Container(
                    height: 240,
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: NetworkImage(
                          'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80',
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 16,
                    left: 16,
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.9),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
                      ),
                    ),
                  ),
                ],
              ),

              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              'បន្ទប់ជួលទំនើប តែកែវ',
                              style: GoogleFonts.bayon(
                                fontSize: 26,
                                height: 1.1,
                                color: const Color(0xFF0D2A5C),
                              ),
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                '\$85',
                                style: GoogleFonts.bayon(
                                  fontSize: 28,
                                  color: const Color(0xFFA32020),
                                ),
                              ),
                              Text(
                                '/ខែ',
                                style: GoogleFonts.kantumruyPro(
                                  fontSize: 14,
                                  color: const Color(0xFF6B6B6B),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),

                      Text(
                        'អំពីទីតាំងនេះ',
                        style: GoogleFonts.bayon(fontSize: 18, color: const Color(0xFF0D2A5C)),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'បន្ទប់ជួលធូលាយ មានខ្យល់ចេញចូលល្អ ស្ថិតនៅជិតសាកលវិទ្យាល័យភូមិន្ទភ្នំពេញ។ មានសុវត្ថិភាព ២៤ម៉ោង និងកាមេរ៉ាសុវត្ថិភាព។',
                        style: GoogleFonts.kantumruyPro(fontSize: 15, height: 1.6),
                      ),

                      const SizedBox(height: 32),

                      Text(
                        'បរិក្ខារ',
                        style: GoogleFonts.bayon(fontSize: 18, color: const Color(0xFF0D2A5C)),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: const [
                          AmenityChip(label: 'Wi-Fi'),
                          AmenityChip(label: 'ចំណតម៉ូតូ'),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          // Bottom Actions
          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Color(0xFFE5E5E5))),
            ),
            child: Row(
              children: [
                Expanded(
                  child: SecondaryButton(
                    text: 'កែប្រែវិញ',
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: PrimaryButton(
                    text: 'យល់ព្រមផ្សព្វផ្សាយ',
                    onPressed: () => Navigator.pushReplacementNamed(context, '/landlord-dashboard'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}