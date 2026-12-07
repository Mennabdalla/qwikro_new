import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../l10n/app_strings.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_page.dart';
import '../../widgets/cards.dart';
import '../../widgets/pressable_scale.dart';
import '../../widgets/success_check.dart';

class WalletScreen extends StatefulWidget {
  const WalletScreen({super.key});

  @override
  State<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> {
  double _balance = 250;
  int _amount = 0;
  int _method = 0;
  bool _success = false;
  static const _amounts = [50, 100, 200];

  Widget _balanceCard(AppStrings s) => AppCard(
        color: AppColors.primary,
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(s.tr('Wallet Balance', 'رصيد المحفظة'), style: AppText.caption.copyWith(color: Colors.white70)),
            const SizedBox(height: 6),
            TweenAnimationBuilder<double>(
              tween: Tween(end: _balance),
              duration: const Duration(milliseconds: 900),
              curve: Curves.easeOutCubic,
              builder: (context, v, _) =>
                  Text('${v.toStringAsFixed(2)} ${s.egp}', style: AppText.h1.copyWith(color: Colors.white, fontSize: 26)),
            ),
            const SizedBox(height: 6),
            Text(s.tr('Available to use', 'متاح للاستخدام'), style: AppText.caption.copyWith(color: Colors.white70)),
          ],
        ),
      );

  Widget _methodTile(int i, String label) {
    final s = context.s;
    final palette = AppColors.of(context);
    return AppCard(
      color: palette.elevatedSurface,
      borderColor: _method == i ? palette.primaryAction : palette.border,
      onTap: () => setState(() => _method = i),
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppText.bodyOf(context)),
          if (_method == i)
            Text(
              s.tr('Selected', 'محدد'),
              style: AppText.caption.copyWith(color: palette.primaryAction, fontWeight: FontWeight.w600),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = context.s;
    final palette = AppColors.of(context);
    if (_success) {
      return AppPage(
        title: s.walletTitle,
        children: [
          Text(s.walletTitle, style: AppText.h2Of(context)),
          const SizedBox(height: 10),
          _balanceCard(s),
          AppCard(
            padding: const EdgeInsets.symmetric(vertical: 36),
            child: Column(
              children: [
                const SuccessCheck(size: 56),
                const SizedBox(height: 14),
                Text(s.tr('Top-up successful', 'تم الشحن بنجاح'), style: AppText.titleOf(context)),
                const SizedBox(height: 4),
                Text(s.tr('Your wallet balance has been updated', 'تم تحديث رصيد محفظتك'), style: AppText.captionOf(context)),
              ],
            ),
          ),
          AppButton(s.done, onTap: () => setState(() => _success = false)),
          const SizedBox(height: 12),
          _subscriptionRow(s, palette),
        ],
      );
    }
    return AppPage(
      title: s.walletTitle,
      children: [
        Text(s.walletTitle, style: AppText.h2Of(context)),
        const SizedBox(height: 10),
        _balanceCard(s),
        Text(s.tr('Top up', 'شحن الرصيد'), style: AppText.bodyBoldOf(context)),
        const SizedBox(height: 8),
        Row(
          children: [
            for (var i = 0; i < _amounts.length; i++)
              Expanded(
                child: Padding(
                  padding: EdgeInsetsDirectional.only(end: i == 2 ? 0 : 8),
                  child: PressableScale(
                    onTap: () => setState(() => _amount = i),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      height: 40,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: _amount == i ? palette.mint : palette.elevatedSurface,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: _amount == i ? palette.primaryAction : palette.border),
                      ),
                      child: Text('+${_amounts[i]} ${s.egp}', style: AppText.bodyBoldOf(context).copyWith(fontSize: 12)),
                    ),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 14),
        Text(s.tr('Pay with', 'الدفع عبر'), style: AppText.bodyBoldOf(context)),
        const SizedBox(height: 8),
        _methodTile(0, s.tr('Vodafone Cash', 'فودافون كاش')),
        _methodTile(1, s.tr('Card ···· 4242', 'بطاقة ···· 4242')),
        const SizedBox(height: 6),
        AppButton(s.tr('Top Up Wallet Balance', 'شحن رصيد المحفظة'), onTap: () {
          setState(() {
            _balance += _amounts[_amount];
            _success = true;
          });
        }),
        const SizedBox(height: 12),
        _subscriptionRow(s, palette),
      ],
    );
  }

  Widget _subscriptionRow(AppStrings s, AppPalette palette) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    return AppCard(
      onTap: () => context.push('/subscription'),
      padding: const EdgeInsets.all(14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(s.subscriptionAndPlan, style: AppText.bodyOf(context)),
          Icon(
            isRtl ? Icons.chevron_left_rounded : Icons.chevron_right_rounded,
            size: 18,
            color: palette.textSecondary,
          ),
        ],
      ),
    );
  }
}
