import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../models/task_item.dart';
import '../theme/app_theme.dart';
import 'glass_card.dart';

class CategoryDonutChart extends StatefulWidget {
  const CategoryDonutChart({
    super.key,
    required this.timingBreakdown,
    required this.categoryBreakdown,
  });

  final Map<CompletionTiming, int> timingBreakdown;
  final Map<TaskCategory, int> categoryBreakdown;

  @override
  State<CategoryDonutChart> createState() => _CategoryDonutChartState();
}

class _CategoryDonutChartState extends State<CategoryDonutChart> {
  bool _showCategories = true;
  int _touchedIndex = -1;

  @override
  Widget build(BuildContext context) {
    final entries = _showCategories
        ? widget.categoryBreakdown.entries
            .where((e) => e.value > 0)
            .map((e) => _SliceItem(e.key.label, e.value, e.key.color))
            .toList()
        : [
            _SliceItem(
              'Early',
              widget.timingBreakdown[CompletionTiming.early] ?? 0,
              AppColors.accentEmerald,
            ),
            _SliceItem(
              'On Time',
              widget.timingBreakdown[CompletionTiming.onTime] ?? 0,
              AppColors.accentCyan,
            ),
            _SliceItem(
              'Late',
              widget.timingBreakdown[CompletionTiming.late] ?? 0,
              AppColors.accentAmber,
            ),
            _SliceItem(
              'Pending',
              widget.timingBreakdown[CompletionTiming.pending] ?? 0,
              AppColors.accentPink,
            ),
          ].where((s) => s.count > 0).toList();

    final total = entries.fold<int>(0, (sum, e) => sum + e.count);

    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _showCategories ? 'Tasks by Category' : 'Completion Timing',
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    const Text(
                      'Tap any slice to inspect distribution',
                      style: TextStyle(
                        color: AppColors.textMuted,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  color: AppColors.bgDeep.withValues(alpha: 0.7),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.border),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _TogglePill(
                      label: 'Category',
                      active: _showCategories,
                      onTap: () => setState(() {
                        _showCategories = true;
                        _touchedIndex = -1;
                      }),
                    ),
                    _TogglePill(
                      label: 'Timing',
                      active: !_showCategories,
                      onTap: () => setState(() {
                        _showCategories = false;
                        _touchedIndex = -1;
                      }),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          if (entries.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 36),
              child: Center(
                child: Text(
                  'No tasks in this period yet.',
                  style: TextStyle(color: AppColors.textMuted),
                ),
              ),
            )
          else
            Row(
              children: [
                RepaintBoundary(
                  child: SizedBox(
                    width: 160,
                    height: 160,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        PieChart(
                          PieChartData(
                            sectionsSpace: 3,
                            centerSpaceRadius: 46,
                            pieTouchData: PieTouchData(
                              touchCallback: (event, response) {
                                if (!event.isInterestedForInteractions ||
                                    response == null ||
                                    response.touchedSection == null) {
                                  if (_touchedIndex != -1) {
                                    setState(() => _touchedIndex = -1);
                                  }
                                  return;
                                }
                                setState(() {
                                  _touchedIndex = response
                                      .touchedSection!.touchedSectionIndex;
                                });
                              },
                            ),
                            sections: [
                              for (int i = 0; i < entries.length; i++)
                                PieChartSectionData(
                                  value: entries[i].count.toDouble(),
                                  color: entries[i].color,
                                  radius: _touchedIndex == i ? 34 : 26,
                                  showTitle: false,
                                ),
                            ],
                          ),
                          swapAnimationDuration:
                              const Duration(milliseconds: 260),
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              _touchedIndex >= 0 &&
                                      _touchedIndex < entries.length
                                  ? '${entries[_touchedIndex].count}'
                                  : '$total',
                              style: const TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Text(
                              _touchedIndex >= 0 &&
                                      _touchedIndex < entries.length
                                  ? entries[_touchedIndex].label
                                  : 'Total',
                              style: const TextStyle(
                                color: AppColors.textMuted,
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 18),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (int i = 0; i < entries.length; i++)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 5),
                          child: Row(
                            children: [
                              Container(
                                width: 10,
                                height: 10,
                                decoration: BoxDecoration(
                                  color: entries[i].color,
                                  borderRadius: BorderRadius.circular(3),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  entries[i].label,
                                  style: TextStyle(
                                    color: _touchedIndex == i
                                        ? Colors.white
                                        : AppColors.textSecondary,
                                    fontSize: 13,
                                    fontWeight: _touchedIndex == i
                                        ? FontWeight.w700
                                        : FontWeight.w500,
                                  ),
                                ),
                              ),
                              Text(
                                '${entries[i].count} (${((entries[i].count / total) * 100).round()}%)',
                                style: const TextStyle(
                                  color: AppColors.textPrimary,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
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
}

class _SliceItem {
  const _SliceItem(this.label, this.count, this.color);
  final String label;
  final int count;
  final Color color;
}

class _TogglePill extends StatelessWidget {
  const _TogglePill({
    required this.label,
    required this.active,
    required this.onTap,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: active ? AppColors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(9),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: active ? Colors.white : AppColors.textMuted,
            fontSize: 11,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
