import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pomodoro_app/features/settings/presentation/pages/widgets/duration_setting_tile.dart';
import 'package:pomodoro_app/features/settings/presentation/pages/widgets/sound_setting_tile.dart';
import 'package:pomodoro_app/features/settings/presentation/pages/widgets/theme_setting_tile.dart';
import 'package:pomodoro_app/shared/providers/locale_provider.dart';

/// Settings page for app configuration
@RoutePage()
class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        children: const [
          // Theme section
          _SectionHeader(title: 'Appearance'),
          ThemeSettingTile(),

          const Divider(),

          // Timer section
          _SectionHeader(title: 'Timer'),
          DurationSettingTile(
            title: 'Work Duration',
            subtitle: 'Length of work sessions',
            defaultMinutes: 25,
          ),
          DurationSettingTile(
            title: 'Short Break',
            subtitle: 'Length of short breaks',
            defaultMinutes: 5,
          ),
          DurationSettingTile(
            title: 'Long Break',
            subtitle: 'Length of long breaks',
            defaultMinutes: 15,
          ),

          const Divider(),

          // Notifications section
          _SectionHeader(title: 'Notifications & Sound'),
          SoundSettingTile(),

          const Divider(),

          // Language section
          _SectionHeader(title: 'Language'),
          _LanguageSelector(),
        ],
      ),
    );
  }
}

/// Section header widget
class _SectionHeader extends StatelessWidget {
  final String title;

  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }
}

/// Language selector widget
class _LanguageSelector extends ConsumerWidget {
  const _LanguageSelector();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentLocale = ref.watch(localeProvider);

    return ListTile(
      leading: const Icon(Icons.language),
      title: const Text('Language'),
      subtitle: Text(_getLanguageName(currentLocale.languageCode)),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => _showLanguageDialog(context, ref),
    );
  }

  String _getLanguageName(String code) {
    switch (code) {
      case 'es':
        return 'Español';
      case 'fr':
        return 'Français';
      default:
        return 'English';
    }
  }

  void _showLanguageDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Select Language'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _LanguageOption(
              name: 'English',
              code: 'en',
              onTap: () {
                ref.read(localeProvider.notifier).setLocaleFromLanguageCode('en');
                Navigator.pop(context);
              },
            ),
            _LanguageOption(
              name: 'Español',
              code: 'es',
              onTap: () {
                ref.read(localeProvider.notifier).setLocaleFromLanguageCode('es');
                Navigator.pop(context);
              },
            ),
            _LanguageOption(
              name: 'Français',
              code: 'fr',
              onTap: () {
                ref.read(localeProvider.notifier).setLocaleFromLanguageCode('fr');
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _LanguageOption extends StatelessWidget {
  final String name;
  final String code;
  final VoidCallback onTap;

  const _LanguageOption({
    required this.name,
    required this.code,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(name),
      onTap: onTap,
    );
  }
}
