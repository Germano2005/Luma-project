import 'package:flutter/material.dart';
import 'package:luma/home.dart';
import 'package:google_fonts/google_fonts.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Luma - Cuidado Feminino',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF9e182b),
          primary: const Color(0xFF9e182b),
          secondary: const Color(0xFFf2afbc),
          surface: const Color(0xFFfef1e4),
          background: const Color(0xFFfef1e4),
        ),
        scaffoldBackgroundColor: const Color(0xFFfef1e4),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFfef1e4),
          foregroundColor: Color(0xFF9e182b),
          elevation: 0,
        ),
        textTheme: GoogleFonts.albertSansTextTheme(
          ThemeData.light().textTheme,
        ).copyWith(
          displayLarge: GoogleFonts.albertSans(
            color: const Color(0xFF19070b),
            fontWeight: FontWeight.bold,
          ),
          displayMedium: GoogleFonts.albertSans(
            color: const Color(0xFF19070b),
            fontWeight: FontWeight.bold,
          ),
          headlineMedium: GoogleFonts.albertSans(
            color: const Color(0xFF19070b),
            fontWeight: FontWeight.bold,
          ),
          titleLarge: GoogleFonts.albertSans(
            color: const Color(0xFF19070b),
          ),
          bodyLarge: GoogleFonts.albertSans(
            color: const Color(0xFF19070b),
          ),
          bodyMedium: GoogleFonts.albertSans(
            color: const Color(0xFF19070b),
          ),
        ),
        useMaterial3: true,
      ),
      home: const Home(),
    );
  }
}