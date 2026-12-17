import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:flutter/material.dart';

class CustomBackGround extends StatelessWidget {
  final Widget child;
  final PreferredSizeWidget? appBar;
  final bool isScrollable;
  final bool appBarTakesSpace;

  const CustomBackGround({
    super.key,
    required this.child,
    this.appBar,
    this.isScrollable = true,
    this.appBarTakesSpace = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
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
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        extendBodyBehindAppBar: !appBarTakesSpace,
        appBar: appBar,
        body: SafeArea(
          top: appBar == null || appBarTakesSpace,
          child: isScrollable ? SingleChildScrollView(child: child) : child,
        ),
      ),
    );
  }
}
