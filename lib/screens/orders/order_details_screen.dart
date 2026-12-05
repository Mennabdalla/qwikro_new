import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../data/driver_repository.dart';
import '../../models/order.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_page.dart';
import '../../widgets/cards.dart';
import '../../widgets/map_widgets.dart';
import '../../widgets/shimmer_box.dart';

class OrderDetailsScreen extends StatefulWidget {
  const OrderDetailsScreen({super.key, required this.id});

  final String id;

  @override
  State<OrderDetailsScreen> createState() => _OrderDetailsScreenState();
}

class _OrderDetailsScreenState extends State<OrderDetailsScreen> {
  late Future<Order?> _f = driverRepo.order(widget.id);

  static const _history = [
    OrderStatus.created,
    OrderStatus.assigned,
    OrderStatus.pickedUp,
    OrderStatus.outForDelivery,
    OrderStatus.delivered,
  ];

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Order?>(
      future: _f,
      builder: (context, snap) {
        final o = snap.data;
        if (snap.connectionState != ConnectionState.done) {
          return AppPage(title: 'Order Details', group: 'Group B • Screen 11', children: shimmerCards(3, height: 100));
        }
        if (o == null) {
          return AppPage(title: 'Order Details', group: 'Group B • Screen 11', children: [Text('Order not found', style: AppText.body)]);
        }
        final reached = _history.indexOf(o.status);
        return AppPage(
          title: 'Order Details',
          group: 'Group B • Screen 11',
          children: [
            Row(
              children: [
                Hero(tag: 'order-${o.id}', child: Material(color: Colors.transparent, child: Text(o.id, style: AppText.h2))),
                const SizedBox(width: 10),
                StatusChip.order(o.status),
              ],
            ),
            const SizedBox(height: 14),
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Customer', style: AppText.caption),
                  const SizedBox(height: 2),
                  Text(o.customer, style: AppText.title),
                  const SizedBox(height: 4),
                  Text('Tap to call', style: AppText.caption.copyWith(color: AppColors.accent, fontWeight: FontWeight.w600)),
                ],
              ),
            ),
            AppCard(
              child: SizedBox(
                height: 96,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Map preview', style: AppText.caption),
                    const Spacer(),
                    const Center(child: PinDot()),
                    const Spacer(),
                    Center(child: Text(o.address, style: AppText.caption)),
                  ],
                ),
              ),
            ),
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Amount breakdown', style: AppText.title),
                  const SizedBox(height: 6),
                  KeyValue('Order value', '${o.value} EGP'),
                  KeyValue('Delivery fee', '${o.fee} EGP'),
                  const Divider(height: 14, color: AppColors.border),
                  KeyValue('Total (${o.payment == 'Cash' ? 'COD' : o.payment})', '${o.total} EGP', bold: true),
                ],
              ),
            ),
            Text('Status history', style: AppText.title),
            const SizedBox(height: 8),
            for (var i = 0; i < _history.length; i++)
              if (i <= reached)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: [
                      PinDot(size: 8, color: i == reached && o.status != OrderStatus.delivered ? AppColors.statusOrange : AppColors.primary),
                      const SizedBox(width: 10),
                      Text(_history[i].label, style: AppText.body),
                    ],
                  ),
                ),
            const SizedBox(height: 16),
            if (o.status != OrderStatus.delivered)
              AppButton('Update to Delivered', onTap: () => context.push('/confirm-delivery', extra: o.id)),
          ],
        );
      },
    );
  }
}
