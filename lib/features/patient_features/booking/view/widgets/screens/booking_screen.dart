import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/features/patient_features/my_bookings/model/appointment_model.dart';
import 'package:akel_saleem/features/patient_features/my_bookings/model/booking_type.dart';
import 'package:akel_saleem/features/patient_features/booking/model/payment_option.dart';
import 'package:akel_saleem/features/patient_features/booking/view/widgets/booking_summery_details.dart';
import 'package:akel_saleem/features/patient_features/booking/view/widgets/consultation_reason_card.dart';
import 'package:akel_saleem/features/patient_features/booking/view/widgets/discount_card.dart';
import 'package:akel_saleem/features/patient_features/booking/view/widgets/payment_methods_card.dart';
import 'package:akel_saleem/features/patient_features/booking/view_model/cubit/booking_cubit.dart';
import 'package:akel_saleem/features/patient_features/booking/view_model/cubit/booking_states.dart';
import 'package:akel_saleem/features/patient_features/home/model/doctor_model.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_back_ground.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_button.dart';
import 'package:akel_saleem/utils/routes/app_routes.dart';
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class BookingScreen extends StatefulWidget {
  final DoctorModel doctor;
  final DateTime date;
  final AppointmentModel slot;
  final BookingType bookingType;

  const BookingScreen({
    super.key,
    required this.doctor,
    required this.date,
    required this.slot,
    required this.bookingType,
  });

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  final _reasonController = TextEditingController();
  final _couponController = TextEditingController();
  final _selectedPayment = ValueNotifier<PaymentOption?>(null);

  @override
  void dispose() {
    _reasonController.dispose();
    _couponController.dispose();
    _selectedPayment.dispose();
    super.dispose();
  }

  void _applyCoupon() {
    final code = _couponController.text.trim();
    if (code.isEmpty) return;

  }

  void _pay(BuildContext context) {
    final payment = _selectedPayment.value;
    if (payment == null) return;

    if (payment.id == 'new_card') {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.tr('addCardFirst'))),
      );
      return;
    }

    final startsAt = widget.slot.startsAt ??
        '${DateFormat('yyyy-MM-dd').format(widget.date)}T${widget.slot.startTime}:00';
    final couponCode = _couponController.text.trim();
    final reason = _reasonController.text.trim();

    context.read<BookingCubit>().booking(
          doctorId: widget.doctor.id,
          startsAt: startsAt,
          visitType: widget.bookingType.value,
          couponCode: couponCode.isEmpty ? null : couponCode,
          reason: reason.isEmpty ? null : reason,
        );
  }

  @override
  Widget build(BuildContext context) {
    final options = [
      PaymentOption(id: 'cash', label: context.tr('cash')),
      const PaymentOption(id: 'card_4242', label: 'Visa •••• 4242'),
      PaymentOption(
        id: 'new_card',
        label: context.tr('addNewCard'),
        isNewCard: true,
      ),
    ];

    return BlocProvider(
      create: (_) => getIt<BookingCubit>(),
      child: BlocConsumer<BookingCubit, BookingStates>(
        listener: (context, state) {
          if (state is BookingSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                backgroundColor: Colors.green,
                content: Text(context.tr('bookingSuccess')),
              ),
            );
            Navigator.pushNamedAndRemoveUntil(
              context,
              AppRoutes.bottomNavPatientScreen,
              (route) => false,
            );
          }

          if (state is BookingError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                backgroundColor: Colors.red,
                content: Text(state.failure.message),
              ),
            );
          }
        },
        builder: (context, bookingState) {
          final isLoading = bookingState is BookingLoading;

          return CustomBackGround(
            isScrollable: false,
            appBar: AppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              centerTitle: true,
              title: Text(
                context.tr('bookingConfirm'),
                style: AppTextStyles.font16W700black1A(),
              ),
            ),
            child: Column(
              children: [
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      BookingSummaryCard(
                        doctor: widget.doctor,
                        date: widget.date,
                        slot: widget.slot,
                        bookingType: widget.bookingType,
                      ),
                      const SizedBox(height: 12),
                      ConsultationReasonCard(
                        controller: _reasonController,
                      ),
                      const SizedBox(height: 12),
                      DiscountCodeCard(
                        controller: _couponController,
                        onApply: _applyCoupon,
                      ),
                      const SizedBox(height: 12),
                      ValueListenableBuilder<PaymentOption?>(
                        valueListenable: _selectedPayment,
                        builder: (context, selected, _) {
                          return PaymentMethodCard(
                            options: options,
                            selected: selected,
                            onChanged: (option) =>
                            _selectedPayment.value = option,
                          );
                        },
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                  child: ValueListenableBuilder<PaymentOption?>(
                    valueListenable: _selectedPayment,
                    builder: (context, selected, _) {
                      return CustomButton(
                        text: isLoading
                            ? context.tr('booking')
                            : context.tr('pay'),
                        onPressed: selected == null || isLoading
                            ? null
                            : () => _pay(context),
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
