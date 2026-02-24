// lib/screens/filters_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/reusable_widgets.dart';

class FiltersScreen extends StatefulWidget {
  const FiltersScreen({super.key});

  @override
  State<FiltersScreen> createState() => _FiltersScreenState();
}

class _FiltersScreenState extends State<FiltersScreen> {
  RangeValues _priceRange = const RangeValues(30, 250);
  final List<String> _selectedTypes = ['បន្ទប់ជួល'];
  final List<String> _selectedAmenities = ['Wi-Fi'];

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
                  icon: const Icon(Icons.close_rounded),
                ),
                const Expanded(
                  child: Text(
                    'តម្រងស្វែងរក',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0D2A5C),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    setState(() {
                      _priceRange = const RangeValues(30, 250);
                      _selectedTypes.clear();
                      _selectedAmenities.clear();
                    });
                  },
                  child: const Text(
                    'កំណត់ឡើងវិញ',
                    style: TextStyle(color: Color(0xFF6B6B6B)),
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Price Range
                  Text(
                    'តម្លៃ (ក្នុងមួយខែ)',
                    style: GoogleFonts.bayon(fontSize: 18, color: const Color(0xFF0D2A5C)),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: _priceInput('អប្បបរមា', _priceRange.start.round().toString()),
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12),
                        child: Text('—', style: TextStyle(fontSize: 20, color: Color(0xFF9CA3AF))),
                      ),
                      Expanded(
                        child: _priceInput('អតិបរមា', _priceRange.end.round().toString()),
                      ),
                    ],
                  ),
                  SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      activeTrackColor: const Color(0xFF0D2A5C),
                      inactiveTrackColor: const Color(0xFFE5E5E5),
                      thumbColor: Colors.white,
                      overlayColor: const Color(0xFF0D2A5C).withOpacity(0.2),
                    ),
                    child: RangeSlider(
                      values: _priceRange,
                      min: 10,
                      max: 500,
                      divisions: 49,
                      labels: RangeLabels(
                        '\$${_priceRange.start.round()}',
                        '\$${_priceRange.end.round()}',
                      ),
                      onChanged: (RangeValues values) {
                        setState(() => _priceRange = values);
                      },
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Type
                  Text(
                    'ប្រភេទកន្លែងស្នាក់នៅ',
                    style: GoogleFonts.bayon(fontSize: 18, color: const Color(0xFF0D2A5C)),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _buildTypeChip('បន្ទប់ជួល', true),
                      _buildTypeChip('ផ្ទះល្វែង', false),
                      _buildTypeChip('ខុនដូ', false),
                      _buildTypeChip('ចែកគ្នា (Shared)', false),
                    ],
                  ),

                  const SizedBox(height: 32),

                  // Amenities
                  Text(
                    'បរិក្ខារ និងសេវាកម្ម',
                    style: GoogleFonts.bayon(fontSize: 18, color: const Color(0xFF0D2A5C)),
                  ),
                  const SizedBox(height: 12),
                  Column(
                    children: [
                      _buildAmenityCheckbox('ម៉ាស៊ីនត្រជាក់'),
                      _buildAmenityCheckbox('Wi-Fi', true),
                      _buildAmenityCheckbox('ចំណតម៉ូតូ/ឡាន'),
                      _buildAmenityCheckbox('ផ្ទះបាយ'),
                      _buildAmenityCheckbox('អនុញ្ញាតអោយចិញ្ចឹមសត្វ'),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Show Results Button
          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Color(0xFFE5E5E5))),
            ),
            child: PrimaryButton(
              text: 'បង្ហាញលទ្ធផល (42)',
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ],
      ),
    );
  }

  Widget _priceInput(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFE5E5E5)),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 11, color: Color(0xFF9CA3AF))),
          Text(
            value,
            style: GoogleFonts.kantumruyPro(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF0D2A5C),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTypeChip(String label, bool selected) {
    return GestureDetector(
      onTap: () {
        setState(() {
          if (selected) {
            _selectedTypes.remove(label);
          } else {
            _selectedTypes.add(label);
          }
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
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
            fontSize: 14,
            color: selected ? Colors.white : const Color(0xFF1C1C1C),
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildAmenityCheckbox(String label, [bool initialChecked = false]) {
    final bool checked = _selectedAmenities.contains(label) || initialChecked;
    return GestureDetector(
      onTap: () {
        setState(() {
          if (checked) {
            _selectedAmenities.remove(label);
          } else {
            _selectedAmenities.add(label);
          }
        });
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFFE5E5E5)),
        ),
        child: Row(
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                border: Border.all(
                  color: checked ? const Color(0xFF0D2A5C) : const Color(0xFF9CA3AF),
                  width: 2,
                ),
                borderRadius: BorderRadius.circular(6),
                color: checked ? const Color(0xFF0D2A5C) : Colors.transparent,
              ),
              child: checked
                  ? const Icon(Icons.check, size: 16, color: Colors.white)
                  : null,
            ),
            const SizedBox(width: 12),
            Text(
              label,
              style: GoogleFonts.kantumruyPro(
                fontSize: 15,
                color: const Color(0xFF1C1C1C),
              ),
            ),
          ],
        ),
      ),
    );
  }
}