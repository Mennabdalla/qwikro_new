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
import '../../widgets/map_widgets.dart';
import '../../widgets/shimmer_box.dart';

class OrderDetailsScreen extends StatefulWidget {
  const OrderDetailsScreen({super.key, required this.id});

  final String id;

  @override
  State<OrderDetailsScreen> createState() => _OrderDetailsScreenState();
}

class _OrderDetailsScreenState extends State<OrderDetailsScreen> {
  late final Future<Order?> _f = driverRepo.order(widget.id);

  static const _history = [
    OrderStatus.created,
    OrderStatus.assigned,
    OrderStatus.pickedUp,
    OrderStatus.outForDelivery,
    OrderStatus.delivered,
  ];

  @override
  Widget build(BuildContext context) {
    final s = context.s;
    final palette = AppColors.of(context);
    return FutureBuilder<Order?>(
      future: _f,
      builder: (context, snap) {
        final o = snap.data;
        if (snap.connectionState != ConnectionState.done) {
          return AppPage(title: s.orderDetailsTitle, children: shimmerCards(3, height: 100));
        }
        if (o == null) {
          return AppPage(title: s.orderDetailsTitle, children: [Text(s.orderNotFound, style: AppText.bodyOf(context))]);
        }
        final reached = _history.indexOf(o.status);
        return AppPage(
          title: s.orderDetailsTitle,
          children: [
            Row(
              children: [
                Hero(tag: 'order-${o.id}', child: Material(color: Colors.transparent, child: Text(o.id, style: AppText.h2Of(context)))),
                const SizedBox(width: 10),
                StatusChip.order(o.status, context: context),
              ],
            ),
            const SizedBox(height: 14),
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(s.customer, style: AppText.captionOf(context)),
                  const SizedBox(height: 2),
                  Text(o.customer, style: AppText.titleOf(context)),
                  const SizedBox(height: 4),
                  Text(s.tr('Tap to call', 'اضغط للاتصال'), style: AppText.caption.copyWith(color: AppColors.statusOrange, fontWeight: FontWeight.w600)),
                ],
              ),
            ),
            AppCard(
              child: SizedBox(
                height: 96,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(s.tr('Map preview', 'معاينة الخريطة'), style: AppText.captionOf(context)),
                    const Spacer(),
                    const Center(child: PinDot()),
                    const Spacer(),
                    Center(child: Text(o.address, style: AppText.captionOf(context), overflow: TextOverflow.ellipsis)),
                  ],
                ),
              ),
            ),
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(s.tr('Amount breakdown', 'تفاصيل المبلغ'), style: AppText.titleOf(context)),
                  const SizedBox(height: 6),
                  KeyValue(s.tr('Order value', 'قيمة الطلب'), '${o.value} ${s.egp}'),
                  KeyValue(s.deliveryFee, '${o.fee} ${s.egp}'),
                  Divider(height: 14, color: palette.border),
                  KeyValue(
                    '${s.tr('Total', 'الإجمالي')} (${o.payment == 'Cash' ? s.cash : s.card})',
                    '${o.total} ${s.egp}',
                    bold: true,
                  ),
                ],
              ),
            ),
            Text(s.tr('Status history', 'سجل الحالة'), style: AppText.titleOf(context)),
            const SizedBox(height: 8),
            for (var i = 0; i < _history.length; i++)
              if (i <= reached)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: [
                      PinDot(
                        size: 8,
                        color: i == reached && o.status != OrderStatus.delivered
                            ? AppColors.statusOrange
                            : palette.primaryAction,
                      ),
                      const SizedBox(width: 10),
                      Text(s.orderStatus(_history[i]), style: AppText.bodyOf(context)),
                    ],
                  ),
                ),
            const SizedBox(height: 16),
            if (o.status != OrderStatus.delivered)
              AppButton(s.confirmDelivery, onTap: () => context.push('/confirm-delivery', extra: o.id)),
          ],
        );
      },
    );
  }
}
