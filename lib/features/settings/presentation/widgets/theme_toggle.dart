import 'package:flutter/material.dart';
import '../../../../core/theme/color_scheme.dart';

class ThemeToggle extends StatelessWidget {
  const ThemeToggle({super.key});

  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      title: const Text('Dark Mode'),
      subtitle: const Text('Always enabled for optimal experience'),
      value: true,
      onChanged: null,
      activeTrackColor: AppColorScheme.primaryDark,
      secondary: const Icon(Icons.dark_mode),
    );
  }
}
