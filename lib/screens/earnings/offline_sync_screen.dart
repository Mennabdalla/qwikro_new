import 'package:flutter/material.dart';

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

  Widget _line(IconData icon, String text, Color c) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            Icon(icon, size: 14, color: c),
            const SizedBox(width: 8),
            Text(text, style: AppText.caption.copyWith(color: AppColors.textPrimary, fontSize: 12)),
          ],
        ),
      );

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: 'Offline & Sync',
      group: 'Group C • Screen 18',
      children: [
        AppCard(
          child: Row(
            children: [
              const PinDot(size: 9, color: AppColors.primary),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Connection Restored — Online', style: AppText.bodyBold.copyWith(fontSize: 12)),
                  const SizedBox(height: 2),
                  Text('Back online, sync pending', style: AppText.caption),
                ],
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
                child: Text('$_pending Pending Sync', key: ValueKey(_pending), style: AppText.h2.copyWith(fontSize: 18)),
              ),
              const SizedBox(height: 3),
              Text('Changes made offline, waiting to sync', style: AppText.caption),
            ],
          ),
        ),
        Text('Available Offline', style: AppText.bodyBold),
        const SizedBox(height: 4),
        _line(Icons.check_rounded, 'Cached Addresses', AppColors.primary),
        _line(Icons.check_rounded, 'Previously Saved Active Route', AppColors.primary),
        _line(Icons.check_rounded, 'Supported Local Status Updates', AppColors.primary),
        const SizedBox(height: 10),
        Text('Unavailable Offline', style: AppText.bodyBold),
        const SizedBox(height: 4),
        _line(Icons.close_rounded, 'New Route Optimization', AppColors.textSecondary),
        _line(Icons.close_rounded, 'Live GPS Location Sharing', AppColors.textSecondary),
        _line(Icons.close_rounded, 'Safety Checks & Server-Side Alerts', AppColors.textSecondary),
        const SizedBox(height: 14),
        AppButton('Force Sync Now', onTap: () => setState(() => _pending = 0)),
        const SizedBox(height: 10),
        Center(child: Text('Sync uploads your $_pending pending changes.', style: AppText.caption.copyWith(fontSize: 10))),
      ],
    );
  }
}
