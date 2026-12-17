import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:flutter/material.dart';

class QuestionCard extends StatelessWidget {
  final int number;
  final String text;

  const QuestionCard({super.key, required this.number, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 13,
            backgroundColor: ColorManager.linear3,
            child: Center(
              child: Text('$number',
                  style: const TextStyle(fontSize: 15, color:ColorManager.primary,fontWeight: FontWeight.w800)),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 15, height: 1.6,fontWeight:FontWeight.w700,color: ColorManager.black1A ),
            ),
          ),
        ],
      ),
    );
  }
}