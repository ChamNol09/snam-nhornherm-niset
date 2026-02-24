// lib/screens/listing_detail_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/reusable_widgets.dart';

class ListingDetailScreen extends StatelessWidget {
  const ListingDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock data from arguments or default
    final listing = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>? ??
        {
          'title': 'បន្ទប់ជួលទំនើប តែកែវ',
          'price': 85,
          'location': 'ទឹកល្អក់ ២, ទួលគោក',
          'image': 'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80',
          'rating': 4.8,
          'reviewsCount': 52,
        };

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: Column(
        children: [
          // Image Header
          Stack(
            children: [
              SizedBox(
                height: 280,
                width: double.infinity,
                child: Image.network(
                  listing['image'],
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                top: 48,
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
              Positioned(
                bottom: 16,
                right: 16,
                child: GestureDetector(
                  onTap: () => Navigator.pushNamed(context, '/listing-gallery'),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.black54,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.photo_library_rounded, color: Colors.white, size: 16),
                        const SizedBox(width: 4),
                        Text(
                          '1/12',
                          style: GoogleFonts.kantumruyPro(color: Colors.white, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),

          // Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          listing['title'],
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
                            '\$${listing['price']}',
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
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.location_on, size: 18, color: Color(0xFF6B6B6B)),
                      const SizedBox(width: 4),
                      Text(
                        listing['location'],
                        style: GoogleFonts.kantumruyPro(color: const Color(0xFF6B6B6B)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Color(0xFFC9A24D), size: 18),
                      const SizedBox(width: 4),
                      Text(
                        '${listing['rating']} (${listing['reviewsCount']} វិវេចនា)',
                        style: GoogleFonts.kantumruyPro(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),
                  const Divider(),

                  // Owner Info
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 24,
                        backgroundImage: NetworkImage(
                          'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?ixlib=rb-1.2.1&auto=format&fit=facearea&facepad=2&w=256&h=256&q=80',
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'ពូ សុខា',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text(
                              'ម្ចាស់ផ្ទះ',
                              style: TextStyle(fontSize: 12, color: Color(0xFF6B6B6B)),
                            ),
                          ],
                        ),
                      ),
                      Row(
                        children: [
                          IconButton(
                            onPressed: () {},
                            icon: const Icon(Icons.phone, color: Color(0xFF0D2A5C)),
                          ),
                          IconButton(
                            onPressed: () => Navigator.pushNamed(context, '/chat-detail'),
                            icon: const Icon(Icons.chat_bubble_outline, color: Color(0xFF0D2A5C)),
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // Description
                  Text(
                    'អំពីទីតាំងនេះ',
                    style: GoogleFonts.bayon(fontSize: 18, color: const Color(0xFF0D2A5C)),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'បន្ទប់ជួលធូលាយ មានខ្យល់ចេញចូលល្អ ស្ថិតនៅជិតសាកលវិទ្យាល័យភូមិន្ទភ្នំពេញ។ មានសុវត្ថិភាព ២៤ម៉ោង និងកាមេរ៉ាសុវត្ថិភាព។',
                    style: GoogleFonts.kantumruyPro(fontSize: 15, height: 1.5),
                  ),

                  const SizedBox(height: 32),

                  // Amenities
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
                      AmenityChip(label: 'ម៉ាស៊ីនត្រជាក់'),
                      AmenityChip(label: 'ចំណតម៉ូតូ'),
                      AmenityChip(label: 'បន្ទប់ទឹកក្នុង'),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Bottom Booking Button
          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Color(0xFFE5E5E5))),
            ),
            child: PrimaryButton(
              text: 'ស្នើសុំកក់',
              onPressed: () => Navigator.pushNamed(context, '/booking-request'),
            ),
          ),
        ],
      ),
    );
  }
}