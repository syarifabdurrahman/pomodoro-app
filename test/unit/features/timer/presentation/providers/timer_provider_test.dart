import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pomodoro_app/features/timer/presentation/providers/timer_provider.dart';

void main() {
  group('TimerProvider', () {
    late ProviderContainer container;

    setUp(() {
      container = ProviderContainer();
    });

    tearDown(() {
      container.dispose();
    });

    test('should start with initial state', () {
      final state = container.read(timerProvider);

      expect(state.status, TimerStatus.initial);
      expect(state.remainingSeconds, 1500);
      expect(state.sessionType, SessionType.work);
      expect(state.completedSessions, 0);
    });

    test('should start timer', () {
      final notifier = container.read(timerProvider.notifier);

      notifier.startTimer();

      // Check that status changed immediately
      final state = container.read(timerProvider);
      expect(state.status, TimerStatus.running);
    });

    test('should pause timer', () {
      final notifier = container.read(timerProvider.notifier);

      notifier.startTimer();
      notifier.pauseTimer();

      final state = container.read(timerProvider);

      expect(state.status, TimerStatus.paused);
    });

    test('should reset timer', () {
      final notifier = container.read(timerProvider.notifier);

      notifier.startTimer();
      notifier.resetTimer();

      final state = container.read(timerProvider);

      expect(state.status, TimerStatus.initial);
      expect(state.remainingSeconds, 1500);
    });

    test('should switch session type', () {
      final notifier = container.read(timerProvider.notifier);

      notifier.setSessionType(SessionType.shortBreak);

      final state = container.read(timerProvider);

      expect(state.sessionType, SessionType.shortBreak);
      expect(state.targetDuration, 300); // 5 minutes
      expect(state.remainingSeconds, 300);
    });

    test('should format time correctly', () {
      const state = TimerState(remainingSeconds: 3665);

      expect(state.formattedTime, '61:05');
    });

    test('should calculate progress correctly', () {
      const state = TimerState(
        remainingSeconds: 750,
        targetDuration: 1500,
      );

      expect(state.progress, 0.5);
      expect(state.progressPercentage, 50);
    });

    test('should get correct session display name', () {
      expect(SessionType.work.displayName, 'Work');
      expect(SessionType.shortBreak.displayName, 'Short Break');
      expect(SessionType.longBreak.displayName, 'Long Break');
    });

    test('should get correct default duration', () {
      expect(SessionType.work.defaultDuration, 1500);
      expect(SessionType.shortBreak.defaultDuration, 300);
      expect(SessionType.longBreak.defaultDuration, 900);
    });
  });
}
