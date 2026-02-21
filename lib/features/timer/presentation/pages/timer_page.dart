import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pomodoro_app/features/timer/presentation/providers/timer_provider.dart';
import 'package:pomodoro_app/features/timer/presentation/pages/widgets/timer_display.dart';
import 'package:pomodoro_app/features/timer/presentation/pages/widgets/timer_controls.dart';
import 'package:pomodoro_app/features/timer/presentation/pages/widgets/session_indicator.dart';

/// Main timer page
@RoutePage()
class TimerPage extends ConsumerWidget {
  const TimerPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final timerState = ref.watch(timerProvider);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              // Session indicator
              const SessionIndicator(),

              const Spacer(flex: 2),

              // Timer display
              const TimerDisplay(),

              const Spacer(flex: 3),

              // Timer controls
              const TimerControls(),

              const SizedBox(height: 32),

              // Session type selector (chips)
              _SessionTypeChips(
                currentType: timerState.sessionType,
                onTypeSelected: (type) {
                  ref.read(timerProvider.notifier).setSessionType(type);
                },
              ),

              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}

/// Session type selector chips
class _SessionTypeChips extends StatelessWidget {
  final SessionType currentType;
  final ValueChanged<SessionType> onTypeSelected;

  const _SessionTypeChips({
    required this.currentType,
    required this.onTypeSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      alignment: WrapAlignment.center,
      children: SessionType.values.map((type) {
        final isSelected = type == currentType;
        return FilterChip(
          label: Text(type.displayName),
          selected: isSelected,
          onSelected: (_) => onTypeSelected(type),
          selectedColor: Theme.of(context).colorScheme.primaryContainer,
          checkmarkColor: Theme.of(context).colorScheme.onPrimaryContainer,
        );
      }).toList(),
    );
  }
}
