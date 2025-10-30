import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sa_movilessemana/core/theme/notifier/theme_notifier.dart';
import 'package:sa_movilessemana/core/theme/theme.dart';
import 'package:sa_movilessemana/shared/widgets/color_picker_button.dart';


class ConfigPage extends StatelessWidget {
  const ConfigPage({super.key});

  @override
  Widget build(BuildContext context) {
    final themeNotifier = context.watch<ThemeNotifier>();
    final localTheme = Theme.of(context).copyWith(
      appBarTheme: AppBarTheme(
        backgroundColor: Theme.of(context).colorScheme.tertiary,
        elevation: AppSpacing.elevationLg,
      ),
      cardTheme: CardThemeData(
        color: Theme.of(context).colorScheme.primaryContainer,
        elevation: AppSpacing.elevationMd,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        ),
      ),
    );

    return Theme(
      data: localTheme,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Personalización'),
          centerTitle: true,
        ),
        body: ListView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          children: [
            // Sección de Tema
            const _SectionTitle(title: 'Modo de Tema'),
            Card(
              child: Column(
                children: [
                  _ThemeModeOption(
                    title: 'Sistema',
                    subtitle: 'Sigue la configuración del dispositivo',
                    icon: Icons.brightness_auto,
                    value: ThemeMode.system,
                    groupValue: themeNotifier.themeMode,
                    onChanged: themeNotifier.setThemeMode,
                  ),
                  const Divider(),
                  _ThemeModeOption(
                    title: 'Claro',
                    subtitle: 'Tema con fondo claro',
                    icon: Icons.light_mode,
                    value: ThemeMode.light,
                    groupValue: themeNotifier.themeMode,
                    onChanged: themeNotifier.setThemeMode,
                  ),
                  const Divider(),
                  _ThemeModeOption(
                    title: 'Oscuro',
                    subtitle: 'Tema con fondo oscuro',
                    icon: Icons.dark_mode,
                    value: ThemeMode.dark,
                    groupValue: themeNotifier.themeMode,
                    onChanged: themeNotifier.setThemeMode,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xl),

            // Sección de Color
            const _SectionTitle(title: 'Color Principal'),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Selecciona un color para personalizar la aplicación',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    Wrap(
                      spacing: AppSpacing.sm,
                      runSpacing: AppSpacing.sm,
                      children: [
                        ColorPickerButton(
                          color: Colors.deepPurple,
                          isSelected: themeNotifier.customColor == Colors.deepPurple,
                          onTap: () => themeNotifier.setCustomColor(Colors.deepPurple),
                        ),
                        ColorPickerButton(
                          color: Colors.blue,
                          isSelected: themeNotifier.customColor == Colors.blue,
                          onTap: () => themeNotifier.setCustomColor(Colors.blue),
                        ),
                        ColorPickerButton(
                          color: Colors.teal,
                          isSelected: themeNotifier.customColor == Colors.teal,
                          onTap: () => themeNotifier.setCustomColor(Colors.teal),
                        ),
                        ColorPickerButton(
                          color: Colors.green,
                          isSelected: themeNotifier.customColor == Colors.green,
                          onTap: () => themeNotifier.setCustomColor(Colors.green),
                        ),
                        ColorPickerButton(
                          color: Colors.amber,
                          isSelected: themeNotifier.customColor == Colors.amber,
                          onTap: () => themeNotifier.setCustomColor(Colors.amber),
                        ),
                        ColorPickerButton(
                          color: Colors.orange,
                          isSelected: themeNotifier.customColor == Colors.orange,
                          onTap: () => themeNotifier.setCustomColor(Colors.orange),
                        ),
                        ColorPickerButton(
                          color: Colors.pink,
                          isSelected: themeNotifier.customColor == Colors.pink,
                          onTap: () => themeNotifier.setCustomColor(Colors.pink),
                        ),
                        ColorPickerButton(
                          color: Colors.red,
                          isSelected: themeNotifier.customColor == Colors.red,
                          onTap: () => themeNotifier.setCustomColor(Colors.red),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.xl),

            // Sección de Vista Previa
            const _SectionTitle(title: 'Vista Previa'),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  children: [
                    ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Theme.of(context).colorScheme.primary,
                        child: const Icon(Icons.person, color: Colors.white),
                      ),
                      title: const Text('Título de ejemplo'),
                      subtitle: const Text('Subtítulo con detalles adicionales'),
                      trailing: const Icon(Icons.arrow_forward_ios),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    FilledButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.palette),
                      label: const Text('Botón de Acción'),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Chip(
                          avatar: Icon(Icons.check, 
                            color: Theme.of(context).colorScheme.primary),
                          label: const Text('Etiqueta'),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Chip(
                          avatar: Icon(Icons.star,
                            color: Theme.of(context).colorScheme.primary),
                          label: const Text('Favorito'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        left: AppSpacing.md,
        bottom: AppSpacing.sm,
      ),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
      ),
    );
  }
}

class _ThemeModeOption extends StatelessWidget {
  const _ThemeModeOption({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.value,
    required this.groupValue,
    required this.onChanged,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final ThemeMode value;
  final ThemeMode groupValue;
  final ValueChanged<ThemeMode> onChanged;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onChanged(value),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        ),
        child: Row(
          children: [
            Icon(icon, size: 28),
            const SizedBox(width: AppSpacing.lg),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  Text(
                    subtitle,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).textTheme.bodySmall?.color,
                        ),
                  ),
                ],
              ),
            ),
            Radio<ThemeMode>(
              value: value,
              groupValue: groupValue,
              onChanged: (value) {
                if (value != null) onChanged(value);
              },
            ),
          ],
        ),
      ),
    );
  }
}