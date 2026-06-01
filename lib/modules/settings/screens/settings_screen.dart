import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_provider_architecture/core/extensions/context_extensions.dart';
import 'package:flutter_provider_architecture/core/localization/app_languages.dart';
import 'package:flutter_provider_architecture/core/localization/language_provider.dart';
import 'package:flutter_provider_architecture/core/providers/theme_provider.dart';
import 'package:flutter_provider_architecture/core/theme/app_colors.dart';
import 'package:flutter_provider_architecture/core/theme/app_radius.dart';
import 'package:flutter_provider_architecture/core/theme/app_spacing.dart';
import 'package:flutter_provider_architecture/widgets/selection/custom_switch.dart';
import 'package:provider/provider.dart';

/// Screen managing application preferences like language and dark-mode toggling.
class SettingsScreen extends StatelessWidget {
  /// Constructor.
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : Colors.white,
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.pagePaddingHorizontal),
        children: [
          // ── Appearance Section ──
          const _SectionTitle(title: 'Appearance'),
          const SizedBox(height: AppSpacing.sm),

          Consumer<ThemeProvider>(
            builder: (context, themeProvider, _) {
              return Container(
                margin: const EdgeInsets.only(bottom: AppSpacing.xs),
                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkCardBackground : Colors.white,
                  borderRadius: AppRadius.borderRadiusSm,
                  border: Border.all(
                    color: isDark ? AppColors.darkBorder : AppColors.border,
                  ),
                ),
                child: CustomSwitch(
                  value: themeProvider.isDarkMode,
                  onChanged: (_) => themeProvider.toggleTheme(),
                  label: 'Dark Mode',
                ),
              );
            },
          ),

          Consumer<ThemeProvider>(
            builder: (context, themeProvider, _) {
              return Container(
                margin: const EdgeInsets.only(bottom: AppSpacing.xs),
                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkCardBackground : Colors.white,
                  borderRadius: AppRadius.borderRadiusSm,
                  border: Border.all(
                    color: isDark ? AppColors.darkBorder : AppColors.border,
                  ),
                ),
                child: CustomSwitch(
                  value: themeProvider.isSystemTheme,
                  onChanged: (value) {
                    themeProvider.setThemeMode(
                      value ? ThemeMode.system : ThemeMode.light,
                    );
                  },
                  label: 'System Theme',
                ),
              );
            },
          ),

          const SizedBox(height: AppSpacing.sectionGap),

          // ── Language Section ──
          const _SectionTitle(title: 'Language'),
          const SizedBox(height: AppSpacing.sm),

          Consumer<LanguageProvider>(
            builder: (context, langProvider, _) {
              return _SettingsTile(
                icon: Icons.language,
                title: 'Language',
                subtitle: langProvider.currentLanguageName,
                onTap: () => _showLanguagePicker(context, langProvider),
              );
            },
          ),

          const SizedBox(height: AppSpacing.sectionGap),

          // ── General Section ──
          const _SectionTitle(title: 'General'),
          const SizedBox(height: AppSpacing.sm),

          _SettingsTile(
            icon: Icons.notifications_outlined,
            title: 'Notifications',
            onTap: () {},
          ),
          _SettingsTile(
            icon: Icons.privacy_tip_outlined,
            title: 'Privacy Policy',
            onTap: () {},
          ),
          _SettingsTile(
            icon: Icons.description_outlined,
            title: 'Terms of Service',
            onTap: () {},
          ),
          const _SettingsTile(
            icon: Icons.info_outline,
            title: 'App Version',
            subtitle: '1.0.0 (Build 1)',
          ),
        ],
      ),
    );
  }

  void _showLanguagePicker(
    BuildContext context,
    LanguageProvider langProvider,
  ) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: AppSpacing.md),
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.textTertiary,
                  borderRadius: AppRadius.borderRadiusCircular,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                'Select Language',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: AppSpacing.md),
              ...AppLanguages.supportedLocales.map((locale) {
                final isSelected = langProvider.currentLocale.languageCode ==
                    locale.languageCode;
                final flag = locale.languageCode == 'en' ? '🇺🇸' : '🇮🇳';

                return ListTile(
                  title: Text(AppLanguages.languageNames[locale] ?? 'Unknown'),
                  leading: Text(flag, style: const TextStyle(fontSize: 24)),
                  trailing: isSelected
                      ? const Icon(Icons.check, color: AppColors.primary)
                      : null,
                  onTap: () async {
                    await langProvider.changeLanguage(locale);
                    if (context.mounted) {
                      // Apply translation locale using context.setLocale from easy_localization
                      await context.setLocale(locale);
                      if (context.mounted) {
                        Navigator.pop(context);
                      }
                    }
                  },
                );
              }),
              const SizedBox(height: AppSpacing.lg),
            ],
          ),
        );
      },
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: context.textTheme.titleSmall?.copyWith(
        color: AppColors.textSecondary,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  const _SettingsTile({
    required this.icon,
    required this.title,
    this.subtitle,
    this.onTap,
    // ignore: unused_element_parameter
    this.trailing,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.xs),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCardBackground : Colors.white,
        borderRadius: AppRadius.borderRadiusSm,
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.border,
        ),
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.primaryContainer,
            borderRadius: AppRadius.borderRadiusSm,
          ),
          child: Icon(icon, color: AppColors.primary, size: 20),
        ),
        title: Text(title, style: context.textTheme.titleSmall),
        subtitle: subtitle != null
            ? Text(
                subtitle!,
                style: context.textTheme.bodySmall?.copyWith(
                  color: AppColors.textTertiary,
                ),
              )
            : null,
        trailing: trailing ??
            (onTap != null
                ? const Icon(Icons.chevron_right, color: AppColors.textTertiary)
                : null),
        onTap: onTap,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.borderRadiusSm,
        ),
      ),
    );
  }
}
