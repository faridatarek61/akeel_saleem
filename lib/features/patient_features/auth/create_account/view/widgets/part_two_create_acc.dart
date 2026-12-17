import 'package:akel_saleem/core/validator.dart';
import 'package:akel_saleem/features/patient_features/auth/create_account/view/widgets/gender_button.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_textField.dart';
import 'package:akel_saleem/utils/routes/app_routes.dart';
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class PartTwoCreateAcc extends StatelessWidget {
  TextEditingController passwordController;
  TextEditingController emailController;
  TextEditingController nameController;
  final ValueNotifier<String?> genderNotifier;
   PartTwoCreateAcc({super.key , required this.emailController,
    required this.passwordController,required this.nameController,required this.genderNotifier,});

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
          validator: (value) => (value == null || value.trim().isEmpty)
              ? context.tr("enteremail")
              : null,
          hint: context.tr("enteremail"),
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
        Text(context.tr( "gender"), style: AppTextStyles.font16W700black1A()),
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

]);}),
        const SizedBox(height: 70),
      ],
    );
  }
}
