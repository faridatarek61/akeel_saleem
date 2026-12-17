import 'package:akel_saleem/core/hive_storage/hive_token.dart';
import 'package:akel_saleem/features/patient_features/auth/edit_profile/view_model/cubit/edit_profile_cubit.dart';
import 'package:akel_saleem/features/patient_features/auth/edit_profile/view_model/cubit/edit_profile_states.dart';
import 'package:akel_saleem/features/patient_features/patient_profile/view_model/service/profile_service.dart';
import 'package:akel_saleem/features/shared_features/auth/delete_account/view/widgets/delete_account_sheet.dart';
import 'package:akel_saleem/features/shared_features/auth/shared_model/user_model.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_back_ground.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_button.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_textField.dart';
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../../core/data/injectable/injectable.dart';
import '../../../../../../utils/custom_widgets/custom_appBar.dart';
import '../../../../../../utils/routes/app_routes.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();

  String _originalName = '';
  String _originalEmail = '';
  String _originalPhone = '';
  String _originalPassword = '';
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();

  final ValueNotifier<bool> _hasChanges = ValueNotifier(false);

  @override
  void initState() {
    super.initState();
    _loadProfile();
    _nameController.addListener(_checkChanges);
    _emailController.addListener(_checkChanges);
    _phoneController.addListener(_checkChanges);
    _passwordController.addListener(_checkChanges);
  }

  Future<void> _loadProfile() async {
    final localUser = TokenStorage.user;
    if (localUser != null) {
      _applyUser(localUser);
      return;
    }

    final result = await getIt<ProfileService>().getProfile();
    if (!mounted) return;
    result.fold(
      (_) {},
      (response) {
        final user = response.data;
        if (user != null) {
          _applyUser(user);
        }
      },
    );
  }

  void _applyUser(UserModel user) {
    _originalPassword = user.password ?? '';
    _originalPhone = user.phone;
    _originalName = user.fullName;
    _originalEmail = user.email;

    _passwordController.text = _originalPassword;
    _phoneController.text = _originalPhone;
    _nameController.text = _originalName;
    _emailController.text = _originalEmail;

    _checkChanges();
  }

  void _checkChanges() {
    _hasChanges.value =
        _nameController.text.trim() != _originalName ||
        _emailController.text.trim() != _originalEmail ||
        _phoneController.text.trim() != _originalPhone ||
        _passwordController.text != _originalPassword;
  }

  void _save(BuildContext context) {
    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final phone = _phoneController.text.trim();
    final password = _passwordController.text;

    context.read<EditProfileCubit>().editProfile(
      name: name != _originalName ? name : null,
      email: email != _originalEmail ? email : null,
      phone: phone != _originalPhone ? phone : null,
      newPassword: password != _originalPassword ? password : null,
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _hasChanges.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<EditProfileCubit>(),
      child: BlocConsumer<EditProfileCubit, EditProfileState>(
        listener: (context, state) {
          if (state is EditProfileSuccess) {
            _originalName = _nameController.text.trim();
            _originalEmail = _emailController.text.trim();
            _originalPhone = _phoneController.text.trim();
            _originalPassword = _passwordController.text;
            _checkChanges();
            Navigator.pop(context);

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                backgroundColor: ColorManager.primary,
                content: Text(state.message),
              ),
            );
          } else if (state is EditProfileError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                backgroundColor: ColorManager.primary,
                content: Text(state.message),
              ),
            );
          }
        },
        builder: (context, state) {
          final isLoading = state is EditProfileLoading;

          return CustomBackGround(
            appBar: CustomAppBar(
              title: Text(context.tr("editProfile")),
              leading: InkWell(
                onTap: () => Navigator.pop(context),
                child: const Icon(
                  Icons.arrow_back,
                  color: ColorManager.whiteFF,
                  size: 25,
                ),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.tr("name"),
                    style: AppTextStyles.font16W700black1A(fontSize: 20),
                  ),
                  const SizedBox(height: 10),
                  CustomTextField(controller: _nameController),
                  const SizedBox(height: 16),
                  Text(
                    context.tr("email"),
                    style: AppTextStyles.font16W700black1A(fontSize: 20),
                  ),
                  const SizedBox(height: 10),
                  CustomTextField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 16),

                  Text(
                    context.tr("emailNumber"),
                    style: AppTextStyles.font16W700black1A(fontSize: 20),
                  ),
                  const SizedBox(height: 10),
                  CustomTextField(
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                  ),
                  const SizedBox(height: 16),

                  Text(
                    context.tr("resetTitle3"),
                    style: AppTextStyles.font16W700black1A(fontSize: 20),
                  ),
                  const SizedBox(height: 10),
                  CustomTextField(
                    isPassword: true,
                    controller: _passwordController,
                    keyboardType: TextInputType.phone,
                  ),
               const SizedBox(height: 10),

          InkWell(
                    child: Align(
                      alignment: AlignmentGeometry.bottomLeft,
                        child: Text(context.tr("forgetPassword?"),style: AppTextStyles.font16W700black1A(color:ColorManager.primary),)),
onTap: () async {
await Navigator.pushNamed(
context,
AppRoutes.ForgetpasswordScreen,
);})

                 , const SizedBox(height: 20),
                  InkWell(
                    child: Center(child: Text(context.tr("deleteAcc"),style: AppTextStyles.font16W700black1A(color:ColorManager.red,fontWeight: FontWeight.bold,fontSize: 18),)),
                    onTap: ()  {
                      showDeleteAccountSheet(context);

                    },
                  )

                 , const SizedBox(height: 70),
                  isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : ValueListenableBuilder<bool>(
                    valueListenable: _hasChanges,
                    builder: (context, enabled, _) {
                      return Center(
                        child: CustomButton(
                          text: context.tr("saveChanges"),
                          onPressed: enabled ? () => _save(context) : null,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}