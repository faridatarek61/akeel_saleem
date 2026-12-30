import 'package:akel_saleem/core/validator.dart';
import 'package:akel_saleem/features/patient_features/auth/create_account/view/widgets/gender_button.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_textField.dart';
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class PartTwoCreateAcc extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController mobileController;
  final TextEditingController birthDateController;
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;
  final ValueNotifier<String> countryCodeNotifier;
  final ValueNotifier<String?> genderNotifier;
  final ValueNotifier<bool> termsAcceptedNotifier;

  const PartTwoCreateAcc({
    super.key,
    required this.nameController,
    required this.emailController,
    required this.mobileController,
    required this.birthDateController,
    required this.passwordController,
    required this.confirmPasswordController,
    required this.countryCodeNotifier,
    required this.genderNotifier,
    required this.termsAcceptedNotifier,
  });

  static const _countryCodes = [
    '+966',
    '+20',
    '+971',
    '+965',
    '+974',
    '+973',
    '+968',
    '+962',
  ];

  Future<void> _pickBirthDate(BuildContext context) async {
    final now = DateTime.now();
    final initialDate = DateTime(now.year - 25, now.month, now.day);
    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(1920),
      lastDate: now,
    );
    if (picked == null) return;
    final month = picked.month.toString().padLeft(2, '0');
    final day = picked.day.toString().padLeft(2, '0');
    birthDateController.text = '${picked.year}-$month-$day';
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(context.tr("name"), style: AppTextStyles.font16W700black1A()),
        const SizedBox(height: 10),
        CustomTextField(
          controller: nameController,
          validator: (value) => (value == null || value.trim().isEmpty)
              ? context.tr("enterName")
              : null,
          hint: context.tr("enterName"),
        ),
        const SizedBox(height: 20),
        Text(context.tr("email"), style: AppTextStyles.font16W700black1A()),
        const SizedBox(height: 10),
        CustomTextField(
          controller: emailController,
          keyboardType: TextInputType.emailAddress,
          validator: (value) => (value == null || value.trim().isEmpty)
              ? context.tr("enteremail")
              : null,
          hint: context.tr("enteremail"),
        ),
        const SizedBox(height: 20),
        Text(
          context.tr("mobileNumber"),
          style: AppTextStyles.font16W700black1A(),
        ),
        const SizedBox(height: 10),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ValueListenableBuilder<String>(
              valueListenable: countryCodeNotifier,
              builder: (context, code, _) {
                return Container(
                  height: 54,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: ColorManager.whiteFF,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: code,
                      items: _countryCodes
                          .map(
                            (c) => DropdownMenuItem(
                              value: c,
                              child: Text(
                                c,
                                style: AppTextStyles.font16W700black1A(),
                              ),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        if (value != null) countryCodeNotifier.value = value;
                      },
                    ),
                  ),
                );
              },
            ),
            const SizedBox(width: 10),
            Expanded(
              child: CustomTextField(
                controller: mobileController,
                keyboardType: TextInputType.phone,
                validator: (value) => (value == null || value.trim().isEmpty)
                    ? context.tr("enterMobile")
                    : null,
                hint: context.tr("enterMobile"),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Text(context.tr("birthDate"), style: AppTextStyles.font16W700black1A()),
        const SizedBox(height: 10),
        CustomTextField(
          controller: birthDateController,
          readOnly: true,
          onTap: () => _pickBirthDate(context),
          suffixIcon: const Icon(
            Icons.calendar_today_outlined,
            color: ColorManager.primary,
          ),
          validator: (value) => (value == null || value.trim().isEmpty)
              ? context.tr("selectBirthDate")
              : null,
          hint: context.tr("selectBirthDate"),
        ),
        const SizedBox(height: 20),
        Text(context.tr("password"), style: AppTextStyles.font16W700black1A()),
        const SizedBox(height: 10),
        CustomTextField(
          controller: passwordController,
          validator: (value) => Validators.password(context, value),
          isPassword: true,
          hint: context.tr("enterPassword"),
        ),
        const SizedBox(height: 20),
        Text(
          context.tr("confirmPassword"),
          style: AppTextStyles.font16W700black1A(),
        ),
        const SizedBox(height: 10),
        CustomTextField(
          controller: confirmPasswordController,
          validator: (value) => Validators.confirmPassword(
            context,
            value,
            passwordController.text,
          ),
          isPassword: true,
          hint: context.tr("enterConfirmPassword"),
        ),
        const SizedBox(height: 20),
        Text(context.tr("gender"), style: AppTextStyles.font16W700black1A()),
        const SizedBox(height: 10),
        ValueListenableBuilder<String?>(
          valueListenable: genderNotifier,
          builder: (context, selected, _) {
            return Row(
              children: [
                GenderButton(
                  text: context.tr("female"),
                  isSelected: selected == 'female',
                  onTap: () => genderNotifier.value = 'female',
                ),
                const SizedBox(width: 16),
                GenderButton(
                  text: context.tr("male"),
                  isSelected: selected == 'male',
                  onTap: () => genderNotifier.value = 'male',
                ),
              ],
            );
          },
        ),
        const SizedBox(height: 20),
        ValueListenableBuilder<bool>(
          valueListenable: termsAcceptedNotifier,
          builder: (context, accepted, _) {
            return Row(
              children: [
                Checkbox(
                  value: accepted,
                  activeColor: ColorManager.primary,
                  onChanged: (value) =>
                      termsAcceptedNotifier.value = value ?? false,
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () => termsAcceptedNotifier.value = !accepted,
                    child: Text(
                      context.tr("agreeToTerms"),
                      style: AppTextStyles.font16W500gray66(fontSize: 14),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
        const SizedBox(height: 30),
      ],
    );
  }
}
