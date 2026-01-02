import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'features/feed/presentation/pages/feed_page.dart';

void main() {
  runApp(const TestApp());
}

class TestApp extends StatelessWidget {
  const TestApp({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.fromSeed(seedColor: const Color(0xFF7A6CF2));
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Test App',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: colorScheme,
        textTheme: GoogleFonts.plusJakartaSansTextTheme(),
      ),
      home: const FeedPage(),
    );
  }
}
