import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class FixtureList extends StatelessWidget {
  final List<dynamic> fixtures;

  const FixtureList({super.key, required this.fixtures});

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
          Text('Fixtures', style: textTheme.headlineMedium),
          const SizedBox(height: AppTheme.spacingMd),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: fixtures.length,
            separatorBuilder: (context, index) => const Divider(height: AppTheme.spacingLg),
            itemBuilder: (context, index) {
              final fixture = fixtures[index];
              return _buildFixtureRow(fixture, textTheme);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildFixtureRow(Map<String, dynamic> fixture, TextTheme textTheme) {
    Color statusColor;
    switch (fixture['status']) {
      case 'WON':
        statusColor = AppTheme.success;
        break;
      case 'LOST':
        statusColor = AppTheme.error;
        break;
      case 'LIVE':
        statusColor = AppTheme.warning;
        break;
      default:
        statusColor = AppTheme.textTertiary;
    }

    return Row(
      children: [
        SizedBox(
          width: 48,
          child: Text(
            fixture['format'],
            style: textTheme.labelSmall?.copyWith(color: AppTheme.textSecondary),
          ),
        ),
        Expanded(
          flex: 2,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(fixture['venue'], style: textTheme.bodyLarge),
              const SizedBox(height: 2),
              Text(fixture['date'], style: textTheme.bodySmall),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(
              horizontal: AppTheme.spacingSm, vertical: AppTheme.spacingXxs),
          decoration: BoxDecoration(
            color: statusColor.withOpacity(0.15),
            borderRadius: BorderRadius.circular(AppTheme.radiusSm),
            border: Border.all(color: statusColor.withOpacity(0.5), width: 1),
          ),
          child: Text(
            fixture['result'],
            style: AppTheme.monoStyle(12, statusColor, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}
