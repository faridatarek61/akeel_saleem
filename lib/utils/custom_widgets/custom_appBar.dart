
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Widget? title;
  final List<Widget>? actions;
  final bool showBack;
  final double height;
  final Widget? leading;

  const CustomAppBar({
    super.key,
    this.title,
    this.actions,
    this.leading,
    this.showBack = true,
    this.height = 60,
  });

  @override
  Size get preferredSize => Size.fromHeight(height);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leadingWidth: 70,
      toolbarHeight: height,
      leading: leading,

      backgroundColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
      automaticallyImplyLeading: showBack,
      actions: actions,
      title: title != null
          ? DefaultTextStyle(
        style: AppTextStyles.font16W700black1A(),
        child: title!,
      )
          : null,
    );
  }
}