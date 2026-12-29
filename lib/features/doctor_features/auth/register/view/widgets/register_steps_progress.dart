import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';


class RegisterStepsProgress extends StatelessWidget {
  final int current;
  final int total;

  const RegisterStepsProgress({
    super.key,
    required this.current,
    this.total = 5,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 13),
      child: Row(
        children: List.generate(
          total,
              (i) => Expanded(
            child: Container(
              height: 4,
              margin: const EdgeInsets.symmetric(horizontal: 3),
              decoration: BoxDecoration(
                color: i <= current
                    ? ColorManager.primary
                    : const Color(0xFFE5D3DC),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
        ),
      ),
    );
  }
}


