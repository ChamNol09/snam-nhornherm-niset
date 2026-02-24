// lib/screens/add_listing_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/reusable_widgets.dart';

class AddListingScreen extends StatefulWidget {
  const AddListingScreen({super.key});

  @override
  State<AddListingScreen> createState() => _AddListingScreenState();
}

class _AddListingScreenState extends State<AddListingScreen> {
  final _formKey = GlobalKey<FormState>();
  String? _roomName;
  String? _price;
  String? _size;
  String? _type = 'បន្ទប់ជួល (Room)';
  final List<String> _amenities = [];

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
                    'បន្ថែមបន្ទប់ថ្មី',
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
            child: Form(
              key: _formKey,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Photo Upload
                    Text(
                      'រូបភាពបន្ទប់ (យ៉ាងតិច ៣)',
                      style: GoogleFonts.kantumruyPro(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 110,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          // Add Button
                          GestureDetector(
                            onTap: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('បានបញ្ចូលរូបភាព (mock)')),
                              );
                            },
                            child: Container(
                              width: 100,
                              height: 100,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: const Color(0xFF0D2A5C).withOpacity(0.3),
                                  width: 2,
                                ),
                                borderRadius: BorderRadius.circular(16),
                                color: const Color(0xFF0D2A5C).withOpacity(0.05),
                              ),
                              child: const Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.add_photo_alternate_outlined, color: Color(0xFF0D2A5C), size: 32),
                                  SizedBox(height: 4),
                                  Text(
                                    'បន្ថែម',
                                    style: TextStyle(fontSize: 11, color: Color(0xFF0D2A5C)),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          // Sample Photo
                          ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: Image.network(
                              'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?ixlib=rb-4.0.3&auto=format&fit=crop&w=200&q=80',
                              width: 100,
                              height: 100,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 32),

                    // Room Name
                    Text(
                      'ឈ្មោះបន្ទប់ / ផ្ទះ',
                      style: GoogleFonts.kantumruyPro(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextFormField(
                      decoration: const InputDecoration(
                        hintText: 'ឧ. បន្ទប់ជួលសុខសាន្ត',
                      ),
                      onSaved: (value) => _roomName = value,
                    ),

                    const SizedBox(height: 24),

                    // Price & Size
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'តម្លៃ (ដុល្លារ)',
                                style: GoogleFonts.kantumruyPro(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 8),
                              TextFormField(
                                keyboardType: TextInputType.number,
                                decoration: const InputDecoration(
                                  hintText: '80',
                                ),
                                onSaved: (value) => _price = value,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'ទំហំ (m²)',
                                style: GoogleFonts.kantumruyPro(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 8),
                              TextFormField(
                                keyboardType: TextInputType.number,
                                decoration: const InputDecoration(
                                  hintText: '20',
                                ),
                                onSaved: (value) => _size = value,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    // Type
                    Text(
                      'ប្រភេទ',
                      style: GoogleFonts.kantumruyPro(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<String>(
                      value: _type,
                      decoration: const InputDecoration(),
                      items: const [
                        DropdownMenuItem(value: 'បន្ទប់ជួល (Room)', child: Text('បន្ទប់ជួល (Room)')),
                        DropdownMenuItem(value: 'ផ្ទះល្វែង (Flat)', child: Text('ផ្ទះល្វែង (Flat)')),
                        DropdownMenuItem(value: 'ខុនដូ (Condo)', child: Text('ខុនដូ (Condo)')),
                      ],
                      onChanged: (value) => setState(() => _type = value),
                    ),

                    const SizedBox(height: 32),

                    // Location
                    Text(
                      'ទីតាំង',
                      style: GoogleFonts.kantumruyPro(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      height: 120,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF1F1F1),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: const Color(0xFFE5E5E5), width: 2),
                      ),
                      child: const Center(
                        child: Text(
                          'ផែនទីនឹងបង្ហាញនៅទីនេះ',
                          style: TextStyle(color: Color(0xFF9CA3AF)),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton.icon(
                        onPressed: () => Navigator.pushNamed(context, '/map-view'),
                        icon: const Icon(Icons.location_on_outlined, size: 18),
                        label: const Text('ជ្រើសរើសទីតាំងលើផែនទី'),
                        style: TextButton.styleFrom(foregroundColor: const Color(0xFF0D2A5C)),
                      ),
                    ),

                    const SizedBox(height: 32),

                    // Amenities
                    Text(
                      'បរិក្ខារ',
                      style: GoogleFonts.kantumruyPro(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        _buildAmenityChip('Wi-Fi'),
                        _buildAmenityChip('ម៉ាស៊ីនត្រជាក់'),
                        _buildAmenityChip('ចំណតម៉ូតូ'),
                        _buildAmenityChip('បន្ទប់ទឹកក្នុង'),
                      ],
                    ),

                    const SizedBox(height: 32),

                    // Description
                    Text(
                      'ការពិពណ៌នា',
                      style: GoogleFonts.kantumruyPro(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      maxLines: 5,
                      decoration: const InputDecoration(
                        hintText: 'សរសេរអំពីចំណុចពិសេសនៃបន្ទប់...',
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Bottom Button
          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Color(0xFFE5E5E5))),
            ),
            child: PrimaryButton(
              text: 'មើលគំរូ និងដាក់ផ្សាយ',
              onPressed: () => Navigator.pushNamed(context, '/listing-preview'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAmenityChip(String label) {
    final bool selected = _amenities.contains(label);
    return GestureDetector(
      onTap: () {
        setState(() {
          if (selected) {
            _amenities.remove(label);
          } else {
            _amenities.add(label);
          }
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFF0D2A5C) : Colors.white,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: selected ? const Color(0xFF0D2A5C) : const Color(0xFFE5E5E5),
          ),
        ),
        child: Text(
          label,
          style: GoogleFonts.kantumruyPro(
            fontSize: 13,
            color: selected ? Colors.white : const Color(0xFF1C1C1C),
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}