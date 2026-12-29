import 'package:akel_saleem/core/data/auth_paramter.dart';
import 'package:akel_saleem/features/doctor_features/auth/register/view/screens/register_page_layout.dart';
import 'package:akel_saleem/features/doctor_features/auth/register/view/widgets/helper.dart';
import 'package:akel_saleem/features/doctor_features/auth/register/view/widgets/labeled_field.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_textField.dart';
import 'package:akel_saleem/utils/routes/app_routes.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class PersonalDataPage extends StatefulWidget {
  final AuthParameter params;
  final ValueChanged<AuthParameter> onNext;

  const PersonalDataPage({
    super.key,
    required this.params,
    required this.onNext,
  });

  @override
  State<PersonalDataPage> createState() => _PersonalDataPageState();
}

class _PersonalDataPageState extends State<PersonalDataPage> {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.params.name);
  late final _phone = TextEditingController(text: widget.params.phone);
  late final _email = TextEditingController(text: widget.params.email);
  late final _password = TextEditingController(text: widget.params.newPassword);

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    widget.onNext(
      widget.params.copyWith(
        name: _name.text.trim(),
        phone: _phone.text.trim(),
        email: _email.text.trim(),
        newPassword: _password.text,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: RegisterPageLayout(
        title: context.tr('personalData'),
        subtitle: context.tr('letsIntroduceYou'),
        onPressed: _submit,
        footer: Padding(
          padding: const EdgeInsets.only(top: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(context.tr('haveAccount'), style: regGrey(15)),
              GestureDetector(
                onTap: () => Navigator.pushReplacementNamed(context, AppRoutes.LoginScreen),
                child: Text(
                  context.tr('signInShort'),
                  style: regBold(15).copyWith(color: ColorManager.primary),
                ),
              ),
            ],
          ),
        ),
        children: [
          LabeledField(
            label: context.tr('fullName'),
            child: CustomTextField(
              controller: _name,
              hint: context.tr('doctorNameHint'),
              validator: requiredField,
            ),
          ),
          const SizedBox(height: 14),
          LabeledField(
            label: context.tr('phoneNumber'),
            child: CustomTextField(
              controller: _phone,
              hint: '+966 5X XXX XXXX',
              keyboardType: TextInputType.phone,
              validator: requiredField,
            ),
          ),
          const SizedBox(height: 14),
          LabeledField(
            label: context.tr('email'),
            child: CustomTextField(
              controller: _email,
              hint: 'name@example.com',
              keyboardType: TextInputType.emailAddress,
              validator: (v) {
                final t = v?.trim() ?? '';
                if (t.isEmpty) return context.tr('fieldRequired');
                if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(t)) {
                  return context.tr('invalidEmail');
                }
                return null;
              },
            ),
          ),
          const SizedBox(height: 14),
          LabeledField(
            label: context.tr('password'),
            child: CustomTextField(
              controller: _password,
              hint: context.tr('enterPassword'),
              isPassword: true,
              validator: (v) {
                if (v == null || v.isEmpty) return context.tr('fieldRequired');
                if (v.length < 8) return context.tr('min8Chars');
                return null;
              },
            ),
          ),
          const SizedBox(height: 6),
          Text(context.tr('min8Chars'), style: regGrey(11)),
        ],
      ),
    );
  }
}