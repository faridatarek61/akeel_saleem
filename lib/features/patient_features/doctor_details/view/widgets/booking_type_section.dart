import 'package:akel_saleem/utils/custom_widgets/white_section_card.dart';
import 'package:akel_saleem/features/patient_features/my_bookings/model/booking_type.dart';
import 'package:akel_saleem/features/patient_features/doctor_details/view_model/cubit/doctor_details_cubit.dart';
import 'package:akel_saleem/features/patient_features/doctor_details/view_model/cubit/doctor_details_states.dart';
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BookingTypeSelector extends StatelessWidget {
  const BookingTypeSelector({super.key});

  String _label(BuildContext context, BookingType t) => switch (t) {
    BookingType.inPerson => context.tr('inPerson'),
    BookingType.online => context.tr('online'),
  };

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      child: BlocBuilder<DoctorDetailsCubit, DoctorDetailsState>(
        buildWhen: (p, c) =>
            p.doctor != c.doctor ||
            p.selectedBookingType != c.selectedBookingType,
        builder: (context, state) {
          final types = (state.doctor?.bookingTypes.isNotEmpty ?? false)
              ? state.doctor!.bookingTypes
              : BookingType.values;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr('bookingType'),
                style: AppTextStyles.font16W700black1A(),
              ),
              const SizedBox(height: 14),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Row(
                  children: [
                    for (var i = 0; i < types.length; i++) ...[
                      if (i > 0) const SizedBox(width: 16),
                      Expanded(
                        child: _TypeButton(
                          text: _label(context, types[i]),
                          selected: state.selectedBookingType == types[i],
                          onTap: () => context
                              .read<DoctorDetailsCubit>()
                              .selectBookingType(types[i]),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _TypeButton extends StatelessWidget {
  final String text;
  final bool selected;
  final VoidCallback onTap;
  const _TypeButton({
    required this.text,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 48,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? ColorManager.whiteFF : const Color(0xFFF1F1F5),
          borderRadius: BorderRadius.circular(30),
          border: selected ? Border.all(color: ColorManager.primary) : null,
        ),
        child: Text(
          text,
          style: TextStyle(
            color: selected ? ColorManager.primary : Colors.grey,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
