import 'package:flutter/material.dart';

/// Session history list showing recent completed sessions
class SessionHistoryList extends StatelessWidget {
  const SessionHistoryList({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: Connect to actual data
    final sessions = [
      _SessionData(type: 'Work', duration: '25 min', time: '10:30 AM'),
      _SessionData(type: 'Short Break', duration: '5 min', time: '10:05 AM'),
      _SessionData(type: 'Work', duration: '25 min', time: '9:35 AM'),
      _SessionData(type: 'Short Break', duration: '5 min', time: '9:05 AM'),
      _SessionData(type: 'Work', duration: '25 min', time: '8:30 AM'),
    ];

    if (sessions.isEmpty) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            children: [
              Icon(
                Icons.history,
                size: 48,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
              const SizedBox(height: 16),
              Text(
                'No sessions yet',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              Text(
                'Complete your first session to see history',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
              ),
            ],
          ),
        ),
      );
    }

    return Card(
      child: Column(
        children: [
          for (final session in sessions) _SessionTile(session: session),
        ],
      ),
    );
  }
}

class _SessionTile extends StatelessWidget {
  final _SessionData session;

  const _SessionTile({required this.session});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: _buildIcon(context),
      title: Text(session.type),
      subtitle: Text(session.time),
      trailing: Text(session.duration),
    );
  }

  Widget _buildIcon(BuildContext context) {
    final isWork = session.type == 'Work';
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: isWork
            ? Theme.of(context).colorScheme.primaryContainer
            : Theme.of(context).colorScheme.secondaryContainer,
        shape: BoxShape.circle,
      ),
      child: Icon(
        isWork ? Icons.work : Icons.free_breakfast,
        size: 20,
        color: isWork
            ? Theme.of(context).colorScheme.onPrimaryContainer
            : Theme.of(context).colorScheme.onSecondaryContainer,
      ),
    );
  }
}

class _SessionData {
  final String type;
  final String duration;
  final String time;

  _SessionData({
    required this.type,
    required this.duration,
    required this.time,
  });
}
