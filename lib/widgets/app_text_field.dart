import 'package:flutter/material.dart';

import '../theme/app_text_styles.dart';

class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    required this.label,
    this.hint,
    this.controller,
    this.obscure = false,
    this.readOnly = false,
    this.maxLines = 1,
    this.keyboardType,
  });

  final String label;
  final String? hint;
  final TextEditingController? controller;
  final bool obscure, readOnly;
  final int maxLines;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: AppText.captionOf(context).copyWith(color: Theme.of(context).colorScheme.onSurface)),
          const SizedBox(height: 5),
          TextField(
            controller: controller,
            obscureText: obscure,
            readOnly: readOnly,
            maxLines: maxLines,
            keyboardType: keyboardType,
            style: AppText.bodyOf(context),
            decoration: InputDecoration(hintText: hint),
          ),
        ],
      ),
    );
  }
}
