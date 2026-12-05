import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_page.dart';
import '../../widgets/cards.dart';
import '../../widgets/pressable_scale.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  int _lang = 0;
  int _theme = 0;

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: 'Settings',
      group: 'Group F • Screen 30',
      children: [
        Text('Language', style: AppText.bodyBold),
        const SizedBox(height: 8),
        Segmented(labels: const ['English', 'العربية'], index: _lang, onChanged: (i) => setState(() => _lang = i)),
        const SizedBox(height: 16),
        Text('Theme', style: AppText.bodyBold),
        const SizedBox(height: 8),
        Segmented(labels: const ['Light', 'Dark'], index: _theme, onChanged: (i) => setState(() => _theme = i)),
        const SizedBox(height: 16),
        MenuRow(icon: Icons.notifications_none_rounded, label: 'Notification Preferences', tint: AppColors.accent, onTap: () => showNotificationPrefs(context)),
        MenuRow(icon: Icons.shield_outlined, label: 'Privacy & GPS', onTap: () {}),
        MenuRow(icon: Icons.lock_outline_rounded, label: 'Security', tint: AppColors.statusOrange, onTap: () {}),
        const SizedBox(height: 6),
        Center(child: Text('Language and theme apply immediately.', style: AppText.caption.copyWith(fontSize: 10))),
      ],
    );
  }
}

Future<void> showNotificationPrefs(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    backgroundColor: Colors.white,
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

  Widget _row(String label, bool v, ValueChanged<bool> on) => PressableScale(
        onTap: () => on(!v),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: AppText.body),
              AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeOutBack,
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  color: v ? AppColors.primary : Colors.white,
                  borderRadius: BorderRadius.circular(5),
                  border: Border.all(color: v ? AppColors.primary : AppColors.border, width: 1.5),
                ),
                child: v ? const Icon(Icons.check_rounded, size: 16, color: Colors.white) : null,
              ),
            ],
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 0, 20, 20 + MediaQuery.of(context).padding.bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Notification Preferences', style: AppText.h2),
              PressableScale(onTap: () => Navigator.of(context).pop(), child: const Icon(Icons.close_rounded, color: AppColors.textPrimary)),
            ],
          ),
          const SizedBox(height: 10),
          _row('Order Assignment & Status Alerts', _orders, (v) => setState(() => _orders = v)),
          _row('Route & Trip Stop Reminders', _route, (v) => setState(() => _route = v)),
          const SizedBox(height: 14),
          AppButton('Save Preferences', style: AppButtonStyle.accent, onTap: () => Navigator.of(context).pop()),
        ],
      ),
    );
  }
}
