import 'package:akel_saleem/utils/custom_widgets/custom_button.dart';
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class BookingDetailsActions extends StatelessWidget {
  final bool enabled;
  final bool isDeleting;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const BookingDetailsActions({
    super.key,
    required this.enabled,
    required this.isDeleting,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: Row(
        children: [
          Expanded(
            child: CustomButton(
              color: ColorManager.whiteFF,

              onPressed: enabled && !isDeleting ? onEdit : null,
              child: Center(
                child: Row(children: [
                  Icon( Icons.edit_outlined,size: 16,color: ColorManager.primary),
                  const SizedBox(width: 12),
                  Text(context.tr('editBooking'),style: AppTextStyles.font14W800whiteFF(fontSize: 16,color: ColorManager.primary),)
                ],),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: CustomButton(
              color: ColorManager.red,

              onPressed: enabled ? onDelete : null,
              child: Center(
                child: Row(children: [
                  Icon( Icons.delete_outline,color: ColorManager.whiteFF,size: 20,),
                  const SizedBox(width: 12),
                  Text( context.tr('deleteBooking'),style: AppTextStyles.font14W800whiteFF(fontSize: 16),overflow:TextOverflow.ellipsis ,)
                ],),
              ),
            ),
          ),

        ],
      ),
    );
  }
}