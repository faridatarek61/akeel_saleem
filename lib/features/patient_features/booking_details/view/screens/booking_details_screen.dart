import 'package:akel_saleem/core/hanell_error/failure_view.dart';
import 'package:akel_saleem/features/doctor_features/patients_bookings/view/widgets/patient_booking_card.dart';
import 'package:akel_saleem/features/doctor_features/patients_bookings/view_model/cubit/patients_booking_cubit.dart';
import 'package:akel_saleem/features/patient_features/booking/model/booking_model.dart';
import 'package:akel_saleem/features/patient_features/booking_details/view/widgets/booking_action_button.dart';
import 'package:akel_saleem/features/patient_features/booking_details/view/widgets/booking_details_actions.dart';
import 'package:akel_saleem/features/patient_features/booking_details/view/widgets/booking_details_card.dart';
import 'package:akel_saleem/features/patient_features/booking_details/view/widgets/contact_action_row.dart';
import 'package:akel_saleem/features/patient_features/booking_details/view_model/cubit/booking_details_cubit.dart';
import 'package:akel_saleem/features/patient_features/booking_details/view_model/cubit/booking_details_states.dart';
import 'package:akel_saleem/features/patient_features/my_bookings/model/booking_type.dart';
import 'package:akel_saleem/features/shared_features/chat/view_model/cubit/chat_cubit.dart';
import 'package:akel_saleem/utils/constants/enum_appointment_status.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_back_ground.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_bottom_sheet.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_button.dart';
import 'package:akel_saleem/utils/routes/app_routes.dart';
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import "package:akel_saleem/features/patient_features/doctor_details/model/doctor_args.dart";
class BookingDetailsScreen extends StatelessWidget {

  final BookingModel? patientAppointment;

  const BookingDetailsScreen({super.key, this.patientAppointment});

  Future<void> _confirmDelete(BuildContext context) async {
    final confirmed = await showDeleteBookingSheet(context);
    if (confirmed != true || !context.mounted) return;
    context.read<BookingDetailsCubit>().deleteBooking();
  }

  @override
  Widget build(BuildContext context) {
    if (patientAppointment != null) {
      return _DoctorBookingDetails(appointment: patientAppointment!);
    }

    return BlocListener<BookingDetailsCubit, BookingDetailsState>(
      listenWhen: (p, c) =>
      p.isDeleted != c.isDeleted || p.deleteFailure != c.deleteFailure,
      listener: (context, state) {
        if (state.isDeleted) {
          Navigator.pop(context, true);
          return;
        }

        final failure = state.deleteFailure;
        if (failure != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: ColorManager.primary,
              content: Text(failure.message),
            ),
          );
        }
      },
      child: CustomBackGround(
        isScrollable: false,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          title: Text(
            context.tr('bookingDetails'),
            style: AppTextStyles.font16W700black1A(),
          ),
        ),
        child: BlocBuilder<BookingDetailsCubit, BookingDetailsState>(
          buildWhen: (p, c) => p.status != c.status,
          builder: (context, state) {
            switch (state.status) {
              case BookingDetailsStatus.loading:
                return const Center(child: CircularProgressIndicator());

              case BookingDetailsStatus.failure:
                return FailureView(
                  failure: state.failure!,
                  onRetry: () => context.read<BookingDetailsCubit>().retry(),
                );

              case BookingDetailsStatus.success:
                final booking = state.booking!;

                return Column(
                  children: [
                    Expanded(
                      child: ListView(
                        padding: const EdgeInsets.all(16),
                        children: [
                          BookingDetailsCard(booking: booking),
                          const SizedBox(height: 12),
                          ContactActionsRow(
                            onChat: () {
                              final myUid =
                                  FirebaseAuth.instance.currentUser?.uid ??
                                      'patient_${booking.patientId > 0 ? booking.patientId : 500}';
                              final doctorUid =
                                  'doctor_${booking.doctorId > 0 ? booking.doctorId : 1}';

                              Navigator.pushNamed(
                                context,
                                AppRoutes.ChatScreen,
                                arguments: {
                                  'chatId': buildChatId(myUid, doctorUid),
                                  'myUid': myUid,
                                  'otherUid': doctorUid,
                                  'otherName': booking.doctorName,
                                  'otherAvatarUrl': booking.doctorImage,
                                },
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                    BlocBuilder<BookingDetailsCubit, BookingDetailsState>(
                      buildWhen: (p, c) => p.isDeleting != c.isDeleting,
                      builder: (context, s) => BookingDetailsActions(
                        enabled: booking.canModify,
                        isDeleting: s.isDeleting,
                        onEdit: () async {
                          final slot = booking.firstSlot;
                          if (slot == null) return;

                          final edited = await Navigator.pushNamed(
                            context,
                            AppRoutes.DoctorDetailsScreen,
                            arguments: DoctorDetailsArgs.edit(
                              doctorId: booking.doctorId,
                              appointmentId: booking.id,
                              currentSlot: slot,
                              currentBookingType: BookingType.fromValue(
                                booking.bookingType,
                              ),
                            ),
                          );

                          if (edited == true && context.mounted) {
                            Navigator.pop(context, true);
                          }
                        },
                        onDelete: () => _confirmDelete(context),
                      ),
                    ),
                  ],
                );
            }
          },
        ),
      ),
    );
  }
}

class _DoctorBookingDetails extends StatefulWidget {
  final BookingModel appointment;

  const _DoctorBookingDetails({required this.appointment});

  @override
  State<_DoctorBookingDetails> createState() => _DoctorBookingDetailsState();
}

class _DoctorBookingDetailsState extends State<_DoctorBookingDetails> {
  bool _busy = false;

  Future<void> _onSessionTap() async {
    final status = widget.appointment.displayStatus;
    // فيه سيشن تانية مفتوحة: هيظهر التنبيه ونفضل في الشاشة
    final blocked = status == AppointmentStatus.startingSoon &&
        context.read<PatientsBookingCubit>().hasActiveConsultation;

    setState(() => _busy = true);
    await handleDoctorConsultationTap(context, widget.appointment);
    if (!mounted) return;
    setState(() => _busy = false);
    if (!blocked) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final booking = widget.appointment;
    final status = booking.displayStatus;
    final isInProgress = status == AppointmentStatus.inProgress;
    final isStartingSoon = status == AppointmentStatus.startingSoon;

    return CustomBackGround(
      isScrollable: false,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          context.tr('bookingDetails'),
          style: AppTextStyles.font16W700black1A(),
        ),
      ),
      child: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                BookingDetailsCard(
                  booking: booking.copyWith(
                    doctorName: booking.patientName,
                    doctorImage: booking.patientImage,
                    specialty: ""
                  ),
                ),
                const SizedBox(height: 12),
                ContactActionsRow(
                  onChat: () {
                    final myUid = FirebaseAuth.instance.currentUser?.uid ??
                        'doctor_${booking.doctorId > 0 ? booking.doctorId : 1}';
                    final patientUid = 'patient_${booking.patientId}';

                    Navigator.pushNamed(
                      context,
                      AppRoutes.ChatScreen,
                      arguments: {
                        'chatId': buildChatId(myUid, patientUid),
                        'myUid': myUid,
                        'otherUid': patientUid,
                        'otherName': booking.patientName,
                        'otherAvatarUrl': booking.patientImage,
                      },
                    );
                  },
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: CustomButton(
              text: isInProgress
                  ? context.tr('endSession')
                  : context.tr('startConsultation'),
              width: double.infinity,
              height: 52,
              color: isInProgress
                  ? ColorManager.red
                  : (isStartingSoon ? ColorManager.primary : null),
              onPressed: !_busy && (isInProgress || isStartingSoon)
                  ? _onSessionTap
                  : null,
            ),
          ),
        ],
      ),
    );
  }
}

Future<bool?> showDeleteBookingSheet(BuildContext context) {
  return showCustomBottomSheet<bool>(
    context: context,
    imageBackground: BookingActionButton.danger.withValues(alpha: 0.12),
    image: const Icon(
      Icons.delete_outline,
      size: 26,
      color: BookingActionButton.danger,
    ),
    title: context.tr('deleteBooking'),
    description: context.tr('deleteBookingMessage'),
    child: Row(
      children: [
        Expanded(
          child: BookingActionButton(
            text: context.tr('confirmDelete'),
            background: BookingActionButton.danger,
            foreground: ColorManager.whiteFF,
            onPressed: () => Navigator.pop(context, true),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: BookingActionButton(
            text: context.tr('cancel'),
            background: ColorManager.whiteFF,
            foreground: Colors.black87,
            onPressed: () => Navigator.pop(context, false),
          ),
        ),
      ],
    ),
  );
}
