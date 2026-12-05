import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../data/driver_repository.dart';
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
    return FutureBuilder<List<Order>>(
      future: _f,
      builder: (context, snap) {
        final orders = snap.data;
        return AppPage(
          title: 'Home Dashboard',
          group: 'Group B • Screen 8',
          children: orders == null ? shimmerCards(4, height: 90) : _content(context, orders),
        );
      },
    );
  }

  List<Widget> _content(BuildContext context, List<Order> orders) {
    final delivered = orders.where((o) => o.status == OrderStatus.delivered).length;
    final inProgress = orders.length - delivered;
    return [
      AppCard(
        padding: const EdgeInsets.all(14),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Welcome back,', style: AppText.caption),
                const SizedBox(height: 2),
                Text('Tarek Hassan', style: AppText.title),
              ],
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(color: AppColors.mint, borderRadius: BorderRadius.circular(20)),
              child: Row(
                children: [
                  Container(width: 7, height: 7, decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle)),
                  const SizedBox(width: 6),
                  Text('Available', style: AppText.caption.copyWith(color: AppColors.primary, fontWeight: FontWeight.w600)),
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
          childAspectRatio: 2.1,
          children: [
            StatTile('Total orders today', '${orders.length}'),
            StatTile('Delivered', '$delivered'),
            StatTile('In progress', '$inProgress', valueColor: AppColors.statusOrange),
            const StatTile('Est. travel time', '38m'),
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
                Text('SAVED ACTIVE ROUTE', style: AppText.overline.copyWith(color: Colors.white70)),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(color: AppColors.accent, borderRadius: BorderRadius.circular(20)),
                  child: Text('Route Plan', style: AppText.caption.copyWith(color: Colors.white, fontWeight: FontWeight.w600)),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text('${orders.length} Stops • 18.4 km • 38 min', style: AppText.bodyBold.copyWith(color: Colors.white)),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(child: AppButton('View All Orders', style: AppButtonStyle.glass, height: 38, onTap: () => context.go('/orders'))),
                const SizedBox(width: 8),
                Expanded(child: AppButton('Active Navigation', style: AppButtonStyle.light, height: 38, onTap: () => context.push('/route-plan'))),
              ],
            ),
          ],
        ),
      ),
      SectionLabel(
        'UPCOMING STOPS',
        trailing: PressableScale(
          onTap: () => context.push('/orders/new'),
          child: Text('+ New Order', style: AppText.caption.copyWith(color: AppColors.accent, fontWeight: FontWeight.w600)),
        ),
      ),
      for (final o in orders)
        AppCard(
          color: Colors.white,
          borderColor: AppColors.border,
          margin: const EdgeInsets.only(bottom: 8),
          onTap: () => context.push('/orders/${o.id}'),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${o.id} • ${o.customer}', style: AppText.bodyBold),
                    const SizedBox(height: 3),
                    Text(o.address, style: AppText.caption, overflow: TextOverflow.ellipsis),
                  ],
                ),
              ),
              StatusChip.order(o.status),
            ],
          ),
        ),
    ];
  }
}
