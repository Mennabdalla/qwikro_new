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
    final s = context.s;
    final palette = AppColors.of(context);
    return FutureBuilder<Order?>(
      future: _f,
      builder: (context, snap) {
        final o = snap.data;
        if (snap.connectionState != ConnectionState.done) {
          return AppPage(title: s.confirmDeliveryTitle, children: shimmerCards(3, height: 100));
        }
        if (o == null) {
          return AppPage(
            title: s.confirmDeliveryTitle,
            children: [Text(s.orderNotFound, style: AppText.bodyOf(context))],
          );
        }
        return AppPage(
          title: s.confirmDeliveryTitle,
          children: [
            Text(s.tr('Check the order, then confirm the delivery.', 'تحقق من الطلب، ثم أكد التسليم.'), style: AppText.captionOf(context).copyWith(fontSize: 12)),
            const SizedBox(height: 12),
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(s.customer, style: AppText.captionOf(context)),
                  const SizedBox(height: 2),
                  Text(o.customer, style: AppText.titleOf(context)),
                  const SizedBox(height: 4),
                  Text('${s.tr('Order', 'طلب')} ${o.id}  •  ${s.orderStatus(o.status)}', style: AppText.captionOf(context)),
                ],
              ),
            ),
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(s.tr('Amounts', 'المبالغ'), style: AppText.titleOf(context)),
                  const SizedBox(height: 6),
                  KeyValue(s.tr('Order value', 'قيمة الطلب'), '${o.value} ${s.egp}'),
                  KeyValue(s.deliveryFee, '${o.fee} ${s.egp}'),
                  Divider(height: 14, color: palette.border),
                  KeyValue(s.tr('Total (COD)', 'الإجمالي (عند التسليم)'), '${o.total} ${s.egp}', bold: true),
                ],
              ),
            ),
            AppCard(
              child: Text(
                s.tr('Confirming updates the order status only. Cash is settled in the ledger.', 'التأكيد يحدّث حالة الطلب فقط. تتم تسوية النقد في السجل.'),
                style: AppText.captionOf(context).copyWith(fontSize: 12),
              ),
            ),
            const SizedBox(height: 4),
            if (!_done)
              AppButton(s.confirmDelivery, onTap: () => _confirm(o))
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
