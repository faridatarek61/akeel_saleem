import 'package:akel_saleem/features/shared_features/support/view/widgets/info_shared_widgets.dart';
import 'package:akel_saleem/features/shared_features/support/view/widgets/info_text_card.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:flutter/material.dart';

class ContactUsScreen extends StatelessWidget {
  const ContactUsScreen({super.key});

  static const String _desc =
      'تطبيق عقل سليم وجهتك الأولى للرعاية الصحية النفسية، تربطك بأفضل '
      'المتخصصين في مجال الصحة النفسية بطريقة سهلة وآمنة.';

  @override
  Widget build(BuildContext context) {
    return InfoPageScaffold(
      title: 'تواصل معنا',
      body: Column(
        children: [
          AccentCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'خدمة العملاء',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: ColorManager.black1A,
                  ),
                ),
                SizedBox(height: 10),
                _ContactRow(
                  icon: Icons.email_outlined,
                  label: 'البريد الإلكتروني',
                  value: 'akl.salim@gmail.com',
                ),
                _ContactRow(
                  icon: Icons.phone_outlined,
                  label: 'رقم الجوال',
                  value: '+966854789215',
                ),
                _ContactRow(
                  icon: Icons.chat_outlined,
                  label: 'الواتساب',
                  value: '+9654781254369',
                  isLast: true,
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          const InfoTextCard(text: _desc),
          const SizedBox(height: 12),
          const InfoTextCard(text: _desc),
          const SizedBox(height: 28),
          const SocialMediaSection(),
        ],
      ),
    );
  }
}

class _ContactRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final bool isLast;

  const _ContactRow({
    required this.icon,
    required this.label,
    required this.value,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : 12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(fontSize: 11, color: ColorManager.black1A),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  textDirection: TextDirection.ltr,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: ColorManager.black1A,
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFFE6E6E6)),
            ),
            child: Icon(icon, size: 18, color: ColorManager.primary),
          ),
        ],
      ),
    );
  }
}
