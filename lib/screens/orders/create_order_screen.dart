import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../data/driver_repository.dart';
import '../../l10n/app_strings.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_page.dart';
import '../../widgets/app_text_field.dart';
import '../../widgets/cards.dart';

class CreateOrderScreen extends StatefulWidget {
  const CreateOrderScreen({super.key});

  @override
  State<CreateOrderScreen> createState() => _CreateOrderScreenState();
}

class _CreateOrderScreenState extends State<CreateOrderScreen> {
  final _name = TextEditingController(text: 'Mona Zaki');
  final _phone = TextEditingController();
  final _address = TextEditingController();
  final _value = TextEditingController(text: '480');
  final _fee = TextEditingController(text: '45');
  int _pay = 0;

  int _num(TextEditingController c) => int.tryParse(c.text.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;

  @override
  void dispose() {
    for (final c in [_name, _phone, _address, _value, _fee]) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = context.s;
    final palette = AppColors.of(context);
    return AppPage(
      title: s.createOrderTitle,
      children: [
        AppTextField(label: s.customerName, controller: _name),
        AppTextField(label: s.customerPhone, hint: '+20 100 000 0000', controller: _phone, keyboardType: TextInputType.phone),
        AppTextField(label: s.dropoffAddress, hint: s.tr('Enter delivery address', 'أدخل عنوان التسليم'), controller: _address),
        AppCard(
          color: palette.elevatedSurface,
          borderColor: palette.border,
          onTap: () async {
            final pin = await context.push<String>('/pick-location');
            if (pin != null) _address.text = pin;
          },
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(s.pickOnMap, style: AppText.bodyOf(context)),
              Text(s.tr('Map Pin ›', 'تحديد الموقع ›'), style: AppText.caption.copyWith(color: palette.primaryAction, fontWeight: FontWeight.w600)),
            ],
          ),
        ),
        AppTextField(label: s.tr('Order Value (EGP)', 'قيمة الطلب (ج.م)'), controller: _value, keyboardType: TextInputType.number),
        AppTextField(label: '${s.deliveryFee} (${s.egp})', controller: _fee, keyboardType: TextInputType.number),
        Text(s.paymentMethod, style: AppText.captionOf(context).copyWith(color: palette.textPrimary)),
        const SizedBox(height: 6),
        Segmented(labels: [s.cash, s.card], index: _pay, onChanged: (i) => setState(() => _pay = i)),
        const SizedBox(height: 16),
        AppButton(s.createOrderBtn, onTap: () async {
          final o = await driverRepo.addOrder(
            customer: _name.text,
            phone: _phone.text,
            address: _address.text,
            value: _num(_value),
            fee: _num(_fee),
            payment: _pay == 0 ? 'Cash' : 'Card',
          );
          if (context.mounted) context.pushReplacement('/orders/${o.id}');
        }),
      ],
    );
  }
}
