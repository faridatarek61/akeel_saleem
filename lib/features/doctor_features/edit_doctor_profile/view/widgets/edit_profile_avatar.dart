import 'dart:io';

import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:flutter/material.dart';

class EditProfileAvatar extends StatelessWidget {
  final String imageUrl;
  final File? pickedImage;
  final VoidCallback onEditTap;

  const EditProfileAvatar({
    super.key,
    required this.imageUrl,
    required this.pickedImage,
    required this.onEditTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 84,
      height: 84,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 80,
            height: 80,
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: ColorManager.borderColor, width: 2),
            ),
            child: ClipOval(child: _image()),
          ),
          PositionedDirectional(
            bottom: 0,
            start: 0,
            child: InkWell(
              onTap: onEditTap,
              customBorder: const CircleBorder(),
              child: Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: ColorManager.primary,
                  border: Border.all(color: ColorManager.whiteFF, width: 2),
                ),
                child: const Icon(
                  Icons.edit_outlined,
                  size: 14,
                  color: ColorManager.whiteFF,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _image() {
    if (pickedImage != null) {
      return Image.file(pickedImage!, fit: BoxFit.cover);
    }
    if (imageUrl.isNotEmpty) {
      return Image.network(
        imageUrl,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => const _Placeholder(),
      );
    }
    return const _Placeholder();
  }
}

class _Placeholder extends StatelessWidget {
  const _Placeholder();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: ColorManager.binkF8,
      child: const Icon(Icons.person, size: 36, color: ColorManager.primary),
    );
  }
}