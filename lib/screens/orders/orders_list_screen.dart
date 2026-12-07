import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../data/driver_repository.dart';
import '../../l10n/app_strings.dart';
import '../../models/order.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/app_page.dart';
import '../../widgets/cards.dart';
import '../../widgets/pressable_scale.dart';
import '../../widgets/shimmer_box.dart';
import '../../widgets/success_check.dart';

class OrdersListScreen extends StatefulWidget {
  const OrdersListScreen({super.key});

  @override
  State<OrdersListScreen> createState() => _OrdersListScreenState();
}

class _OrdersListScreenState extends State<OrdersListScreen> {
  static const _map = [null, OrderStatus.assigned, OrderStatus.pickedUp, OrderStatus.outForDelivery];

  late Future<List<Order>> _f = driverRepo.orders();
  int _filter = 0;
  String _query = '';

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

  void _add() => context.push('/orders/new');

  @override
  Widget build(BuildContext context) {
    final s = context.s;
    final palette = AppColors.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final filters = [
      s.filterAll,
      s.filterAssigned,
      s.orderStatus(OrderStatus.pickedUp),
      s.orderStatus(OrderStatus.outForDelivery),
    ];

    return FutureBuilder<List<Order>>(
      future: _f,
      builder: (context, snap) {
        final all = snap.data;
        final shown = all
            ?.where((o) => _map[_filter] == null || o.status == _map[_filter])
            .where((o) => '${o.id} ${o.customer}'.toLowerCase().contains(_query.toLowerCase()))
            .toList();
        return AppPage(
          title: s.ordersTitle,
          showBack: false,
          titleTrailing: PressableScale(
            onTap: _add,
            child: Text('+ ${s.tr('Add', 'إضافة')}', style: AppText.headerSub.copyWith(color: Colors.white, fontWeight: FontWeight.w600)),
          ),
          children: [
            TextField(
              onChanged: (v) => setState(() => _query = v),
              style: AppText.bodyOf(context),
              decoration: InputDecoration(
                hintText: s.tr('Search orders...', 'ابحث في الطلبات...'),
                fillColor: palette.elevatedSurface,
              ),
            ),
            const SizedBox(height: 12),
            FilterChips(labels: filters, index: _filter, onChanged: (i) => setState(() => _filter = i)),
            const SizedBox(height: 14),
            if (shown == null)
              ...shimmerCards(3)
            else if (shown.isEmpty)
              EmptyState(s.noOrdersFound)
            else
              for (final o in shown)
                AppCard(
                  onTap: () => context.push('/orders/${o.id}'),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Hero(
                              tag: 'order-${o.id}',
                              child: Material(color: Colors.transparent, child: Text(o.id, style: AppText.titleOf(context))),
                            ),
                            const SizedBox(height: 3),
                            Text(o.customer, style: AppText.labelOf(context)),
                            const SizedBox(height: 6),
                            Text(
                              s.orderStatus(o.status),
                              style: AppText.caption.copyWith(
                                color: o.status == OrderStatus.outForDelivery ? AppColors.statusOrange : palette.textSecondary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        isRtl ? Icons.chevron_left_rounded : Icons.chevron_right_rounded,
                        color: palette.textSecondary,
                      ),
                    ],
                  ),
                ),
            if (shown != null)
              Center(
                child: Text(
                  s.tr('${shown.length} order${shown.length == 1 ? '' : 's'} today', '${shown.length} طلبات اليوم'),
                  style: AppText.captionOf(context),
                ),
              ),
          ],
        );
      },
    );
  }
}
