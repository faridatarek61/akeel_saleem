import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/features/doctor_features/availability_times/view/widgets/days_list.dart';
import 'package:akel_saleem/features/doctor_features/availability_times/view/widgets/slots_section.dart';
import 'package:akel_saleem/features/doctor_features/availability_times/view/widgets/time_field.dart';
import 'package:akel_saleem/features/doctor_features/availability_times/view/widgets/working_hours_card.dart';
import 'package:akel_saleem/features/doctor_features/availability_times/view_model/cubit/availability_cubit.dart';
import 'package:akel_saleem/features/doctor_features/availability_times/view_model/cubit/availability_states.dart';
import 'package:akel_saleem/features/doctor_features/doctor_profile/model/doctor_profile_model.dart';
import 'package:akel_saleem/features/doctor_features/edit_doctor_profile/view_model/cubit/edit_doctor_profile_cubit.dart';
import 'package:akel_saleem/features/doctor_features/edit_doctor_profile/view_model/cubit/edit_doctor_profile_states.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_appBar.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_back_ground.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_button.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_textField.dart';
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../utils/style/color_manager.dart';


class AvailabilityScreen extends StatelessWidget {
  const AvailabilityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<AvailabilityCubit>()
        ..loadDay(DateUtils.dateOnly(DateTime.now())),
      child: CustomBackGround(
        appBar: CustomAppBar(title: const Text('أوقات التوافر')),
        child: BlocConsumer<AvailabilityCubit, AvailabilityState>(
          listenWhen: (_, state) => state.error != null,
          listener: (context, state) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(state.error!)));
          },
          builder: (context, state) {
            final cubit = context.read<AvailabilityCubit>();

            return Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  DaysList(selected: state.date),
                  const SizedBox(height: 16),
                  Row(children: [
                    Text("ساعات العمل",style: AppTextStyles.font16W700black1A(fontSize: 17),)
                  ],),

                  TimeField(
                    hint: 'من الساعة',
                    time: state.from,
                    onPicked: (t) => cubit.setHours(from: t),
                  ),
                  const SizedBox(height: 12),
                  TimeField(
                    hint: 'إلى الساعة',
                    time: state.to,
                    onPicked: (t) => cubit.setHours(to: t),
                  ),
                  const SizedBox(height: 30),
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: CustomButton(
                      onPressed: cubit.canSave
                          ? () async {
                        final messenger = ScaffoldMessenger.of(context);
                        final saved = await cubit.save();
                        if (saved) {
                          messenger.showSnackBar(
                            const SnackBar(content: Text('تم حفظ المواعيد')),
                          );
                          Navigator.pop(context);
                        }
                      }
                          : null,
                      child: state.saving
                          ? const CircularProgressIndicator()
                          : const Text('حفظ المواعيد'),
                    ),
                  ),
                  const SizedBox(height: 16),
                  SlotsSection(state: state),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}



String formatTime(int hour, int minute) {
  final h = hour % 12 == 0 ? 12 : hour % 12;
  final m = minute.toString().padLeft(2, '0');
  return '$h:$m ${hour < 12 ? 'ص' : 'م'}';
}

