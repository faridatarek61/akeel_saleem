import 'package:akel_saleem/core/hanell_error/failure_view.dart';
import 'package:akel_saleem/features/patient_features/booking/model/booking_model.dart';
import 'package:akel_saleem/features/patient_features/home/view/widgets/Appointment_card.dart';
import 'package:akel_saleem/features/patient_features/my_bookings/view_model/cubit/appointment_cubit.dart';
import 'package:akel_saleem/features/patient_features/my_bookings/view_model/cubit/appointment_states.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_back_ground.dart';
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyBookingsScreen extends StatelessWidget {
  const MyBookingsScreen({super.key});


  List<BookingModel> _sorted(List<BookingModel> bookings) {
    final list = [...bookings];
    list.sort((a, b) {
      final x = a.startDateTime;
      final y = b.startDateTime;
      if (x == null && y == null) return 0;
      if (x == null) return 1;
      if (y == null) return -1;
      return x.compareTo(y);
    });
    return list;
  }

  @override
  Widget build(BuildContext context) {
    return CustomBackGround(
      isScrollable: false,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: ColorManager.primary,
        elevation: 0,
        centerTitle: true,
        title: Text(context.tr('myBookings'), style: AppTextStyles.font16W700black1A(color: ColorManager.whiteFF,fontSize: 18)),
      ),
      child: BlocBuilder<AppointmentCubit, AppointmentStates>(
        builder: (context, state) {
          if (state is AppointmentLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is AppointmentError) {
            return FailureView(
              failure: state.failure,
              onRetry: () => context.read<AppointmentCubit>().getAppointments(),
            );
          }

          if (state is AppointmentSuccess) {
            if (state.appointments.isEmpty) {
              return Center(child: Text(context.tr('noBookings')));
            }

            final items = _sorted(state.appointments);

            return RefreshIndicator(
              onRefresh: () =>
                  context.read<AppointmentCubit>().getAppointments(),
              child: ListView.separated(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(16),
                itemCount: items.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) =>
                    AppointmentCard(appointment: items[index]),
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}