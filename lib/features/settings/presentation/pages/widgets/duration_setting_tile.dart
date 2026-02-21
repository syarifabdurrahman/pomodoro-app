import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Duration setting tile for configuring timer durations
class DurationSettingTile extends ConsumerStatefulWidget {
  final String title;
  final String subtitle;
  final int defaultMinutes;

  const DurationSettingTile({
    super.key,
    required this.title,
    required this.subtitle,
    this.defaultMinutes = 25,
  });

  @override
  ConsumerState<DurationSettingTile> createState() => _DurationSettingTileState();
}

class _DurationSettingTileState extends ConsumerState<DurationSettingTile> {
  late int _selectedMinutes;

  @override
  void initState() {
    super.initState();
    _selectedMinutes = widget.defaultMinutes;
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(widget.title),
      subtitle: Text(widget.subtitle),
      trailing: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primaryContainer,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          '$_selectedMinutes min',
          style: TextStyle(
            color: Theme.of(context).colorScheme.onPrimaryContainer,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      onTap: () => _showDurationDialog(),
    );
  }

  void _showDurationDialog() {
    showDialog(
      context: context,
      builder: (context) => _DurationDialog(
        initialMinutes: _selectedMinutes,
        title: widget.title,
        onSave: (minutes) {
          setState(() {
            _selectedMinutes = minutes;
          });
          // TODO: Save to settings
        },
      ),
    );
  }
}

/// Duration selection dialog
class _DurationDialog extends StatefulWidget {
  final int initialMinutes;
  final String title;
  final ValueChanged<int> onSave;

  const _DurationDialog({
    required this.initialMinutes,
    required this.title,
    required this.onSave,
  });

  @override
  State<_DurationDialog> createState() => _DurationDialogState();
}

class _DurationDialogState extends State<_DurationDialog> {
  late int _selectedMinutes;

  final List<int> _presets = [1, 5, 10, 15, 20, 25, 30, 45, 60];

  @override
  void initState() {
    super.initState();
    _selectedMinutes = widget.initialMinutes;
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.title),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Custom duration input
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.remove),
                onPressed: _selectedMinutes > 1
                    ? () => setState(() => _selectedMinutes--)
                    : null,
              ),
              Container(
                width: 80,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Theme.of(context).colorScheme.outline,
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '$_selectedMinutes',
                  style: Theme.of(context).textTheme.headlineSmall,
                  textAlign: TextAlign.center,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.add),
                onPressed: _selectedMinutes < 120
                    ? () => setState(() => _selectedMinutes++)
                    : null,
              ),
            ],
          ),

          const SizedBox(height: 24),

          // Quick presets
          Text(
            'Quick presets',
            style: Theme.of(context).textTheme.labelMedium,
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _presets.map((minutes) {
              final isSelected = minutes == _selectedMinutes;
              return FilterChip(
                label: Text('$minutes min'),
                selected: isSelected,
                onSelected: (_) {
                  setState(() => _selectedMinutes = minutes);
                },
                selectedColor: Theme.of(context).colorScheme.primaryContainer,
              );
            }).toList(),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () {
            widget.onSave(_selectedMinutes);
            Navigator.pop(context);
          },
          child: const Text('Save'),
        ),
      ],
    );
  }
}
