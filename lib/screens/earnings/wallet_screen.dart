import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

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
  int _amount = 0; // index into _amounts
  int _method = 0;
  bool _success = false;
  static const _amounts = [50, 100, 200];

  Widget _balanceCard() => AppCard(
        color: AppColors.primary,
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Wallet Balance', style: AppText.caption.copyWith(color: Colors.white70)),
            const SizedBox(height: 6),
            TweenAnimationBuilder<double>(
              tween: Tween(end: _balance),
              duration: const Duration(milliseconds: 900),
              curve: Curves.easeOutCubic,
              builder: (context, v, _) =>
                  Text('${v.toStringAsFixed(2)} EGP', style: AppText.h1.copyWith(color: Colors.white, fontSize: 26)),
            ),
            const SizedBox(height: 6),
            Text('Available to use', style: AppText.caption.copyWith(color: Colors.white70)),
          ],
        ),
      );

  Widget _methodTile(int i, String label) => AppCard(
        color: Colors.white,
        borderColor: _method == i ? AppColors.primary : AppColors.border,
        onTap: () => setState(() => _method = i),
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: AppText.body),
            if (_method == i) Text('Selected', style: AppText.caption.copyWith(color: AppColors.primary, fontWeight: FontWeight.w600)),
          ],
        ),
      );

  @override
  Widget build(BuildContext context) {
    if (_success) {
      return AppPage(
        title: 'Subscription Wallet',
        group: 'Group D • Screen 20',
        children: [
          Text('Subscription Wallet', style: AppText.h2),
          const SizedBox(height: 10),
          _balanceCard(),
          AppCard(
            padding: const EdgeInsets.symmetric(vertical: 36),
            child: Column(
              children: [
                const SuccessCheck(size: 56),
                const SizedBox(height: 14),
                Text('Top-up successful', style: AppText.title),
                const SizedBox(height: 4),
                Text('Your wallet balance has been updated', style: AppText.caption),
              ],
            ),
          ),
          AppButton('Done', onTap: () => setState(() => _success = false)),
          const SizedBox(height: 12),
          _subscriptionRow(),
        ],
      );
    }
    return AppPage(
      title: 'Subscription Wallet',
      group: 'Group D • Screen 20',
      children: [
        Text('Subscription Wallet', style: AppText.h2),
        const SizedBox(height: 10),
        _balanceCard(),
        Text('Top up', style: AppText.bodyBold),
        const SizedBox(height: 8),
        Row(
          children: [
            for (var i = 0; i < _amounts.length; i++)
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(right: i == 2 ? 0 : 8),
                  child: PressableScale(
                    onTap: () => setState(() => _amount = i),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      height: 40,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: _amount == i ? AppColors.mint : Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: _amount == i ? AppColors.primary : AppColors.border),
                      ),
                      child: Text('+${_amounts[i]} EGP', style: AppText.bodyBold.copyWith(fontSize: 12)),
                    ),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 14),
        Text('Pay with', style: AppText.bodyBold),
        const SizedBox(height: 8),
        _methodTile(0, 'Vodafone Cash'),
        _methodTile(1, 'Card ···· 4242'),
        const SizedBox(height: 6),
        AppButton('Top Up Wallet Balance', onTap: () {
          setState(() {
            _balance += _amounts[_amount];
            _success = true;
          });
        }),
        const SizedBox(height: 12),
        _subscriptionRow(),
      ],
    );
  }

  Widget _subscriptionRow() => AppCard(
        onTap: () => context.push('/subscription'),
        padding: const EdgeInsets.all(14),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Subscription', style: AppText.body),
            const Icon(Icons.chevron_right_rounded, size: 18, color: AppColors.textSecondary),
          ],
        ),
      );
}
