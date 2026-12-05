import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../data/driver_repository.dart';
import '../../models/order.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_page.dart';
import '../../widgets/cards.dart';
import '../../widgets/shimmer_box.dart';
import '../../widgets/success_check.dart';

class ConfirmDeliveryScreen extends StatefulWidget {
  const ConfirmDeliveryScreen({super.key, this.orderId});

  final String? orderId;

  @override
  State<ConfirmDeliveryScreen> createState() => _ConfirmDeliveryScreenState();
}

class _ConfirmDeliveryScreenState extends State<ConfirmDeliveryScreen> {
  late final Future<Order?> _f = driverRepo.order(widget.orderId ?? 'P-2011');
  bool _done = false;

  Future<void> _confirm(Order o) async {
    await driverRepo.markDelivered(o.id);
    if (!mounted) return;
    setState(() => _done = true);
    await Future<void>.delayed(const Duration(milliseconds: 1800));
    if (mounted) context.go('/home');
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Order?>(
      future: _f,
      builder: (context, snap) {
        final o = snap.data;
        if (snap.connectionState != ConnectionState.done) {
          return AppPage(title: 'Confirm Delivery', group: 'Group C • Screen 16', children: shimmerCards(3, height: 100));
        }
        if (o == null) {
          return AppPage(
            title: 'Confirm Delivery',
            group: 'Group C • Screen 16',
            children: [Text('Order not found', style: AppText.body)],
          );
        }
        return AppPage(
          title: 'Confirm Delivery',
          group: 'Group C • Screen 16',
          children: [
            Text('Check the order, then confirm the delivery.', style: AppText.caption.copyWith(fontSize: 12)),
            const SizedBox(height: 12),
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Customer', style: AppText.caption),
                  const SizedBox(height: 2),
                  Text(o.customer, style: AppText.title),
                  const SizedBox(height: 4),
                  Text('Order ${o.id}  •  ${o.status.label}', style: AppText.caption),
                ],
              ),
            ),
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Amounts', style: AppText.title),
                  const SizedBox(height: 6),
                  KeyValue('Order value', '${o.value} EGP'),
                  KeyValue('Delivery fee', '${o.fee} EGP'),
                  const Divider(height: 14, color: AppColors.border),
                  KeyValue('Total (COD)', '${o.total} EGP', bold: true),
                ],
              ),
            ),
            AppCard(
              child: Text(
                'Confirming updates the order status only. Cash is settled in the ledger.',
                style: AppText.caption.copyWith(fontSize: 12),
              ),
            ),
            const SizedBox(height: 4),
            if (!_done)
              AppButton('Confirm Delivery', onTap: () => _confirm(o))
            else
              const Padding(
                padding: EdgeInsets.only(top: 24),
                child: Center(child: SuccessCheck(size: 84)),
              ),
          ],
        );
      },
    );
  }
}
