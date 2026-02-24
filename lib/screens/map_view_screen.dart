// lib/screens/map_view_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/reusable_widgets.dart';

class MapViewScreen extends StatelessWidget {
  const MapViewScreen({super.key});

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
                    'មើលលើផែនទី',
                    style: GoogleFonts.bayon(
                      fontSize: 20,
                      color: const Color(0xFF0D2A5C),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pushNamed(context, '/filters'),
                  icon: const Icon(Icons.tune_rounded, color: Color(0xFF0D2A5C)),
                ),
              ],
            ),
          ),

          // Map Placeholder
          Expanded(
            child: Stack(
              children: [
                // Mock Map Background
                Container(
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage(
                        'https://picsum.photos/id/1015/800/1200',
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                // Pins
                const Positioned(
                  top: 180,
                  left: 120,
                  child: Icon(
                    Icons.location_on_rounded,
                    color: Color(0xFFA32020),
                    size: 42,
                  ),
                ),
                const Positioned(
                  top: 280,
                  left: 240,
                  child: Icon(
                    Icons.location_on_rounded,
                    color: Color(0xFF0D2A5C),
                    size: 36,
                  ),
                ),
                const Positioned(
                  top: 420,
                  left: 180,
                  child: Icon(
                    Icons.location_on_rounded,
                    color: Color(0xFFC9A24D),
                    size: 38,
                  ),
                ),

                // Bottom Sheet Info
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 20,
                          offset: Offset(0, -4),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 40,
                          height: 5,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade300,
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          '12 បន្ទប់នៅក្បែរ',
                          style: GoogleFonts.bayon(fontSize: 18),
                        ),
                        const SizedBox(height: 12),
                        PrimaryButton(
                          text: 'មើលបញ្ជី',
                          onPressed: () => Navigator.pushNamed(context, '/search-results'),
                        ),
                      ],
                    ),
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