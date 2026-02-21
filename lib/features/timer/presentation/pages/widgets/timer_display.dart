import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/timer_provider.dart';

/// Timer display widget showing the countdown
class TimerDisplay extends ConsumerWidget {
  const TimerDisplay({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final timerState = ref.watch(timerProvider);

    return Column(
      children: [
        // Session type label
        Text(
          timerState.sessionType.displayName,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.w600,
              ),
        ),

        const SizedBox(height: 16),

        // Main timer display
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: 1),
          duration: const Duration(milliseconds: 300),
          builder: (context, value, child) {
            return Transform.scale(
              scale: 0.8 + (0.2 * value),
              child: child,
            );
          },
          child: Text(
            timerState.formattedTime,
            style: Theme.of(context).textTheme.displayLarge?.copyWith(
                  fontWeight: FontWeight.w300,
                  fontSize: 80,
                  color: _getTimerColor(context, timerState.status),
                ),
          ),
        ),

        const SizedBox(height: 24),

        // Progress indicator
        SizedBox(
          width: 200,
          child: LinearProgressIndicator(
            value: timerState.progress,
            backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
            valueColor: AlwaysStoppedAnimation<Color>(
              _getTimerColor(context, timerState.status),
            ),
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
          ),
        ),

        const SizedBox(height: 8),

        // Progress percentage
        Text(
          '${timerState.progressPercentage}%',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
        ),
      ],
    );
  }

  Color _getTimerColor(BuildContext context, TimerStatus status) {
    final colorScheme = Theme.of(context).colorScheme;

    switch (status) {
      case TimerStatus.running:
        return colorScheme.primary;
      case TimerStatus.paused:
        return colorScheme.secondary;
      case TimerStatus.completed:
        return colorScheme.tertiary;
      case TimerStatus.initial:
        return colorScheme.onSurface;
    }
  }
}
