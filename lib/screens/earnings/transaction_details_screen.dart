import 'package:flutter/material.dart';

import '../../data/driver_repository.dart';
import '../../models/ledger_entry.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/app_page.dart';
import '../../widgets/cards.dart';
import '../../widgets/shimmer_box.dart';

class TransactionDetailsScreen extends StatefulWidget {
  const TransactionDetailsScreen({super.key, required this.id});

  /// Ledger id without the leading '#', e.g. "1042".
  final String id;

  @override
  State<TransactionDetailsScreen> createState() => _TransactionDetailsScreenState();
}

class _TransactionDetailsScreenState extends State<TransactionDetailsScreen> {
  static const _title = 'Transaction Details';
  static const _group = 'Group D • Screen 24';
  static const _fee = 20;

  late final Future<LedgerEntry?> _f = driverRepo.ledgerEntry('#${widget.id}');

  Color _statusColor(LedgerEntry e) => switch (e.status) {
        'Cash With Driver' => AppColors.statusOrange,
        'E-Pay' => AppColors.primary,
        _ => AppColors.textSecondary,
      };

  String _note(LedgerEntry e) => switch (e.status) {
        'Cash With Driver' => 'Cash is with the driver until handover.',
        'E-Pay' => 'Paid electronically — nothing to hand over.',
        _ => 'Cash has been handed over.',
      };

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<LedgerEntry?>(
      future: _f,
      builder: (context, snap) {
        if (snap.connectionState != ConnectionState.done) {
          return AppPage(title: _title, group: _group, children: shimmerCards(3, height: 100));
        }
        final e = snap.data;
        if (e == null) {
          return AppPage(
            title: _title,
            group: _group,
            children: [Text('Transaction not found', style: AppText.body)],
          );
        }
        return AppPage(
          title: _title,
          group: _group,
          children: [
            Text(e.id, style: AppText.bodyBold.copyWith(color: AppColors.accent)),
            const SizedBox(height: 10),
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Receipt summary', style: AppText.title),
                  const SizedBox(height: 8),
                  KeyValue('Customer', e.customer),
                  KeyValue('Order amount', '${e.amount} EGP'),
                  const KeyValue('Delivery fee', '$_fee EGP'),
                  const Divider(height: 16, color: AppColors.border),
                  KeyValue('Total', '${e.amount + _fee} EGP', bold: true),
                  const KeyValue('Status', 'Delivered', valueColor: AppColors.primary),
                ],
              ),
            ),
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Payment · ${e.method}', style: AppText.bodyBold),
                  const SizedBox(height: 4),
                  Text(
                    e.status,
                    style: AppText.caption.copyWith(color: _statusColor(e), fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 6),
            Center(child: Text(_note(e), style: AppText.caption.copyWith(fontSize: 10))),
          ],
        );
      },
    );
  }
}
