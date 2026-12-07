import 'package:flutter/material.dart';

import '../../l10n/app_strings.dart';
import '../../state/app_settings.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_page.dart';
import '../../widgets/cards.dart';
import '../../widgets/pressable_scale.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final s = context.s;
    final settings = AppSettingsScope.of(context);

    return AppPage(
      title: s.settingsTitle,
      children: [
        Text(s.languageLabel, style: AppText.bodyBoldOf(context)),
        const SizedBox(height: 8),
        Segmented(
          labels: [s.english, s.arabic],
          index: settings.isArabic ? 1 : 0,
          onChanged: (i) => settings.setLocale(Locale(i == 1 ? 'ar' : 'en')),
        ),
        const SizedBox(height: 16),
        Text(s.themeLabel, style: AppText.bodyBoldOf(context)),
        const SizedBox(height: 8),
        Segmented(
          labels: [s.lightMode, s.darkMode],
          index: settings.isDark ? 1 : 0,
          onChanged: (i) => settings.setThemeMode(i == 1 ? ThemeMode.dark : ThemeMode.light),
        ),
        const SizedBox(height: 16),
        MenuRow(
          icon: Icons.notifications_none_rounded,
          label: s.notificationPrefs,
          tint: AppColors.statusOrange,
          onTap: () => showNotificationPrefs(context),
        ),
        MenuRow(icon: Icons.shield_outlined, label: s.privacyGps, onTap: () {}),
        MenuRow(icon: Icons.lock_outline_rounded, label: s.security, tint: AppColors.statusOrange, onTap: () {}),
        const SizedBox(height: 6),
        Center(child: Text(s.settingsApplyImmediately, style: AppText.captionOf(context).copyWith(fontSize: 10))),
      ],
    );
  }
}

Future<void> showNotificationPrefs(BuildContext context) {
  final palette = AppColors.of(context);
  return showModalBottomSheet<void>(
    context: context,
    backgroundColor: palette.elevatedSurface,
    showDragHandle: true,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
    builder: (_) => const _NotificationPrefsSheet(),
  );
}

class _NotificationPrefsSheet extends StatefulWidget {
  const _NotificationPrefsSheet();

  @override
  State<_NotificationPrefsSheet> createState() => _NotificationPrefsSheetState();
}

class _NotificationPrefsSheetState extends State<_NotificationPrefsSheet> {
  bool _orders = true;
  bool _route = true;

  Widget _row(String label, bool v, ValueChanged<bool> on) {
    final palette = AppColors.of(context);
    return PressableScale(
      onTap: () => on(!v),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(child: Text(label, style: AppText.bodyOf(context))),
            const SizedBox(width: 8),
            AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeInOut,
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                color: v ? palette.primaryAction : palette.elevatedSurface,
                borderRadius: BorderRadius.circular(5),
                border: Border.all(color: v ? palette.primaryAction : palette.border, width: 1.5),
              ),
              child: v ? const Icon(Icons.check_rounded, size: 16, color: Colors.white) : null,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = context.s;
    final palette = AppColors.of(context);
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 0, 20, 20 + MediaQuery.of(context).padding.bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(s.notificationPrefs, style: AppText.h2Of(context)),
              PressableScale(
                onTap: () => Navigator.of(context).pop(),
                child: Icon(Icons.close_rounded, color: palette.textPrimary),
              ),
            ],
          ),
          const SizedBox(height: 10),
          _row(s.orderAssignmentAlerts, _orders, (v) => setState(() => _orders = v)),
          _row(s.routeTripReminders, _route, (v) => setState(() => _route = v)),
          const SizedBox(height: 14),
          AppButton(s.savePreferences, style: AppButtonStyle.accent, onTap: () => Navigator.of(context).pop()),
        ],
      ),
    );
  }
}
