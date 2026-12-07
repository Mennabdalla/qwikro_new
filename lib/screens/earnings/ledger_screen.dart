import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../data/driver_repository.dart';
import '../../l10n/app_strings.dart';
import '../../models/ledger_entry.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_page.dart';
import '../../widgets/cards.dart';
import '../../widgets/shimmer_box.dart';

class LedgerScreen extends StatefulWidget {
  const LedgerScreen({super.key});

  @override
  State<LedgerScreen> createState() => _LedgerScreenState();
}

class _LedgerScreenState extends State<LedgerScreen> {
  late final Future<List<LedgerEntry>> _f = driverRepo.ledger();
  int _filter = 0;

  @override
  Widget build(BuildContext context) {
    final s = context.s;
    final palette = AppColors.of(context);
    return FutureBuilder<List<LedgerEntry>>(
      future: _f,
      builder: (context, snap) {
        final all = snap.data;
        final cash = all?.where((e) => e.method == 'Cash').length ?? 0;
        final epay = all?.where((e) => e.method == 'E-Pay').length ?? 0;
        final shown = all?.where((e) => _filter == 0 || (_filter == 1 ? e.method == 'Cash' : e.method == 'E-Pay')).toList();
        return AppPage(
          title: s.ledgerTitle,
          children: all == null
              ? shimmerCards(4, height: 80)
              : [
                  AppCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(s.tr('Total cash handled', 'إجمالي النقد المتداول'), style: AppText.captionOf(context)),
                        const SizedBox(height: 2),
                        Text('3,420 ${s.egp}', style: AppText.h1Of(context).copyWith(fontSize: 22)),
                        const SizedBox(height: 2),
                        Text(s.tr('1,105 EGP cash with driver', '1,105 ج.م نقداً مع السائق'), style: AppText.captionOf(context)),
                      ],
                    ),
                  ),
                  Text(s.tr('2,315 EGP handed over', '2,315 ج.م تم تسليمها'), style: AppText.bodyBoldOf(context).copyWith(fontSize: 12)),
                  const SizedBox(height: 10),
                  FilterChips(
                    labels: ['${s.filterAll} (${all.length})', '${s.cash} ($cash)', '${s.tr('E-Pay', 'دفع إلكتروني')} ($epay)'],
                    index: _filter,
                    onChanged: (i) => setState(() => _filter = i),
                  ),
                  const SizedBox(height: 12),
                  for (final e in shown!)
                    AppCard(
                      onTap: () => context.push('/transaction/${e.id.substring(1)}'),
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('${e.id} · ${e.customer}', style: AppText.bodyBoldOf(context).copyWith(fontSize: 12)),
                                const SizedBox(height: 3),
                                Text('${e.amount} ${s.egp} · ${e.method == 'Cash' ? s.cash : s.tr('E-Pay', 'دفع إلكتروني')}', style: AppText.captionOf(context)),
                              ],
                            ),
                          ),
                          Text(
                            e.status == 'Cash With Driver'
                                ? s.tr('Cash With Driver', 'نقداً مع السائق')
                                : e.status == 'E-Pay'
                                    ? s.tr('E-Pay', 'دفع إلكتروني')
                                    : s.tr('Handed Over', 'تم التسليم'),
                            style: AppText.caption.copyWith(
                              fontWeight: FontWeight.w600,
                              color: e.status == 'Cash With Driver'
                                  ? AppColors.statusOrange
                                  : e.status == 'E-Pay'
                                      ? palette.primaryAction
                                      : palette.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(height: 6),
                  AppButton(s.tr('Settle Handover Cash', 'تسوية النقد المسلّم'), onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(s.tr('Handover request sent.', 'تم إرسال طلب التسوية.'))),
                    );
                  }),
                  const SizedBox(height: 10),
                  Center(child: Text(s.tr('Tap a transaction to see its receipt.', 'اضغط على أي معاملة لعرض الإيصال.'), style: AppText.captionOf(context).copyWith(fontSize: 10))),
                ],
        );
      },
    );
  }
}
