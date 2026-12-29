import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../widgets/info_shared_widgets.dart';

class FaqModel {
  final String question;
  final String answer;

  const FaqModel({required this.question, required this.answer});
}

class HelpScreen extends StatefulWidget {
  const HelpScreen({super.key});

  @override
  State<HelpScreen> createState() => _HelpScreenState();
}

class _HelpScreenState extends State<HelpScreen> {
  int _expandedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final faqs = List.generate(
      5,
      (_) => FaqModel(
        question: context.tr('faqHowToBookQ'),
        answer: context.tr('faqHowToBookA'),
      ),
    );

    return InfoPageScaffold(
      title: context.tr('profile.help'),
      body: Column(
        children: [
          for (var i = 0; i < faqs.length; i++) ...[
            FaqItem(
              faq: faqs[i],
              isExpanded: _expandedIndex == i,
              onTap: () =>
                  setState(() => _expandedIndex = _expandedIndex == i ? -1 : i),
            ),
            const SizedBox(height: 12),
          ],
        ],
      ),
    );
  }
}

class FaqItem extends StatelessWidget {
  final FaqModel faq;
  final bool isExpanded;
  final VoidCallback onTap;

  const FaqItem({
    super.key,
    required this.faq,
    required this.isExpanded,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AccentCard(
      padding: EdgeInsets.zero,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: AnimatedSize(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeInOut,
            alignment: Alignment.topCenter,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        faq.question,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: ColorManager.black1A,
                        ),
                      ),
                    ),
                    Icon(
                      isExpanded ? Icons.arrow_drop_up : Icons.arrow_drop_down,
                      color: ColorManager.primary,
                    ),
                  ],
                ),
                if (isExpanded) ...[
                  const SizedBox(height: 8),
                  Text(
                    faq.answer,
                    style: const TextStyle(
                      fontSize: 12,
                      height: 1.7,
                      color: ColorManager.black1A,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
