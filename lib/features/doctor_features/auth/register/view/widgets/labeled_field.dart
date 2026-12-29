import 'package:akel_saleem/features/doctor_features/auth/register/view/widgets/helper.dart';
import 'package:flutter/material.dart';

class LabeledField extends StatelessWidget {
  final String label;
  final Widget child;

  const LabeledField({super.key, required this.label, required this.child});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: regBold(12)),
        const SizedBox(height: 6),
        child,
      ],
    );
  }
}
