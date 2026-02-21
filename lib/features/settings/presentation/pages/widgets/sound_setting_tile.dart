import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Sound setting tile for enabling/disabling sounds
class SoundSettingTile extends ConsumerWidget {
  const SoundSettingTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // TODO: Connect to actual settings state
    final soundEnabled = true;
    final notificationsEnabled = true;

    return Column(
      children: [
        SwitchListTile(
          secondary: const Icon(Icons.volume_up),
          title: const Text('Sound'),
          subtitle: const Text('Play sound when session completes'),
          value: soundEnabled,
          onChanged: (value) {
            // TODO: Update sound setting
          },
        ),
        SwitchListTile(
          secondary: const Icon(Icons.notifications),
          title: const Text('Notifications'),
          subtitle: const Text('Send notification when session completes'),
          value: notificationsEnabled,
          onChanged: (value) {
            // TODO: Update notifications setting
          },
        ),
      ],
    );
  }
}
