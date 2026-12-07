import 'package:flutter/material.dart';

import '../../data/driver_repository.dart';
import '../../l10n/app_strings.dart';
import '../../models/ledger_entry.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/app_page.dart';
import '../../widgets/cards.dart';
import '../../widgets/shimmer_box.dart';

class TransactionDetailsScreen extends StatefulWidget {
  const TransactionDetailsScreen({super.key, required this.id});

  final String id;

  @override
  State<TransactionDetailsScreen> createState() => _TransactionDetailsScreenState();
}

class _TransactionDetailsScreenState extends State<TransactionDetailsScreen> {
  static const _fee = 20;

  late final Future<LedgerEntry?> _f = driverRepo.ledgerEntry('#${widget.id}');

  Color _statusColor(LedgerEntry e, AppPalette palette) => switch (e.status) {
        'Cash With Driver' => AppColors.statusOrange,
        'E-Pay' => palette.primaryAction,
        _ => palette.textSecondary,
      };

  String _note(LedgerEntry e, AppStrings s) => switch (e.status) {
        'Cash With Driver' => s.tr('Cash is with the driver until handover.', 'النقد مع السائق حتى التسليم.'),
        'E-Pay' => s.tr('Paid electronically — nothing to hand over.', 'تم الدفع إلكترونياً — لا يوجد مبلغ للتسليم.'),
        _ => s.tr('Cash has been handed over.', 'تم تسليم النقد.'),
      };

  @override
  Widget build(BuildContext context) {
    final s = context.s;
    final palette = AppColors.of(context);
    return FutureBuilder<LedgerEntry?>(
      future: _f,
      builder: (context, snap) {
        if (snap.connectionState != ConnectionState.done) {
          return AppPage(title: s.transactionDetailsTitle, children: shimmerCards(3, height: 100));
        }
        final e = snap.data;
        if (e == null) {
          return AppPage(
            title: s.transactionDetailsTitle,
            children: [Text(s.transactionNotFound, style: AppText.bodyOf(context))],
          );
        }
        return AppPage(
          title: s.transactionDetailsTitle,
          children: [
            Text(e.id, style: AppText.bodyBold.copyWith(color: AppColors.statusOrange)),
            const SizedBox(height: 10),
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(s.tr('Receipt summary', 'ملخص الإيصال'), style: AppText.titleOf(context)),
                  const SizedBox(height: 8),
                  KeyValue(s.customer, e.customer),
                  KeyValue(s.tr('Order amount', 'قيمة الطلب'), '${e.amount} ${s.egp}'),
                  KeyValue(s.deliveryFee, '$_fee ${s.egp}'),
                  Divider(height: 16, color: palette.border),
                  KeyValue(s.tr('Total', 'الإجمالي'), '${e.amount + _fee} ${s.egp}', bold: true),
                  KeyValue(s.status, s.filterDelivered, valueColor: palette.primaryAction),
                ],
              ),
            ),
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('${s.tr('Payment', 'الدفع')} · ${e.method == 'Cash' ? s.cash : s.tr('E-Pay', 'دفع إلكتروني')}', style: AppText.bodyBoldOf(context)),
                  const SizedBox(height: 4),
                  Text(
                    e.status == 'Cash With Driver'
                        ? s.tr('Cash With Driver', 'نقداً مع السائق')
                        : e.status == 'E-Pay'
                            ? s.tr('E-Pay', 'دفع إلكتروني')
                            : s.tr('Handed Over', 'تم التسليم'),
                    style: AppText.caption.copyWith(color: _statusColor(e, palette), fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 6),
            Center(child: Text(_note(e, s), style: AppText.captionOf(context).copyWith(fontSize: 10))),
          ],
        );
      },
    );
  }
}
