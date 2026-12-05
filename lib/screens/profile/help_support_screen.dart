import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_page.dart';
import '../../widgets/cards.dart';

class HelpSupportScreen extends StatefulWidget {
  const HelpSupportScreen({super.key});

  @override
  State<HelpSupportScreen> createState() => _HelpSupportScreenState();
}

class _HelpSupportScreenState extends State<HelpSupportScreen> {
  static const _guides = [
    'How Route Ordering Works',
    'Collections vs. Driver Earnings',
    'Personal vs Business Rules',
    'How to Use Offline Mode',
    'Live Tracking and GPS',
    'Order Status Updates',
  ];
  String _q = '';

  @override
  Widget build(BuildContext context) {
    final guides = _guides.where((g) => g.toLowerCase().contains(_q.toLowerCase())).toList();
    return AppPage(
      title: 'Help & Support',
      group: 'Group F • Screen 31',
      children: [
        TextField(
          onChanged: (v) => setState(() => _q = v),
          style: AppText.body,
          decoration: const InputDecoration(
            hintText: 'Search guides...',
            fillColor: AppColors.surface,
            prefixIcon: Icon(Icons.search_rounded, size: 18),
          ),
        ),
        const SizedBox(height: 12),
        AppCard(
          color: AppColors.primary,
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Quick Driver Walkthrough', style: AppText.title.copyWith(color: Colors.white)),
              const SizedBox(height: 4),
              Text('A 2-minute tour of the driver app', style: AppText.caption.copyWith(color: Colors.white70, fontSize: 12)),
            ],
          ),
        ),
        Text('Guides', style: AppText.bodyBold),
        const SizedBox(height: 8),
        for (final g in guides)
          AppCard(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
            onTap: () {},
            child: Row(
              children: [
                const Icon(Icons.play_arrow_rounded, size: 16, color: AppColors.textPrimary),
                const SizedBox(width: 10),
                Expanded(child: Text(g, style: AppText.body)),
                const Icon(Icons.chevron_right_rounded, size: 18, color: AppColors.textSecondary),
              ],
            ),
          ),
        const SizedBox(height: 6),
        AppButton('Submit a Problem Ticket', onTap: () => context.push('/tickets')),
      ],
    );
  }
}
