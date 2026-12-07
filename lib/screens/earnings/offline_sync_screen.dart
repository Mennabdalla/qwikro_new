import 'package:flutter/material.dart';

import '../../l10n/app_strings.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_page.dart';
import '../../widgets/cards.dart';
import '../../widgets/map_widgets.dart';

class OfflineSyncScreen extends StatefulWidget {
  const OfflineSyncScreen({super.key});

  @override
  State<OfflineSyncScreen> createState() => _OfflineSyncScreenState();
}

class _OfflineSyncScreenState extends State<OfflineSyncScreen> {
  int _pending = 2;

  Widget _line(BuildContext context, IconData icon, String text, Color c) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            Icon(icon, size: 14, color: c),
            const SizedBox(width: 8),
            Flexible(child: Text(text, style: AppText.captionOf(context).copyWith(color: AppColors.of(context).textPrimary, fontSize: 12))),
          ],
        ),
      );

  @override
  Widget build(BuildContext context) {
    final s = context.s;
    final palette = AppColors.of(context);
    return AppPage(
      title: s.offlineSyncTitle,
      children: [
        AppCard(
          child: Row(
            children: [
              PinDot(size: 9, color: palette.primaryAction),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(s.tr('Connection Restored — Online', 'تمت استعادة الاتصال — متصل'), style: AppText.bodyBoldOf(context).copyWith(fontSize: 12)),
                    const SizedBox(height: 2),
                    Text(s.tr('Back online, sync pending', 'عاد الاتصال، المزامنة معلقة'), style: AppText.captionOf(context)),
                  ],
                ),
              ),
            ],
          ),
        ),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 350),
                transitionBuilder: (c, a) => ScaleTransition(scale: a, child: c),
                child: Text(s.tr('$_pending Pending Sync', '$_pending بانتظار المزامنة'), key: ValueKey(_pending), style: AppText.h2Of(context).copyWith(fontSize: 18)),
              ),
              const SizedBox(height: 3),
              Text(s.tr('Changes made offline, waiting to sync', 'تغييرات تمت دون اتصال وتنتظر المزامنة'), style: AppText.captionOf(context)),
            ],
          ),
        ),
        Text(s.tr('Available Offline', 'متاح دون اتصال'), style: AppText.bodyBoldOf(context)),
        const SizedBox(height: 4),
        _line(context, Icons.check_rounded, s.tr('Cached Addresses', 'العناوين المحفوظة'), palette.primaryAction),
        _line(context, Icons.check_rounded, s.tr('Previously Saved Active Route', 'المسار النشط المحفوظ مسبقاً'), palette.primaryAction),
        _line(context, Icons.check_rounded, s.tr('Supported Local Status Updates', 'تحديثات الحالة المحلية'), palette.primaryAction),
        const SizedBox(height: 10),
        Text(s.tr('Unavailable Offline', 'غير متاح دون اتصال'), style: AppText.bodyBoldOf(context)),
        const SizedBox(height: 4),
        _line(context, Icons.close_rounded, s.tr('New Route Optimization', 'تحسين مسار جديد'), palette.textSecondary),
        _line(context, Icons.close_rounded, s.tr('Live GPS Location Sharing', 'مشاركة الموقع المباشر'), palette.textSecondary),
        _line(context, Icons.close_rounded, s.tr('Safety Checks & Server-Side Alerts', 'فحوصات السلامة وتنبيهات الخادم'), palette.textSecondary),
        const SizedBox(height: 14),
        AppButton(s.syncNow, onTap: () => setState(() => _pending = 0)),
        const SizedBox(height: 10),
        Center(child: Text(s.tr('Sync uploads your $_pending pending changes.', 'المزامنة ترفع $_pending تغييرات معلقة.'), style: AppText.captionOf(context).copyWith(fontSize: 10))),
      ],
    );
  }
}
