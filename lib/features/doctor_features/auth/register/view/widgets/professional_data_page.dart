import 'package:akel_saleem/core/data/auth_paramter.dart';
import 'package:akel_saleem/features/doctor_features/auth/register/view/screens/register_page_layout.dart';
import 'package:akel_saleem/features/doctor_features/auth/register/view/widgets/helper.dart';
import 'package:akel_saleem/features/doctor_features/auth/register/view/widgets/labeled_field.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_textField.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class ProfessionalDataPage extends StatefulWidget {
  final AuthParameter params;
  final ValueChanged<AuthParameter> onNext;

  const ProfessionalDataPage({
    super.key,
    required this.params,
    required this.onNext,
  });

  @override
  State<ProfessionalDataPage> createState() => _ProfessionalDataPageState();
}

class _ProfessionalDataPageState extends State<ProfessionalDataPage> {
  final _formKey = GlobalKey<FormState>();
  late final _years =
  TextEditingController(text: widget.params.yearsOfExperience);
  late final _license =
  TextEditingController(text: widget.params.licenseNumber);
  late final _clinic = TextEditingController(text: widget.params.clinic);
  late final _price =
  TextEditingController(text: widget.params.consultationPrice);

  late String _specialization =
      widget.params.specialization ?? 'psychologist';
  late bool _accepted = widget.params.acceptedTerms ?? false;

  @override
  void dispose() {
    _years.dispose();
    _license.dispose();
    _clinic.dispose();
    _price.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    if (!_accepted) {
      showRegisterMessage(context, context.tr('mustAcceptTerms'));
      return;
    }

    widget.onNext(
      widget.params.copyWith(
        yearsOfExperience: _years.text.trim(),
        licenseNumber: _license.text.trim(),
        specialization: _specialization,
        clinic: _clinic.text.trim(),
        consultationPrice: _price.text.trim(),
        acceptedTerms: _accepted,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: RegisterPageLayout(
        title: context.tr('professionalData'),
        subtitle: context.tr('helpsPatientsReachYou'),
        onPressed: _submit,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: LabeledField(
                  label: context.tr('yearsOfExperience'),
                  child: CustomTextField(
                    controller: _years,
                    hint: '12',
                    keyboardType: TextInputType.number,
                    validator: requiredField,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: LabeledField(
                  label: context.tr('medicalLicenseNumber'),
                  child: CustomTextField(
                    controller: _license,
                    hint: 'SCFHS-',
                    validator: requiredField,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          LabeledField(
            label: context.tr('specialization'),
            child: Row(
              children: [
                Expanded(
                  child: _RadioTile(
                    label: context.tr('psychologist'),
                    selected: _specialization == 'psychologist',
                    onTap: () =>
                        setState(() => _specialization = 'psychologist'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _RadioTile(
                    label: context.tr('psychiatrist'),
                    selected: _specialization == 'psychiatrist',
                    onTap: () =>
                        setState(() => _specialization = 'psychiatrist'),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          LabeledField(
            label: context.tr('workplace'),
            child: CustomTextField(
              controller: _clinic,
              hint: context.tr('workplaceHint'),
              validator: requiredField,
            ),
          ),
          const SizedBox(height: 14),
          LabeledField(
            label: context.tr('consultationPrice'),
            child: CustomTextField(
              controller: _price,
              hint: '250',
              keyboardType: TextInputType.number,
              validator: requiredField,
            ),
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: () => setState(() => _accepted = !_accepted),
            child: Row(
              children: [
                Icon(
                  _accepted ? Icons.check_box : Icons.check_box_outline_blank,
                  color: ColorManager.primary,
                ),
                const SizedBox(width: 8),
                Text(context.tr('agreeToTerms'), style: regGrey(12)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RadioTile extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _RadioTile({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: selected ? ColorManager.primary : Colors.white,
          ),
        ),
        child: Row(
          children: [
            Icon(
              selected
                  ? Icons.radio_button_checked
                  : Icons.radio_button_unchecked,
              size: 20,
              color: selected ? ColorManager.primary : Colors.grey,
            ),
            const SizedBox(width: 8),
            Text(label, style: regBold(12)),
          ],
        ),
      ),
    );
  }
}