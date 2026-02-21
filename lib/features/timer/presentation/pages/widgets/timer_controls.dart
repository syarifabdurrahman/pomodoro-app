import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/timer_provider.dart';

/// Timer controls widget with play/pause/reset buttons
class TimerControls extends ConsumerWidget {
  const TimerControls({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final timerState = ref.watch(timerProvider);
    final notifier = ref.read(timerProvider.notifier);

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Reset button
        _ControlButton(
          icon: Icons.refresh,
          label: 'Reset',
          onPressed: () {
            notifier.resetTimer();
          },
          backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
          iconColor: Theme.of(context).colorScheme.onSurfaceVariant,
        ),

        const SizedBox(width: 24),

        // Play/Pause button (larger)
        _ControlButton(
          icon: timerState.status == TimerStatus.running
              ? Icons.pause
              : Icons.play_arrow,
          label: timerState.status == TimerStatus.running ? 'Pause' : 'Start',
          onPressed: () {
            if (timerState.status == TimerStatus.running) {
              notifier.pauseTimer();
            } else {
              notifier.startTimer();
            }
          },
          isPrimary: true,
          size: 80,
        ),

        const SizedBox(width: 24),

        // Skip button
        _ControlButton(
          icon: Icons.skip_next,
          label: 'Skip',
          onPressed: () {
            notifier.skipSession();
          },
          backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
          iconColor: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
      ],
    );
  }
}

/// Custom control button widget
class _ControlButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onPressed;
  final Color? backgroundColor;
  final Color? iconColor;
  final bool isPrimary;
  final double size;

  const _ControlButton({
    required this.icon,
    required this.label,
    required this.onPressed,
    this.backgroundColor,
    this.iconColor,
    this.isPrimary = false,
    this.size = 56,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveBackgroundColor = backgroundColor ??
        (isPrimary ? Theme.of(context).colorScheme.primary : null);

    final effectiveIconColor = iconColor ??
        (isPrimary
            ? Theme.of(context).colorScheme.onPrimary
            : Theme.of(context).colorScheme.onSurface);

    return Column(
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: effectiveBackgroundColor,
            shape: BoxShape.circle,
            boxShadow: isPrimary
                ? [
                    BoxShadow(
                      color: Theme.of(context).colorScheme.shadow.withOpacity(0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : null,
          ),
          child: IconButton(
            icon: Icon(icon, size: isPrimary ? 36 : 24),
            onPressed: onPressed,
            color: effectiveIconColor,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: effectiveIconColor,
              ),
        ),
      ],
    );
  }
}
