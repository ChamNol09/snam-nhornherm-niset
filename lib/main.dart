// lib/main.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'routes.dart';

void main() {
  runApp(const SnamGnoGnimNissitApp());
}

class SnamGnoGnimNissitApp extends StatelessWidget {
  const SnamGnoGnimNissitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ស្នាមញញឹមនិស្សិត',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFFF5F5F5),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 0,
          centerTitle: false,
          iconTheme: IconThemeData(color: Color(0xFF1C1C1C)),
        ),
        textTheme: GoogleFonts.kantumruyProTextTheme(
          Theme.of(context).textTheme,
        ).copyWith(
          headlineLarge: GoogleFonts.bayon(
            fontSize: 28,
            fontWeight: FontWeight.w400,
            color: const Color(0xFF0D2A5C),
          ),
          headlineMedium: GoogleFonts.bayon(
            fontSize: 22,
            fontWeight: FontWeight.w400,
            color: const Color(0xFF0D2A5C),
          ),
          titleLarge: GoogleFonts.bayon(
            fontSize: 20,
            fontWeight: FontWeight.w400,
            color: const Color(0xFF0D2A5C),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF0D2A5C),
            foregroundColor: Colors.white,
            elevation: 3,
            shadowColor: const Color(0xFF0D2A5C).withOpacity(0.3),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            padding: const EdgeInsets.symmetric(vertical: 16),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFFF8F8F8),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFE5E5E5)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFE5E5E5)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFF0D2A5C), width: 1.5),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      ),
      initialRoute: '/splash',
      routes: Routes.getRoutes(),
    );
  }
}