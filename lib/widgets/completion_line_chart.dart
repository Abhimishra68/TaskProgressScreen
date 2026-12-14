import 'dart:math' as math;
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import 'glass_card.dart';

class CompletionLineChart extends StatelessWidget {
  const CompletionLineChart({
    super.key,
    required this.buckets,
  });

  final List<ChartBucket> buckets;

  @override
  Widget build(BuildContext context) {
    final maxVal = buckets.fold<int>(
      4,
      (prev, b) => math.max(prev, math.max(b.completed, b.pending)),
    );
    final maxY = (maxVal + 2).toDouble();

    final completedSpots = <FlSpot>[
      for (int i = 0; i < buckets.length; i++)
        FlSpot(i.toDouble(), buckets[i].completed.toDouble()),
    ];
    final pendingSpots = <FlSpot>[
      for (int i = 0; i < buckets.length; i++)
        FlSpot(i.toDouble(), buckets[i].pending.toDouble()),
    ];

    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Completion Velocity',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'Completed vs. Pending tasks over time',
                    style: TextStyle(
                      color: AppColors.textMuted,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              Row(
                children: const [
                  _LegendDot(color: AppColors.accentCyan, label: 'Done'),
                  SizedBox(width: 12),
                  _LegendDot(color: AppColors.accentPink, label: 'Pending'),
                ],
              ),
            ],
          ),
          const SizedBox(height: 18),
          RepaintBoundary(
            child: SizedBox(
              height: 210,
              child: LineChart(
                LineChartData(
                  minX: 0,
                  maxX: math.max(1, buckets.length - 1).toDouble(),
                  minY: 0,
                  maxY: maxY,
                  gridData: FlGridData(
                    show: true,
                    drawVerticalLine: false,
                    horizontalInterval: math.max(1, (maxY / 4).ceilToDouble()),
                    getDrawingHorizontalLine: (_) => FlLine(
                      color: AppColors.border.withValues(alpha: 0.45),
                      strokeWidth: 1,
                      dashArray: [4, 4],
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  titlesData: FlTitlesData(
                    topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 28,
                        interval: math.max(1, (maxY / 4).ceilToDouble()),
                        getTitlesWidget: (val, _) => Text(
                          val.toInt().toString(),
                          style: const TextStyle(
                            color: AppColors.textMuted,
                            fontSize: 11,
                          ),
                        ),
                      ),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 26,
                        interval: 1,
                        getTitlesWidget: (val, _) {
                          final idx = val.toInt();
                          if (idx < 0 || idx >= buckets.length) {
                            return const SizedBox.shrink();
                          }
                          return Padding(
                            padding: const EdgeInsets.only(top: 6),
                            child: Text(
                              buckets[idx].label,
                              style: const TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 11,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  lineTouchData: LineTouchData(
                    enabled: true,
                    touchTooltipData: LineTouchTooltipData(
                      getTooltipColor: (_) => AppColors.surfaceElevated,
                      getTooltipItems: (spots) {
                        return spots.map((s) {
                          final isDone = s.barIndex == 0;
                          return LineTooltipItem(
                            '${isDone ? "Done" : "Pending"}: ${s.y.toInt()}',
                            TextStyle(
                              color: isDone
                                  ? AppColors.accentCyan
                                  : AppColors.accentPink,
                              fontWeight: FontWeight.w700,
                              fontSize: 12,
                            ),
                          );
                        }).toList();
                      },
                    ),
                  ),
                  lineBarsData: [
                    LineChartBarData(
                      spots: completedSpots,
                      isCurved: true,
                      curveSmoothness: 0.35,
                      color: AppColors.accentCyan,
                      barWidth: 3,
                      dotData: FlDotData(
                        show: true,
                        getDotPainter: (_, __, ___, ____) => FlDotCirclePainter(
                          radius: 4,
                          color: AppColors.accentCyan,
                          strokeWidth: 2,
                          strokeColor: AppColors.bgDeep,
                        ),
                      ),
                      belowBarData: BarAreaData(
                        show: true,
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            AppColors.accentCyan.withValues(alpha: 0.28),
                            AppColors.accentCyan.withValues(alpha: 0.0),
                          ],
                        ),
                      ),
                    ),
                    LineChartBarData(
                      spots: pendingSpots,
                      isCurved: true,
                      curveSmoothness: 0.35,
                      color: AppColors.accentPink,
                      barWidth: 2.5,
                      dashArray: [6, 4],
                      dotData: FlDotData(
                        show: true,
                        getDotPainter: (_, __, ___, ____) => FlDotCirclePainter(
                          radius: 3.5,
                          color: AppColors.accentPink,
                          strokeWidth: 1.5,
                          strokeColor: AppColors.bgDeep,
                        ),
                      ),
                    ),
                  ],
                ),
                duration: const Duration(milliseconds: 300),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  const _LegendDot({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 9,
          height: 9,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 5),
        Text(
          label,
          style: const TextStyle(color: AppColors.textSecondary, fontSize: 12),
        ),
      ],
    );
  }
}
