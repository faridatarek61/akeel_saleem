import 'dart:io';
import 'package:akel_saleem/core/data/auth_paramter.dart';
import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/features/doctor_features/edit_doctor_profile/view_model/cubit/edit_doctor_profile_states.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_button.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import '../../../doctor_profile/model/doctor_profile_model.dart';
import '../../view_model/cubit/edit_doctor_profile_cubit.dart';
import '../widgets/edit_profile_avatar.dart';
import '../widgets/edit_profile_field.dart';

class EditDoctorProfileScreen extends StatelessWidget {
  final DoctorProfileModel profile;

  const EditDoctorProfileScreen({super.key, required this.profile});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<EditDoctorProfileCubit>(
      create: (_) => getIt<EditDoctorProfileCubit>(),
      child: _EditDoctorProfileView(profile: profile),
    );
  }
}

class _EditDoctorProfileView extends StatefulWidget {
  final DoctorProfileModel profile;
  const _EditDoctorProfileView({required this.profile});

  @override
  State<_EditDoctorProfileView> createState() => _EditDoctorProfileViewState();
}

class _EditDoctorProfileViewState extends State<_EditDoctorProfileView> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameCtrl;
  late final TextEditingController _specializationCtrl;
  late final TextEditingController _clinicCtrl;
  late final TextEditingController _priceCtrl;
  late final TextEditingController _yearsCtrl;
  late final TextEditingController _licenseCtrl;
  late final TextEditingController _bioCtrl;

  File? _pickedImage;

  @override
  void initState() {
    super.initState();
    final p = widget.profile;
    _nameCtrl = TextEditingController(text: p.fullName);
    _specializationCtrl = TextEditingController(text: p.specialization);
    _clinicCtrl = TextEditingController(text: p.workplace);
    _priceCtrl = TextEditingController(
      text: p.sessionPrice == p.sessionPrice.roundToDouble()
          ? p.sessionPrice.toInt().toString()
          : p.sessionPrice.toString(),
    );
    _yearsCtrl = TextEditingController(text: p.yearsOfExperience.toString());
    _licenseCtrl = TextEditingController(text: p.licenseNumber);
    _bioCtrl = TextEditingController(text: p.bio);
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _specializationCtrl.dispose();
    _clinicCtrl.dispose();
    _priceCtrl.dispose();
    _yearsCtrl.dispose();
    _licenseCtrl.dispose();
    _bioCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final picked = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );
    if (picked != null && mounted) {
      setState(() => _pickedImage = File(picked.path));
    }
  }

  String? _required(String? v) =>
      (v == null || v.trim().isEmpty) ? 'fieldRequired'.tr() : null;

  String? _number(String? v) {
    if (v == null || v.trim().isEmpty) return 'fieldRequired'.tr();
    return double.tryParse(v.trim()) == null ? 'enterValidNumber'.tr() : null;
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    context.read<EditDoctorProfileCubit>().updateDoctorProfile(
      AuthParameter.editDoctorProfile(
        name: _nameCtrl.text.trim(),
        specialization: _specializationCtrl.text.trim(),
        clinic: _clinicCtrl.text.trim(),
        consultationPrice: _priceCtrl.text.trim(),
        yearsOfExperience: _yearsCtrl.text.trim(),
        licenseNumber: _licenseCtrl.text.trim(),
        bio: _bioCtrl.text.trim(),
        imagePath: _pickedImage?.path,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditDoctorProfileCubit, EditDoctorProfileStates>(
      listener: (context, state) {
        if (state is EditDoctorProfileSuccess) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(state.message)));
          Navigator.pop<Object>(context, state.profile ?? true);
        } else if (state is EditDoctorProfileError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(context.tr('somethingWentWrong'))),
          );
        }
      },
      builder: (context, state) {
        final isLoading = state is EditDoctorProfileLoading;

        return Scaffold(
          backgroundColor: Colors.transparent,
          body: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  ColorManager.linear1,
                  ColorManager.linear2,
                  ColorManager.linear3,
                ],
              ),
            ),
            child: SafeArea(
              child: Column(
                children: [
                  const _EditHeader(),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          children: [
                            EditProfileAvatar(
                              imageUrl: widget.profile.imageUrl,
                              pickedImage: _pickedImage,
                              onEditTap: _pickImage,
                            ),
                            const SizedBox(height: 20),
                            EditProfileField(
                              label: context.tr('fullName'),
                              controller: _nameCtrl,
                              validator: _required,
                            ),
                            const SizedBox(height: 14),
                            EditProfileField(
                              label: context.tr('medicalSpecialization'),
                              controller: _specializationCtrl,
                              validator: _required,
                            ),
                            const SizedBox(height: 14),
                            EditProfileField(
                              label: context.tr('workplace'),
                              controller: _clinicCtrl,
                              validator: _required,
                            ),
                            const SizedBox(height: 14),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: EditProfileField(
                                    label: context.tr('consultationPrice'),
                                    controller: _priceCtrl,
                                    keyboardType: TextInputType.number,
                                    validator: _number,
                                    suffixIcon: Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 14),
                                      child: Center(
                                        widthFactor: 1,
                                        child: Text(
                                          context.tr('sarShort'),
                                          style: const TextStyle(
                                            color: ColorManager.gray66,
                                            fontSize: 13,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: EditProfileField(
                                    label: context.tr('yearsOfExperience'),
                                    controller: _yearsCtrl,
                                    keyboardType: TextInputType.number,
                                    validator: _number,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),
                            EditProfileField(
                              label: context.tr('medicalLicenseNumber'),
                              controller: _licenseCtrl,
                              validator: _required,
                            ),
                            const SizedBox(height: 14),
                            EditProfileField(
                              label: context.tr('aboutSection'),
                              controller: _bioCtrl,
                              maxLines: 5,
                              keyboardType: TextInputType.multiline,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                    child: CustomButton(
                      width: double.infinity,
                      height: 54,
                      onPressed: isLoading ? null : _save,
                      child: isLoading
                          ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          color: ColorManager.whiteFF,
                        ),
                      )
                          : Text(
                        context.tr('saveChanges'),
                        style: const TextStyle(
                          color: ColorManager.whiteFF,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _EditHeader extends StatelessWidget {
  const _EditHeader();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
      child: SizedBox(
        height: 44,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Text(
              context.tr('editProfile'),
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: ColorManager.black1A,
              ),
            ),
            PositionedDirectional(
              start: 0,
              child: InkWell(
                onTap: () => Navigator.maybePop(context),
                customBorder: const CircleBorder(),
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: ColorManager.whiteFF,
                  ),
                  child: const Icon(
                    Icons.arrow_forward_rounded,
                    size: 20,
                    color: ColorManager.black1A,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}