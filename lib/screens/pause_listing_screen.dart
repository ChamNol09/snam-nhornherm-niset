// lib/screens/pause_listing_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/reusable_widgets.dart';

class PauseListingScreen extends StatefulWidget {
  const PauseListingScreen({super.key});

  @override
  State<PauseListingScreen> createState() => _PauseListingScreenState();
}

class _PauseListingScreenState extends State<PauseListingScreen> {
  String? _reason;
  DateTime? _startDate;
  DateTime? _endDate;

  @override
  Widget build(BuildContext context) {
    final listing = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>? ??
        {
          'title': 'បន្ទប់ជួលទំនើប តែកែវ',
          'image': 'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?ixlib=rb-4.0.3&auto=format&fit=crop&w=400&q=80',
        };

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
                    'ផ្អាកការផ្សព្វផ្សាយ',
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
                  // Listing Preview
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: const Color(0xFFE5E5E5)),
                    ),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(
                            listing['image'],
                            width: 64,
                            height: 64,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            listing['title'],
                            style: GoogleFonts.bayon(fontSize: 15),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 32),

                  Text(
                    'រយៈពេលផ្អាក',
                    style: GoogleFonts.kantumruyPro(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () async {
                            final date = await showDatePicker(
                              context: context,
                              initialDate: DateTime.now(),
                              firstDate: DateTime.now(),
                              lastDate: DateTime.now().add(const Duration(days: 365)),
                            );
                            if (date != null) setState(() => _startDate = date);
                          },
                          child: Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: const Color(0xFFE5E5E5)),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('ចាប់ផ្តើម', style: TextStyle(fontSize: 12, color: Color(0xFF9CA3AF))),
                                const SizedBox(height: 4),
                                Text(
                                  _startDate != null ? '${_startDate!.day}/${_startDate!.month}' : 'ជ្រើសរើស',
                                  style: GoogleFonts.kantumruyPro(fontSize: 15),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: GestureDetector(
                          onTap: () async {
                            final date = await showDatePicker(
                              context: context,
                              initialDate: _startDate ?? DateTime.now(),
                              firstDate: _startDate ?? DateTime.now(),
                              lastDate: DateTime.now().add(const Duration(days: 365)),
                            );
                            if (date != null) setState(() => _endDate = date);
                          },
                          child: Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: const Color(0xFFE5E5E5)),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('បញ្ចប់', style: TextStyle(fontSize: 12, color: Color(0xFF9CA3AF))),
                                const SizedBox(height: 4),
                                Text(
                                  _endDate != null ? '${_endDate!.day}/${_endDate!.month}' : 'ជ្រើសរើស',
                                  style: GoogleFonts.kantumruyPro(fontSize: 15),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 32),

                  Text(
                    'មូលហេតុ',
                    style: GoogleFonts.kantumruyPro(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Column(
                    children: [
                      _buildReasonOption('ជួសជុលបន្ទប់'),
                      _buildReasonOption('ឈប់ជួលសិន'),
                      _buildReasonOption('ធ្វើដំណើរ'),
                      _buildReasonOption('ផ្សេងៗ'),
                    ],
                  ),
                ],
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
              text: 'ផ្អាកការផ្សព្វផ្សាយ',
              onPressed: (_startDate != null && _endDate != null && _reason != null)
                  ? () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('បានផ្អាកការផ្សព្វផ្សាយរួចរាល់')),
                      );
                      Navigator.pop(context);
                    }
                  : null,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReasonOption(String reason) {
    final bool selected = _reason == reason;
    return GestureDetector(
      onTap: () => setState(() => _reason = reason),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFF0D2A5C) : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected ? const Color(0xFF0D2A5C) : const Color(0xFFE5E5E5),
          ),
        ),
        child: Text(
          reason,
          style: GoogleFonts.kantumruyPro(
            fontSize: 15,
            color: selected ? Colors.white : const Color(0xFF1C1C1C),
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}