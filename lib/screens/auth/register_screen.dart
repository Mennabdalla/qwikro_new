import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_page.dart';
import '../../widgets/app_text_field.dart';
import '../../widgets/pressable_scale.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _docs = <String>{};
  final _name = TextEditingController(text: 'Tarek Hassan');
  final _phone = TextEditingController();
  final _city = TextEditingController(text: 'Cairo');
  final _vehicle = TextEditingController(text: 'Motorcycle');
  final _plate = TextEditingController();

  @override
  void dispose() {
    for (final c in [_name, _phone, _city, _vehicle, _plate]) {
      c.dispose();
    }
    super.dispose();
  }

  Widget _doc(String label) {
    final on = _docs.contains(label);
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.only(right: 8),
        child: PressableScale(
          onTap: () => setState(() => on ? _docs.remove(label) : _docs.add(label)),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            height: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: on ? AppColors.mint : AppColors.surface,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: on ? AppColors.primary : AppColors.border),
            ),
            child: Text(label, style: AppText.caption.copyWith(color: AppColors.textPrimary, fontWeight: FontWeight.w500)),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PlainPage(
      title: 'Register as Personal Driver',
      subtitle: 'Create your personal driver account.',
      children: [
        AppTextField(label: 'Full Name', controller: _name),
        AppTextField(label: 'Phone', hint: '+20 100 000 0000', controller: _phone, keyboardType: TextInputType.phone),
        AppTextField(label: 'City', controller: _city),
        AppTextField(label: 'Vehicle Type', controller: _vehicle),
        AppTextField(label: 'Plate Number', hint: 'ABC 1234', controller: _plate),
        Text('Documents', style: AppText.caption.copyWith(color: AppColors.textPrimary)),
        const SizedBox(height: 6),
        Row(children: [_doc('Licence'), _doc('National ID'), _doc('Vehicle Licence')]),
        const SizedBox(height: 24),
        AppButton('Register & Start Trial', onTap: () => context.push('/verify')),
      ],
    );
  }
}
