import 'package:akel_saleem/features/shared_features/support/view/widgets/info_shared_widgets.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:flutter/material.dart';

class InfoTextCard extends StatelessWidget {
  final String text;

  const InfoTextCard({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return AccentCard(
      child: SizedBox(
        width: double.infinity,
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 15,
            height: 1.7,
            color: ColorManager.black1A,
          ),
        ),
      ),
    );
  }
}

class SocialItem {
  final Widget icon;

  final VoidCallback? onTap;

  const SocialItem({required this.icon, this.onTap});
}