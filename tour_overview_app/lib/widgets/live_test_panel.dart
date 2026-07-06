import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class LiveTestPanel extends StatelessWidget {
  final Map<String, dynamic> testData;

  const LiveTestPanel({super.key, required this.testData});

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
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  testData['title'],
                  style: textTheme.headlineMedium,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: AppTheme.spacingMd),
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: AppTheme.warning,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppTheme.spacingLg),
          _buildInnings(testData['innings'], textTheme),
          const SizedBox(height: AppTheme.spacingLg),
          const Divider(height: 1),
          const SizedBox(height: AppTheme.spacingLg),
          Text('Key Performers', style: textTheme.labelSmall),
          const SizedBox(height: AppTheme.spacingSm),
          _buildPerformers(testData['keyPerformers'], textTheme),
          const SizedBox(height: AppTheme.spacingLg),
          const Divider(height: 1),
          const SizedBox(height: AppTheme.spacingLg),
          _buildPitchWeather(testData, textTheme),
        ],
      ),
    );
  }

  Widget _buildInnings(List<dynamic> innings, TextTheme textTheme) {
    return Column(
      children: innings.map((inning) {
        return Padding(
          padding: const EdgeInsets.only(bottom: AppTheme.spacingMd),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(inning['team'], style: textTheme.bodyLarge, overflow: TextOverflow.ellipsis),
                    Text(inning['label'], style: textTheme.bodySmall, overflow: TextOverflow.ellipsis),
                  ],
                ),
              ),
              const SizedBox(width: AppTheme.spacingSm),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    inning['score'],
                    style: AppTheme.monoStyle(18, AppTheme.textPrimary, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    inning['detail'],
                    style: textTheme.bodySmall,
                  ),
                ],
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildPerformers(List<dynamic> performers, TextTheme textTheme) {
    return Column(
      children: performers.map((performer) {
        return Padding(
          padding: const EdgeInsets.only(bottom: AppTheme.spacingSm),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('${performer['team']}: ', style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold)),
              Expanded(
                child: Text(
                  '${performer['summary']} (${performer['detail']})',
                  style: textTheme.bodyMedium,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildPitchWeather(Map<String, dynamic> data, TextTheme textTheme) {
    final weather = data['weather'];
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('PITCH REPORT', style: textTheme.labelSmall),
              const SizedBox(height: AppTheme.spacingXs),
              Text(data['pitchReport'], style: textTheme.bodyMedium),
            ],
          ),
        ),
        const SizedBox(width: AppTheme.spacingLg),
        Expanded(
          flex: 1,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('WEATHER', style: textTheme.labelSmall),
              const SizedBox(height: AppTheme.spacingXs),
              Text('${weather['tempCelsius']}°C', style: textTheme.bodyLarge),
              Text('${weather['condition']}, ${weather['wind']}', style: textTheme.bodySmall),
            ],
          ),
        ),
      ],
    );
  }
}
