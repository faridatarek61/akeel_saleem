import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:flutter/material.dart';


Future<T?> showCustomBottomSheet<T>({
  required BuildContext context,
  required Widget image,
  required String title,
  required String description,
  required Widget child,
  Color? imageBackground,
}) {
  return showModalBottomSheet<T>(
    context: context,
    backgroundColor: Colors.transparent,
    builder: (_) => CustomBottomSheet(
      image: image,
      imageBackground: imageBackground,
      title: title,
      description: description,
      child: child,
    ),
  );
}

class CustomBottomSheet extends StatelessWidget {
  final Widget image;
  final Color? imageBackground;
  final String title;
  final String description;
  final Widget child;
  const CustomBottomSheet({
    super.key,
    required this.image,
    required this.title,
    required this.description,
    required this.child,
    this.imageBackground,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 16),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
          colors: [
            ColorManager.linear3,
            ColorManager.linear2,
            ColorManager.linear1,
          ],
        ),
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            const SizedBox(height: 16),


            Container(
              width: 56,
              height: 56,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: imageBackground,
              ),
              child: image,
            ),
            const SizedBox(height: 10),

            Text(
              title,
              textAlign: TextAlign.center,
              style: AppTextStyles.font16W700black1A(),
            ),
            const SizedBox(height: 6),


            Text(
              description,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.grey, height: 1.5),
            ),
            const SizedBox(height: 16),


            child,
          ],
        ),
      ),
    );
  }
}