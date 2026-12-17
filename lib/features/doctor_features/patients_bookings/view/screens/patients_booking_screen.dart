import 'package:akel_saleem/core/hanell_error/failure_view.dart';
import 'package:akel_saleem/features/doctor_features/patients_bookings/view/widgets/bookings_filter_header.dart';
import 'package:akel_saleem/features/doctor_features/patients_bookings/view/widgets/patient_booking_card.dart';
import 'package:akel_saleem/features/doctor_features/patients_bookings/view_model/cubit/patients_booking_cubit.dart';
import 'package:akel_saleem/features/doctor_features/patients_bookings/view_model/cubit/patients_booking_states.dart';
import 'package:akel_saleem/features/patient_features/booking/model/booking_model.dart';
import 'package:akel_saleem/utils/constants/enum_appointment_status.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_back_ground.dart';
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PatientsBookingScreen extends StatefulWidget {
  const PatientsBookingScreen({super.key});

  @override
  State<PatientsBookingScreen> createState() => _PatientsBookingScreenState();
}

class _PatientsBookingScreenState extends State<PatientsBookingScreen> {
  static const _currentStatuses = {
    AppointmentStatus.inProgress,
    AppointmentStatus.startingSoon,
    AppointmentStatus.upcoming,
  };

  static const _previousStatuses = {
    AppointmentStatus.completed,
    AppointmentStatus.cancelled,
    AppointmentStatus.noShow,
  };

  BookingPeriod _period = BookingPeriod.current;
  AppointmentStatus? _selectedStatus;

  List<BookingModel> _filtered(List<BookingModel> bookings) {
    final allowed =
        _period == BookingPeriod.current ? _currentStatuses : _previousStatuses;

    final list = bookings.where((b) {
      final status = b.displayStatus;
      if (!allowed.contains(status)) return false;
      if (_selectedStatus != null && status != _selectedStatus) return false;
      return true;
    }).toList();

    list.sort((a, b) {
      final x = a.startDateTime;
      final y = b.startDateTime;
      if (x == null && y == null) return 0;
      if (x == null) return 1;
      if (y == null) return -1;
      return _period == BookingPeriod.current
          ? x.compareTo(y)
          : y.compareTo(x);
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
        title: Text(
          context.tr('myBookings'),
          style: AppTextStyles.font16W700black1A(
            color: ColorManager.whiteFF,
            fontSize: 18,
          ),
        ),
      ),
      child: BlocBuilder<PatientsBookingCubit, PatientsBookingStates>(
        builder: (context, state) {
          if (state is PatientsBookingLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is PatientsBookingError) {
            return FailureView(
              failure: state.failure,
              onRetry: () =>
                  context.read<PatientsBookingCubit>().getDoctorAppointments(),
            );
          }

          if (state is PatientsBookingSuccess) {
            final items = _filtered(state.appointments);

            return Column(
              children: [
                BookingsFilterHeader(
                  selectedPeriod: _period,
                  selectedStatus: _selectedStatus,
                  onPeriodChanged: (period) {
                    if (_period == period) return;
                    setState(() {
                      _period = period;
                      _selectedStatus = null;
                    });
                  },
                  onStatusChanged: (status) {
                    if (_selectedStatus == status) return;
                    setState(() => _selectedStatus = status);
                  },
                ),
                Expanded(
                  child: RefreshIndicator(
                    onRefresh: () => context
                        .read<PatientsBookingCubit>()
                        .getDoctorAppointments(),
                    child: items.isEmpty
                        ? ListView(
                            key: ValueKey('empty-$_period-$_selectedStatus'),
                            physics: const AlwaysScrollableScrollPhysics(),
                            children: [
                              const SizedBox(height: 120),
                              Center(child: Text(context.tr('noBookings'))),
                            ],
                          )
                        : ListView.separated(
                            key: ValueKey('list-$_period-$_selectedStatus'),
                            physics: const AlwaysScrollableScrollPhysics(),
                            padding: const EdgeInsets.all(16),
                            itemCount: items.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 12),
                            itemBuilder: (context, index) =>
                                PatientBookingCard(appointment: items[index]),
                          ),
                  ),
                ),
              ],
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}