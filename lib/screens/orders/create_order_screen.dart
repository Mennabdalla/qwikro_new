import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../data/driver_repository.dart';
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
  final _value = TextEditingController(text: '480 EGP');
  final _fee = TextEditingController(text: '45 EGP');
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
    return AppPage(
      title: 'Create a New Order',
      group: 'Group B • Screen 10',
      children: [
        AppTextField(label: 'Customer Name', controller: _name),
        AppTextField(label: 'Phone', hint: '+20 100 000 0000', controller: _phone, keyboardType: TextInputType.phone),
        AppTextField(label: 'Address', hint: 'Enter delivery address', controller: _address),
        AppCard(
          color: Colors.white,
          borderColor: AppColors.border,
          onTap: () async {
            final pin = await context.push<String>('/pick-location');
            if (pin != null) _address.text = pin;
          },
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Pick location on map', style: AppText.body),
              Text('Map Pin ›', style: AppText.caption.copyWith(color: AppColors.primary, fontWeight: FontWeight.w600)),
            ],
          ),
        ),
        AppTextField(label: 'Order Value', controller: _value, keyboardType: TextInputType.number),
        AppTextField(label: 'Delivery Fee', controller: _fee, keyboardType: TextInputType.number),
        Text('Payment', style: AppText.caption.copyWith(color: AppColors.textPrimary)),
        const SizedBox(height: 6),
        Segmented(labels: const ['Cash', 'Card'], index: _pay, onChanged: (i) => setState(() => _pay = i)),
        const SizedBox(height: 16),
        AppButton('Confirm & Create Order', onTap: () async {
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
