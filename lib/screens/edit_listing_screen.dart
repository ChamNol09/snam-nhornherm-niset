// lib/screens/edit_listing_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/reusable_widgets.dart';

class EditListingScreen extends StatefulWidget {
  const EditListingScreen({super.key});

  @override
  State<EditListingScreen> createState() => _EditListingScreenState();
}

class _EditListingScreenState extends State<EditListingScreen> {
  String? _roomName = 'បន្ទប់ជួលទំនើប តែកែវ';
  String? _price = '85';
  String? _size = '25';
  String? _status = 'ទំនេរ (Available)';
  final List<String> _amenities = ['Wi-Fi', 'ចំណតម៉ូតូ', 'បន្ទប់ទឹកក្នុង'];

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
                    'កែប្រែព័ត៌មានបន្ទប់',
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
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Photos
                  Text(
                    'រូបភាពបន្ទប់',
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
                        ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.network(
                            'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?ixlib=rb-4.0.3&auto=format&fit=crop&w=200&q=80',
                            width: 100,
                            height: 100,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(width: 12),
                        // Add more button
                        GestureDetector(
                          onTap: () {},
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
                      ],
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Name
                  Text(
                    'ឈ្មោះបន្ទប់ / ផ្ទះ',
                    style: GoogleFonts.kantumruyPro(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    initialValue: _roomName,
                    onChanged: (v) => _roomName = v,
                    decoration: const InputDecoration(),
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
                              initialValue: _price,
                              keyboardType: TextInputType.number,
                              decoration: const InputDecoration(),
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
                              initialValue: _size,
                              keyboardType: TextInputType.number,
                              decoration: const InputDecoration(),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // Status
                  Text(
                    'ស្ថានភាព',
                    style: GoogleFonts.kantumruyPro(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<String>(
                    value: _status,
                    items: const [
                      DropdownMenuItem(value: 'ទំនេរ (Available)', child: Text('ទំនេរ (Available)')),
                      DropdownMenuItem(value: 'ពេញ (Full)', child: Text('ពេញ (Full)')),
                      DropdownMenuItem(value: 'កំពុងជួសជុល (Maintenance)', child: Text('កំពុងជួសជុល (Maintenance)')),
                    ],
                    onChanged: (v) => setState(() => _status = v),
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
                      _buildAmenityChip('Wi-Fi', true),
                      _buildAmenityChip('ម៉ាស៊ីនត្រជាក់', false),
                      _buildAmenityChip('ចំណតម៉ូតូ', true),
                      _buildAmenityChip('បន្ទប់ទឹកក្នុង', true),
                    ],
                  ),

                  const SizedBox(height: 48),
                ],
              ),
            ),
          ),

          // Save Button
          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Color(0xFFE5E5E5))),
            ),
            child: PrimaryButton(
              text: 'រក្សាទុកការកែប្រែ',
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAmenityChip(String label, bool checked) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: checked ? const Color(0xFF0D2A5C) : Colors.white,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: checked ? const Color(0xFF0D2A5C) : const Color(0xFFE5E5E5)),
        ),
        child: Text(
          label,
          style: GoogleFonts.kantumruyPro(
            fontSize: 13,
            color: checked ? Colors.white : const Color(0xFF1C1C1C),
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}