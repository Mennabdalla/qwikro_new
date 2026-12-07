import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../l10n/app_strings.dart';
import '../../state/app_settings.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/app_page.dart';
import '../../widgets/cards.dart';
import '../../widgets/pressable_scale.dart';

class ProfileHeaderCard extends StatelessWidget {
  const ProfileHeaderCard({super.key});

  @override
  Widget build(BuildContext context) {
    final s = context.s;
    final palette = AppColors.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return AppCard(
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: isDark ? AppColors.statusOrange : AppColors.primary,
              shape: BoxShape.circle,
            ),
            child: Text('TH', style: AppText.title.copyWith(color: Colors.white)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Tarek Hassan', style: AppText.h2Of(context)),
                const SizedBox(height: 2),
                Text('tarek.hassan@qwikro.app', style: AppText.captionOf(context)),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(color: palette.mint, borderRadius: BorderRadius.circular(20)),
                  child: Text(
                    s.personalDriver,
                    style: AppText.caption.copyWith(
                      color: isDark ? Colors.white : AppColors.primary,
                      fontWeight: FontWeight.w600,
                      fontSize: 10,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class AccountProfileScreen extends StatelessWidget {
  const AccountProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final s = context.s;
    final settings = AppSettingsScope.of(context);
    final palette = AppColors.of(context);

    return AppPage(
      title: s.profileTitle,
      showBack: false,
      children: [
        const ProfileHeaderCard(),
        AppCard(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(s.languageLabel, style: AppText.captionOf(context)),
              const SizedBox(height: 6),
              Segmented(
                labels: [s.english, s.arabic],
                index: settings.isArabic ? 1 : 0,
                onChanged: (i) => settings.setLocale(Locale(i == 1 ? 'ar' : 'en')),
              ),
              const SizedBox(height: 12),
              Text(s.themeLabel, style: AppText.captionOf(context)),
              const SizedBox(height: 6),
              Segmented(
                labels: [s.lightMode, s.darkMode],
                index: settings.isDark ? 1 : 0,
                onChanged: (i) => settings.setThemeMode(i == 1 ? ThemeMode.dark : ThemeMode.light),
              ),
            ],
          ),
        ),
        MenuRow(icon: Icons.person_outline_rounded, label: s.personalProfile, onTap: () => context.push('/personal-profile')),
        MenuRow(icon: Icons.star_outline_rounded, label: s.subscriptionAndPlan, tint: AppColors.statusOrange, onTap: () => context.push('/subscription')),
        MenuRow(icon: Icons.account_balance_wallet_outlined, label: s.subscriptionWallet, onTap: () => context.push('/wallet')),
        MenuRow(icon: Icons.attach_money_rounded, label: s.collectionsLedger, onTap: () => context.push('/ledger')),
        MenuRow(icon: Icons.bar_chart_rounded, label: s.earningsAndAnalytics, tint: AppColors.statusOrange, onTap: () => context.push('/earnings')),
        MenuRow(icon: Icons.settings_outlined, label: s.settingsAndLanguage, tint: palette.textPrimary, onTap: () => context.push('/settings')),
        MenuRow(icon: Icons.help_outline_rounded, label: s.helpAndSupport, tint: AppColors.statusOrange, onTap: () => context.push('/help')),
        const SizedBox(height: 4),
        PressableScale(
          onTap: () => context.go('/login'),
          child: Container(
            height: 46,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.danger.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.danger.withValues(alpha: 0.5)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.logout_rounded, size: 18, color: AppColors.danger),
                const SizedBox(width: 8),
                Text(s.signOut, style: AppText.bodyBold.copyWith(color: AppColors.danger)),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
