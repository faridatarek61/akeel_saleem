import 'package:akel_saleem/features/patient_features/booking/model/payment_option.dart';
import 'package:akel_saleem/utils/custom_widgets/white_section_card.dart';
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class PaymentMethodCard extends StatelessWidget {
  final List<PaymentOption> options;
  final PaymentOption? selected;
  final ValueChanged<PaymentOption> onChanged;

  const PaymentMethodCard({
    super.key,
    required this.options,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.tr('payVia'),
            style: AppTextStyles.font16W700black1A(),
          ),
          const SizedBox(height: 8),
          for (var i = 0; i < options.length; i++) ...[
            if (i > 0) const Divider(height: 1),
            _PaymentTile(
              option: options[i],
              isSelected: selected?.id == options[i].id,
              onTap: () => onChanged(options[i]),
            ),
          ],
        ],
      ),
    );
  }
}

class _PaymentTile extends StatelessWidget {
  final PaymentOption option;
  final bool isSelected;
  final VoidCallback onTap;

  const _PaymentTile({
    required this.option,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: Row(
          children: [
            Container(
              width: 22,
              height: 22,
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? ColorManager.primary : Colors.grey,
                  width: 1.5,
                ),
              ),
              child: isSelected
                  ? const DecoratedBox(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: ColorManager.primary,
                ),
              )
                  : null,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                option.label,
                style: TextStyle(
                  color: isSelected ? ColorManager.primary : Colors.black87,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}