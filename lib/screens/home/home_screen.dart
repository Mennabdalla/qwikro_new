import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../data/driver_repository.dart';
import '../../l10n/app_strings.dart';
import '../../models/order.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_page.dart';
import '../../widgets/cards.dart';
import '../../widgets/pressable_scale.dart';
import '../../widgets/shimmer_box.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<List<Order>> _f = driverRepo.orders();

  void _reload() {
    if (mounted) setState(() => _f = driverRepo.orders());
  }

  @override
  void initState() {
    super.initState();
    driverRepo.changes.addListener(_reload);
  }

  @override
  void dispose() {
    driverRepo.changes.removeListener(_reload);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = context.s;
    return FutureBuilder<List<Order>>(
      future: _f,
      builder: (context, snap) {
        final orders = snap.data;
        return AppPage(
          title: s.homeDashboard,
          showBack: false,
          children: orders == null ? shimmerCards(4, height: 90) : _content(context, orders),
        );
      },
    );
  }

  List<Widget> _content(BuildContext context, List<Order> orders) {
    final s = context.s;
    final palette = AppColors.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final delivered = orders.where((o) => o.status == OrderStatus.delivered).length;
    final inProgress = orders.length - delivered;

    return [
      AppCard(
        padding: const EdgeInsets.all(14),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(s.tr('Welcome back,', 'مرحباً بعودتك،'), style: AppText.captionOf(context)),
                  const SizedBox(height: 2),
                  Text('Tarek Hassan', style: AppText.titleOf(context)),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(color: palette.mint, borderRadius: BorderRadius.circular(20)),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 7,
                    height: 7,
                    decoration: BoxDecoration(
                      color: isDark ? Colors.white : AppColors.primary,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    s.tr('Available', 'متاح'),
                    style: AppText.caption.copyWith(
                      color: isDark ? Colors.white : AppColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
          childAspectRatio: 1.75,
          children: [
            StatTile(s.todayOrders, '${orders.length}'),
            StatTile(s.completed, '$delivered'),
            StatTile(s.filterInProgress, '$inProgress', valueColor: AppColors.statusOrange),
            StatTile(s.tr('Est. travel time', 'الوقت المتوقع'), '38${s.tr('m', ' د')}'),
          ],
        ),
      ),
      AppCard(
        color: AppColors.primary,
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(s.tr('SAVED ACTIVE ROUTE', 'المسار النشط المحفوظ'), style: AppText.overline.copyWith(color: Colors.white70)),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(color: AppColors.statusOrange, borderRadius: BorderRadius.circular(20)),
                  child: Text(s.routePlan, style: AppText.caption.copyWith(color: Colors.white, fontWeight: FontWeight.w600)),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              '${orders.length} ${s.tr('Stops', 'محطات')} • 18.4 ${s.km} • 38 ${s.min}',
              style: AppText.bodyBold.copyWith(color: Colors.white),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(child: AppButton(s.viewAll, style: AppButtonStyle.glass, height: 38, onTap: () => context.go('/orders'))),
                const SizedBox(width: 8),
                Expanded(child: AppButton(s.startNavigation, style: AppButtonStyle.light, height: 38, onTap: () => context.push('/route-plan'))),
              ],
            ),
          ],
        ),
      ),
      SectionLabel(
        s.tr('UPCOMING STOPS', 'المحطات القادمة'),
        trailing: PressableScale(
          onTap: () => context.push('/orders/new'),
          child: Text('+ ${s.newOrder}', style: AppText.caption.copyWith(color: AppColors.statusOrange, fontWeight: FontWeight.w600)),
        ),
      ),
      for (final o in orders)
        AppCard(
          color: palette.elevatedSurface,
          borderColor: palette.border,
          margin: const EdgeInsets.only(bottom: 8),
          onTap: () => context.push('/orders/${o.id}'),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${o.id} • ${o.customer}', style: AppText.bodyBoldOf(context)),
                    const SizedBox(height: 3),
                    Text(o.address, style: AppText.captionOf(context), overflow: TextOverflow.ellipsis),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              StatusChip.order(o.status, context: context),
            ],
          ),
        ),
    ];
  }
}
