import 'package:akel_saleem/features/shared_features/support/view/widgets/info_text_card.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:flutter/material.dart';



class InfoPageScaffold extends StatelessWidget {
  final String title;
  final Widget body;

  const InfoPageScaffold({super.key, required this.title, required this.body});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.white, Color(0xFFF0DCE5)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  children: [
                    InkWell(
                      onTap: () => Navigator.maybePop(context),
                      customBorder: const CircleBorder(),
                      child: Container(
                        width: 44,
                        height: 44,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.arrow_back,
                          size: 20,
                          color: ColorManager.black1A,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        title,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: ColorManager.black1A,
                        ),
                      ),
                    ),
                    const SizedBox(width: 44),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                  child: body,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// كارت أبيض بحافة بلون التطبيق من جهة البداية (يمين في العربي).
class AccentCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;

  const AccentCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(14),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: ColorManager.primary,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Container(
        margin: const EdgeInsetsDirectional.only(start: 3),
        padding: padding,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
        ),
        child: child,
      ),
    );
  }
}

/// كارت نص بسيط (زي كروت الوصف في تواصل معنا وعن التطبيق).


/// عنوان "Social Media" + صف الأيقونات.
/// الأيقونات هنا Placeholders، مرّري SocialItem بأيقونات SVG/PNG بتاعتك.
class SocialMediaSection extends StatelessWidget {
  final List<SocialItem>? items;

  const SocialMediaSection({super.key, this.items});

  static const List<SocialItem> _defaults = [
    SocialItem(icon: Icon(Icons.facebook, color: Color(0xFF1877F2),size: 27,)),
    SocialItem(icon: Icon(Icons.camera_alt_outlined, color: Color(0xFFE1306C),size: 27,)),
    SocialItem(icon: Icon(Icons.chat_bubble, color: Color(0xFFFFC107),size: 27,)),
    SocialItem(icon: Icon(Icons.close, color: Colors.black,size: 27,)),
    SocialItem(icon: Icon(Icons.music_note, color: Colors.black,size: 27,)),
  ];

  @override
  Widget build(BuildContext context) {
    final list = items ?? _defaults;

    return Column(
      children: [
        const Text(
          'Social Media',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w800,
            color: ColorManager.primary,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 10,
          children: list
              .map(
                (e) => InkWell(
              onTap: e.onTap,
              borderRadius: BorderRadius.circular(10),
              child: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: IconTheme(
                  data: const IconThemeData(size: 20),
                  child: e.icon,
                ),
              ),
            ),
          )
              .toList(),
        ),
      ],
    );
  }
}