import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../l10n/app_strings.dart';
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

  Widget _doc(String key, String label) {
    final on = _docs.contains(key);
    final palette = AppColors.of(context);
    return Expanded(
      child: Padding(
        padding: const EdgeInsetsDirectional.only(end: 8),
        child: PressableScale(
          onTap: () => setState(() => on ? _docs.remove(key) : _docs.add(key)),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            height: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: on ? palette.mint : palette.surface,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: on ? palette.primaryAction : palette.border),
            ),
            child: Text(
              label,
              style: AppText.caption.copyWith(color: palette.textPrimary, fontWeight: FontWeight.w500),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = context.s;
    return PlainPage(
      title: s.register,
      subtitle: s.registerSub,
      children: [
        AppTextField(label: s.fullName, controller: _name),
        AppTextField(label: s.phoneNumber, hint: '+20 100 000 0000', controller: _phone, keyboardType: TextInputType.phone),
        AppTextField(label: s.tr('City', 'المدينة'), controller: _city),
        AppTextField(label: s.vehicleType, controller: _vehicle),
        AppTextField(label: s.plateNumber, hint: 'ABC 1234', controller: _plate),
        Text(s.tr('Documents', 'المستندات'), style: AppText.captionOf(context).copyWith(color: AppColors.of(context).textPrimary)),
        const SizedBox(height: 6),
        Row(children: [
          _doc('licence', s.tr('Licence', 'الرخصة')),
          _doc('id', s.tr('National ID', 'الهوية')),
          _doc('vehicle', s.tr('Vehicle', 'رخصة المركبة')),
        ]),
        const SizedBox(height: 24),
        AppButton(s.createAccountBtn, onTap: () => context.push('/verify')),
      ],
    );
  }
}
