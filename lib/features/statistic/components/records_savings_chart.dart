import 'dart:math' as math;

import 'package:dropit/core/models/currency.dart';
import 'package:dropit/features/statistic/records_analytics.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class RecordsSavingsChart extends StatelessWidget {
  const RecordsSavingsChart({
    super.key,
    required this.records,
    required this.pricePerCigarette,
    required this.currencyCode,
  });

  final List<DailySmokingRecord> records;
  final double pricePerCigarette;
  final String currencyCode;

  @override
  Widget build(BuildContext context) {
    final values = [
      for (final record in records) record.avoided * pricePerCigarette,
    ];
    final maxValue = values.fold<double>(
      1,
      (maximum, value) => math.max(maximum, value).toDouble(),
    );
    final l10n = AppLocalizations.of(context)!;
    final color = Theme.of(context).colorScheme.primary;
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.estimatedSavings,
              style: Theme.of(context).textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            Text(
              l10n.lastSevenDays,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 180,
              child: LineChart(
                LineChartData(
                  minY: 0,
                  maxY: maxValue == 0 ? 1 : maxValue * 1.2,
                  gridData: FlGridData(show: true, drawVerticalLine: false),
                  borderData: FlBorderData(show: false),
                  lineTouchData: LineTouchData(
                    touchTooltipData: LineTouchTooltipData(
                      getTooltipItems: (spots) => [
                        for (final spot in spots)
                          LineTooltipItem(
                            '${records[spot.x.toInt()].date.day}/${records[spot.x.toInt()].date.month}\n${formatCurrency(amount: spot.y, currencyCode: currencyCode, locale: Localizations.localeOf(context).toString())}',
                            TextStyle(
                              color: Theme.of(context)
                                  .colorScheme
                                  .onInverseSurface,
                            ),
                          ),
                      ],
                    ),
                  ),
                  titlesData: FlTitlesData(
                    topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    leftTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        // One label per day; without it the axis asks for
                        // half steps and each day is labelled twice.
                        interval: 1,
                        reservedSize: 28,
                        getTitlesWidget: (value, meta) {
                          final index = value.toInt();
                          if (index < 0 || index >= records.length) {
                            return const SizedBox.shrink();
                          }
                          return SideTitleWidget(
                            meta: meta,
                            child: Text(
                              records[index].date.day.toString(),
                              style: Theme.of(context).textTheme.labelSmall,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  lineBarsData: [
                    LineChartBarData(
                      spots: [
                        for (var index = 0; index < values.length; index++)
                          FlSpot(index.toDouble(), values[index]),
                      ],
                      isCurved: true,
                      // Savings never go below zero.
                      preventCurveOverShooting: true,
                      color: color,
                      barWidth: 3,
                      dotData: const FlDotData(show: true),
                      belowBarData: BarAreaData(
                        color: color.withValues(alpha: .12),
                        show: true,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
