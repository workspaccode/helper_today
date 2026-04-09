import 'package:flutter/material.dart';
import 'package:helper_today/core/design_system/tokens/app_colors.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key, required this.themeMode, required this.onThemeChanged});

  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onThemeChanged;

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  late ThemeMode _themeMode;

  @override
  void initState() {
    super.initState();
    _themeMode = widget.themeMode;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الإعدادات'),
        centerTitle: true,
      ),
      body: ListView(
        children: [
          const _SectionHeader(title: 'المظهر'),
          _ThemeOption(
            title: 'فاتح',
            icon: Icons.light_mode,
            selected: _themeMode == ThemeMode.light,
            onTap: () => _setTheme(ThemeMode.light),
          ),
          _ThemeOption(
            title: 'داكن',
            icon: Icons.dark_mode,
            selected: _themeMode == ThemeMode.dark,
            onTap: () => _setTheme(ThemeMode.dark),
          ),
          _ThemeOption(
            title: 'تلقائي',
            icon: Icons.settings_suggest,
            selected: _themeMode == ThemeMode.system,
            onTap: () => _setTheme(ThemeMode.system),
          ),
          const Divider(),
          const _SectionHeader(title: 'اللغة'),
          ListTile(
            leading: const Icon(Icons.language),
            title: const Text('العربية'),
            subtitle: const Text('اللغة الحالية'),
            trailing: const Icon(Icons.check, color: AppColors.primary),
            onTap: () {},
          ),
          const Divider(),
          const _SectionHeader(title: 'حول'),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('مساعدي اليوم'),
            subtitle: const Text('الإصدار 1.0.0'),
            onTap: () {},
          ),
        ],
      ),
    );
  }

  void _setTheme(ThemeMode mode) {
    setState(() => _themeMode = mode);
    widget.onThemeChanged(mode);
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.bold,
            ),
      ),
    );
  }
}

class _ThemeOption extends StatelessWidget {
  const _ThemeOption({
    required this.title,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      trailing: selected
          ? const Icon(Icons.check, color: AppColors.primary)
          : null,
      onTap: onTap,
    );
  }
}
