import 'package:flutter/material.dart';
import '../data/tour_data.dart';
import '../theme/app_theme.dart';
import '../widgets/hero_card.dart';
import '../widgets/fixture_list.dart';
import '../widgets/live_test_panel.dart';

class TourOverviewScreen extends StatelessWidget {
  const TourOverviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final data = TourData.data;

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            // Desktop View (> 900px width)
            if (constraints.maxWidth > 900) {
              return _buildDesktopLayout(data);
            }
            // Mobile View
            return _buildMobileLayout(data);
          },
        ),
      ),
    );
  }

  Widget _buildDesktopLayout(Map<String, dynamic> data) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppTheme.spacingXxl),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1280),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 1,
                child: HeroCard(tourData: data['tour']),
              ),
              const SizedBox(width: AppTheme.spacingLg),
              Expanded(
                flex: 1,
                child: FixtureList(fixtures: data['fixtures']),
              ),
              const SizedBox(width: AppTheme.spacingLg),
              Expanded(
                flex: 1,
                child: LiveTestPanel(testData: data['currentTest']),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMobileLayout(Map<String, dynamic> data) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppTheme.spacingMd),
      child: Column(
        children: [
          HeroCard(tourData: data['tour']),
          const SizedBox(height: AppTheme.spacingMd),
          LiveTestPanel(testData: data['currentTest']),
          const SizedBox(height: AppTheme.spacingMd),
          FixtureList(fixtures: data['fixtures']),
        ],
      ),
    );
  }
}
