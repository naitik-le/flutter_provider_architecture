import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_provider_architecture/core/localization/app_languages.dart';
import 'package:flutter_provider_architecture/core/localization/language_provider.dart';
import 'package:flutter_provider_architecture/core/providers/theme_provider.dart';
import 'package:flutter_provider_architecture/core/theme/app_colors.dart';
import 'package:flutter_provider_architecture/core/theme/app_radius.dart';
import 'package:flutter_provider_architecture/core/theme/app_spacing.dart';
import 'package:flutter_provider_architecture/modules/profile/widgets/logout_button.dart';
import 'package:flutter_provider_architecture/modules/profile/widgets/profile_header.dart';
import 'package:flutter_provider_architecture/routes/app_routes.dart';
import 'package:flutter_provider_architecture/widgets/display/option_tile.dart';
import 'package:flutter_provider_architecture/widgets/display/section_title.dart';
import 'package:flutter_provider_architecture/widgets/selection/switch_tile.dart';
import 'package:provider/provider.dart';

/// Unified Profile & Settings screen.
///
/// Combines user profile info, appearance settings, language preferences,
/// general options, and logout into a single cohesive experience.
class ProfileScreen extends StatelessWidget {
  /// Constructor.
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.background,
      appBar: AppBar(
        title: const Text('Profile'),
      ),
      body: ListView(
        padding: AppSpacing.pagePaddingHV,
        children: [
          // ── User Profile Header ──
          const ProfileHeader(),
          const CustomSizedBox.vSectionGap(),

          // ── Account Section ──
          const SectionTitle(title: 'Account'),
          const CustomSizedBox.vSm(),
          OptionTile(
            icon: Icons.person_outline,
            title: 'Personal Information',
            onTap: () => Navigator.pushNamed(context, Routes.editProfile),
          ),
          OptionTile(
            icon: Icons.security_outlined,
            title: 'Security',
            onTap: () {},
          ),
          const CustomSizedBox.vSectionGap(),

          // ── Appearance Section ──
          const SectionTitle(title: 'Appearance'),
          const CustomSizedBox.vSm(),
          Consumer<ThemeProvider>(
            builder: (context, themeProvider, _) {
              return SwitchTile(
                icon: Icons.dark_mode_outlined,
                label: 'Dark Mode',
                value: themeProvider.isDarkMode,
                onChanged: (_) => themeProvider.toggleTheme(),
              );
            },
          ),
          Consumer<ThemeProvider>(
            builder: (context, themeProvider, _) {
              return SwitchTile(
                icon: Icons.brightness_auto_outlined,
                label: 'System Theme',
                value: themeProvider.isSystemTheme,
                onChanged: (value) {
                  themeProvider.setThemeMode(
                    value ? ThemeMode.system : ThemeMode.light,
                  );
                },
              );
            },
          ),
          const CustomSizedBox.vSectionGap(),

          // ── Language Section ──
          const SectionTitle(title: 'Language'),
          const CustomSizedBox.vSm(),
          Consumer<LanguageProvider>(
            builder: (context, langProvider, _) {
              return OptionTile(
                icon: Icons.language,
                title: 'Language',
                subtitle: langProvider.currentLanguageName,
                onTap: () => _showLanguagePicker(context, langProvider, isDark),
              );
            },
          ),
          const CustomSizedBox.vSectionGap(),

          // ── General Section ──
          const SectionTitle(title: 'General'),
          const CustomSizedBox.vSm(),
          OptionTile(
            icon: Icons.notifications_outlined,
            title: 'Notifications',
            onTap: () {},
          ),
          OptionTile(
            icon: Icons.privacy_tip_outlined,
            title: 'Privacy Policy',
            onTap: () {},
          ),
          OptionTile(
            icon: Icons.description_outlined,
            title: 'Terms of Service',
            onTap: () {},
          ),
          const CustomSizedBox.vSectionGap(),

          // ── About Section ──
          const SectionTitle(title: 'About'),
          const CustomSizedBox.vSm(),
          OptionTile(
            icon: Icons.help_outline,
            title: 'Help & Support',
            onTap: () {},
          ),
          const OptionTile(
            icon: Icons.info_outline,
            title: 'App Version',
            subtitle: '1.0.0 (Build 1)',
          ),
          const CustomSizedBox.vSectionGap(),

          // ── Logout ──
          const LogoutButton(),
          const CustomSizedBox.vXl(),
        ],
      ),
    );
  }

  void _showLanguagePicker(
    BuildContext context,
    LanguageProvider langProvider,
    bool isDark,
  ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.background,
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CustomSizedBox.vMd(),
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.textTertiary,
                  borderRadius: AppRadius.borderRadiusCircular,
                ),
              ),
              const CustomSizedBox.vMd(),
              Text(
                'Select Language',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const CustomSizedBox.vMd(),
              ...AppLanguages.supportedLocales.map((locale) {
                final isSelected = langProvider.currentLocale.languageCode == locale.languageCode;
                final flag = locale.languageCode == 'en' ? '🇺🇸' : '🇮🇳';

                return ListTile(
                  title: Text(AppLanguages.languageNames[locale] ?? 'Unknown'),
                  leading: Text(flag, style: const TextStyle(fontSize: 24)),
                  trailing: isSelected ? const Icon(Icons.check, color: AppColors.primary) : null,
                  onTap: () async {
                    await langProvider.changeLanguage(locale);
                    if (context.mounted) {
                      await context.setLocale(locale);
                      if (context.mounted) {
                        Navigator.pop(context);
                      }
                    }
                  },
                );
              }),
              const CustomSizedBox.vLg(),
            ],
          ),
        );
      },
    );
  }
}
