// lib/screens/university_selection_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/reusable_widgets.dart';

class UniversitySelectionScreen extends StatelessWidget {
  const UniversitySelectionScreen({super.key});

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
                    'ជ្រើសរើសសាកលវិទ្យាល័យ',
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

          // Search
          Padding(
            padding: const EdgeInsets.all(20),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'ស្វែងរកឈ្មោះសាលា...',
                prefixIcon: const Icon(Icons.search_rounded, color: Color(0xFF9CA3AF)),
              ),
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'ពេញនិយម',
                    style: GoogleFonts.bayon(
                      fontSize: 18,
                      color: const Color(0xFF0D2A5C),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Universities Grid
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 1.1,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                    ),
                    itemCount: 6,
                    itemBuilder: (context, index) {
                      final unis = [
                        {'name': 'RUPP', 'full': 'សាកលវិទ្យាល័យភូមិន្ទភ្នំពេញ', 'count': '342'},
                        {'name': 'IFL', 'full': 'IFL', 'count': '120'},
                        {'name': 'SETEC', 'full': 'សេតិច', 'count': '85'},
                        {'name': 'RULE', 'full': 'នីតិសាស្ត្រ', 'count': '210'},
                        {'name': 'ITC', 'full': 'តិចណូ', 'count': '156'},
                        {'name': 'NU', 'full': 'ន័រតុន', 'count': '98'},
                      ];
                      final uni = unis[index];

                      return GestureDetector(
                        onTap: () => Navigator.pushNamed(context, '/search-results'),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: const Color(0xFFE5E5E5)),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 64,
                                height: 64,
                                decoration: BoxDecoration(
                                  color: index % 3 == 0
                                      ? const Color(0xFF0D2A5C)
                                      : index % 3 == 1
                                          ? const Color(0xFFA32020)
                                          : const Color(0xFFC9A24D),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Center(
                                  child: Text(
                                    uni['name']!,
                                    style: GoogleFonts.bayon(
                                      fontSize: 18,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                uni['full']!,
                                style: GoogleFonts.kantumruyPro(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              Text(
                                '${uni['count']} កន្លែង',
                                style: GoogleFonts.kantumruyPro(
                                  fontSize: 11,
                                  color: const Color(0xFF6B6B6B),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}