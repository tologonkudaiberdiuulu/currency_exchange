import 'package:currency_exchange/core/extensions.dart';
import 'package:currency_exchange/core/localization/app_localizations.dart';
import 'package:currency_exchange/core/localization/locale_bloc/locale_bloc.dart';
import 'package:currency_exchange/core/theme/theme_bloc/theme_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.tr('settings.title'))),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          _SectionHeader(context.tr('language.title')),
          const _LanguageSection(),
          const Divider(height: 32),
          _SectionHeader(context.tr('settings.theme')),
          const _ThemeSection(),
        ],
      ),
    );
  }
}

class _LanguageSection extends StatelessWidget {
  const _LanguageSection();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LocaleBloc, LocaleState>(
      builder: (context, state) {
        final currentCode = switch (state) {
          LocaleReady(:final locale) => locale.languageCode,
          _ => AppLocalizations.deviceLanguageCode,
        };
        final current = AppLocalizationEnum.fromCode(currentCode);

        return Column(
          children: [
            for (final language in AppLocalizationEnum.values)
              _SelectableTile(
                icon: Icons.translate_outlined,
                label: language.label,
                selected: language == current,
                onTap: () => context.read<LocaleBloc>().add(
                  LocaleEvent.selected(language),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _ThemeSection extends StatelessWidget {
  const _ThemeSection();

  @override
  Widget build(BuildContext context) {
    const options = <(ThemeMode, IconData, String)>[
      (
        ThemeMode.system,
        Icons.brightness_auto_outlined,
        'settings.theme_system',
      ),
      (ThemeMode.light, Icons.light_mode_outlined, 'settings.theme_light'),
      (ThemeMode.dark, Icons.dark_mode_outlined, 'settings.theme_dark'),
    ];

    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (context, state) {
        return Column(
          children: [
            for (final (mode, icon, key) in options)
              _SelectableTile(
                icon: icon,
                label: context.tr(key),
                selected: mode == state.mode,
                onTap: () =>
                    context.read<ThemeBloc>().add(ThemeEvent.changed(mode)),
              ),
          ],
        );
      },
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(
        label.toUpperCase(),
        style: theme.textTheme.labelMedium?.copyWith(
          color: theme.colorScheme.primary,
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}

class _SelectableTile extends StatelessWidget {
  const _SelectableTile({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ListTile(
      leading: Icon(
        icon,
        color: selected ? scheme.primary : scheme.onSurfaceVariant,
      ),
      title: Text(label),
      trailing: selected ? Icon(Icons.check, color: scheme.primary) : null,
      onTap: onTap,
    );
  }
}
