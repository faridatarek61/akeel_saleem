import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';

class SectionTitleCustom extends StatelessWidget {
  final String title;

  final VoidCallback? onAction;


  const SectionTitleCustom({super.key, required this.title, this.onAction});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: AppTextStyles.font16W700black1A()),
        GestureDetector(
          onTap: onAction,
          child: Text(context.tr('seeAll'),
              style:AppTextStyles.font14W800whiteFF(color: ColorManager.primary,fontSize: 15),),
        ),
      ],
    );
  }
}
