import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../l10n/app_strings.dart';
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
  String _q = '';

  @override
  Widget build(BuildContext context) {
    final s = context.s;
    final palette = AppColors.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    final allGuides = [
      s.tr('How Route Ordering Works', 'كيف يعمل ترتيب المسار'),
      s.tr('Collections vs. Driver Earnings', 'التحصيلات مقابل أرباح السائق'),
      s.tr('Personal vs Business Rules', 'قواعد الحساب الشخصي مقابل الشركات'),
      s.tr('How to Use Offline Mode', 'كيفية استخدام الوضع دون اتصال'),
      s.tr('Live Tracking and GPS', 'التتبع المباشر والموقع'),
      s.tr('Order Status Updates', 'تحديثات حالة الطلب'),
    ];
    final guides = allGuides.where((g) => g.toLowerCase().contains(_q.toLowerCase())).toList();

    return AppPage(
      title: s.helpSupportTitle,
      children: [
        TextField(
          onChanged: (v) => setState(() => _q = v),
          style: AppText.bodyOf(context),
          decoration: InputDecoration(
            hintText: s.tr('Search guides...', 'ابحث في الأدلة...'),
            fillColor: palette.elevatedSurface,
            prefixIcon: const Icon(Icons.search_rounded, size: 18),
          ),
        ),
        const SizedBox(height: 12),
        AppCard(
          color: AppColors.primary,
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(s.tr('Quick Driver Walkthrough', 'جولة سريعة للسائق'), style: AppText.title.copyWith(color: Colors.white)),
              const SizedBox(height: 4),
              Text(s.tr('A 2-minute tour of the driver app', 'جولة مدتها دقيقتان في تطبيق السائق'), style: AppText.caption.copyWith(color: Colors.white70, fontSize: 12)),
            ],
          ),
        ),
        Text(s.tr('Guides', 'الأدلة الإرشادية'), style: AppText.bodyBoldOf(context)),
        const SizedBox(height: 8),
        for (final g in guides)
          AppCard(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
            onTap: () {},
            child: Row(
              children: [
                Icon(Icons.play_arrow_rounded, size: 16, color: palette.textPrimary),
                const SizedBox(width: 10),
                Expanded(child: Text(g, style: AppText.bodyOf(context))),
                Icon(
                  isRtl ? Icons.chevron_left_rounded : Icons.chevron_right_rounded,
                  size: 18,
                  color: palette.textSecondary,
                ),
              ],
            ),
          ),
        const SizedBox(height: 6),
        AppButton(s.tr('Submit a Problem Ticket', 'إرسال تذكرة مشكلة'), onTap: () => context.push('/tickets')),
      ],
    );
  }
}
