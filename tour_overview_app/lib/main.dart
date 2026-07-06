import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/tour_overview_screen.dart';

import 'package:google_fonts/google_fonts.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  GoogleFonts.config.allowRuntimeFetching = false;
  runApp(const TourOverviewApp());
}

class TourOverviewApp extends StatelessWidget {
  const TourOverviewApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tour Overview',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const TourOverviewScreen(),
    );
  }
}
