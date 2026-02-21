import 'package:flutter/material.dart';

/// Daily statistics chart showing session counts
class DailyStatsChart extends StatelessWidget {
  const DailyStatsChart({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: Connect to actual data
    final weeklyData = [4, 6, 3, 8, 5, 2, 0];
    final days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    final maxValue = weeklyData.reduce((a, b) => a > b ? a : b);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Day labels
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(
                7,
                (index) => SizedBox(
                  width: 36,
                  child: Text(
                    days[index],
                    style: Theme.of(context).textTheme.labelSmall,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 8),

            // Bar chart
            SizedBox(
              height: 120,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: List.generate(
                  7,
                  (index) {
                    final value = weeklyData[index];
                    final barHeight = maxValue > 0
                        ? (value / maxValue) * 100
                        : 0.0;

                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Value label
                        if (value > 0)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 4),
                            child: Text(
                              '$value',
                              style: Theme.of(context).textTheme.labelSmall,
                            ),
                          ),

                        // Bar
                        Container(
                          width: 24,
                          height: barHeight.toDouble(),
                          decoration: BoxDecoration(
                            color: value > 0
                                ? Theme.of(context).colorScheme.primary
                                : Theme.of(context).colorScheme.surfaceContainerHighest,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
