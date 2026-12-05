import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/app_page.dart';
import '../../widgets/cards.dart';
import '../../widgets/pressable_scale.dart';

class ProfileHeaderCard extends StatelessWidget {
  const ProfileHeaderCard({super.key});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            alignment: Alignment.center,
            decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
            child: Text('TH', style: AppText.title.copyWith(color: Colors.white)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Tarek Hassan', style: AppText.h2),
                const SizedBox(height: 2),
                Text('tarek.hassan@qwikro.app', style: AppText.caption),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(color: AppColors.mint, borderRadius: BorderRadius.circular(20)),
                  child: Text('Personal Driver', style: AppText.caption.copyWith(color: AppColors.primary, fontWeight: FontWeight.w600, fontSize: 10)),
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
    return AppPage(
      title: 'Account & Profile',
      group: 'Group F • Screen 29',
      children: [
        const ProfileHeaderCard(),
        MenuRow(icon: Icons.person_outline_rounded, label: 'Personal Profile', onTap: () => context.push('/personal-profile')),
        MenuRow(icon: Icons.star_outline_rounded, label: 'Subscription & Plan', tint: AppColors.accent, onTap: () => context.push('/subscription')),
        MenuRow(icon: Icons.account_balance_wallet_outlined, label: 'Subscription Wallet', onTap: () => context.push('/wallet')),
        MenuRow(icon: Icons.attach_money_rounded, label: 'Collections Ledger', onTap: () => context.push('/ledger')),
        MenuRow(icon: Icons.bar_chart_rounded, label: 'Earnings & Analytics', tint: AppColors.accent, onTap: () => context.push('/earnings')),
        MenuRow(icon: Icons.settings_outlined, label: 'Settings & Language', tint: AppColors.textPrimary, onTap: () => context.push('/settings')),
        MenuRow(icon: Icons.help_outline_rounded, label: 'Help & Support', tint: AppColors.statusOrange, onTap: () => context.push('/help')),
        const SizedBox(height: 4),
        PressableScale(
          onTap: () => context.go('/login'),
          child: Container(
            height: 46,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.danger.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.danger.withValues(alpha: 0.5)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.logout_rounded, size: 18, color: AppColors.danger),
                const SizedBox(width: 8),
                Text('Sign Out', style: AppText.bodyBold.copyWith(color: AppColors.danger)),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
