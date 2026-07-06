import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class HeroCard extends StatelessWidget {
  final Map<String, dynamic> tourData;

  const HeroCard({super.key, required this.tourData});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

    return Container(
      padding: const EdgeInsets.all(AppTheme.spacingLg),
      decoration: AppTheme.glassDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _buildFlag(tourData['homeFlag']),
              const SizedBox(width: AppTheme.spacingSm),
              Text('vs', style: textTheme.bodyMedium),
              const SizedBox(width: AppTheme.spacingSm),
              _buildFlag(tourData['awayFlag']),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: AppTheme.spacingSm, vertical: AppTheme.spacingXxs),
                decoration: BoxDecoration(
                  color: AppTheme.primary.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                  border: Border.all(color: AppTheme.primary, width: 1),
                ),
                child: Text(
                  tourData['format'].toUpperCase(),
                  style: textTheme.labelSmall?.copyWith(color: AppTheme.primary),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppTheme.spacingLg),
          Text(
            tourData['title'],
            style: textTheme.headlineLarge,
          ),
          const SizedBox(height: AppTheme.spacingXs),
          Text(
            tourData['dateRange'],
            style: textTheme.bodyMedium,
          ),
          const SizedBox(height: AppTheme.spacingLg),
          const Divider(height: 1),
          const SizedBox(height: AppTheme.spacingLg),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('SERIES SCORE', style: textTheme.labelSmall),
                    const SizedBox(height: AppTheme.spacingXs),
                    Text(
                      tourData['currentScoreline'],
                      style: textTheme.headlineMedium?.copyWith(color: AppTheme.primary),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppTheme.spacingSm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text('STATUS', style: textTheme.labelSmall),
                    const SizedBox(height: AppTheme.spacingXs),
                    Text(
                      tourData['currentSeriesStatus'],
                      style: textTheme.bodyLarge?.copyWith(color: AppTheme.success),
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.end,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFlag(String flagCode) {
    return Container(
      width: 24,
      height: 24,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: AppTheme.surfaceElevated,
      ),
      alignment: Alignment.center,
      child: Text(
        flagCode,
        style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
      ),
    );
  }
}
