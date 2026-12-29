import 'dart:math' as math;

import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class ChatInputBar extends StatefulWidget {
  final ValueChanged<String> onSend;
  final bool isSending;

  const ChatInputBar({super.key, required this.onSend, this.isSending = false});

  @override
  State<ChatInputBar> createState() => _ChatInputBarState();
}

class _ChatInputBarState extends State<ChatInputBar> {
  final TextEditingController _controller = TextEditingController();

  void _handleSend() {
    final text = _controller.text.trim();
    if (text.isNotEmpty && !widget.isSending) {
      widget.onSend(text);
      _controller.clear();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(left: 16, right: 16, bottom: 20, top: 8),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
      decoration: BoxDecoration(
        color: ColorManager.whiteFF.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(35),
        border: Border.all(
          color: ColorManager.whiteFF.withValues(alpha: 0.8),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [

          InkWell(
            onTap: widget.isSending ? null : _handleSend,
            borderRadius: BorderRadius.circular(25),
            child: Container(
              width: 45,
              height: 45,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: ColorManager.primary,
                boxShadow: [
                  BoxShadow(
                    color: ColorManager.primary.withValues(alpha: 0.28),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: widget.isSending
                  ? const Center(
                child: SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      ColorManager.whiteFF,
                    ),
                  ),
                ),
              )
                  : Center(
                child: Transform.rotate(
                  angle: math.pi / 1.4,
                  child: const Icon(
                    Icons.send_rounded,
                    color: ColorManager.whiteFF,
                    size:26,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: ColorManager.whiteFF,
                borderRadius: BorderRadius.circular(28),
              ),
              child: TextField(
                controller: _controller,
                textInputAction: TextInputAction.send,
                onSubmitted: (_) => _handleSend(),
                style: const TextStyle(
                  fontSize: 14,
                  color: ColorManager.black1A,
                ),
                decoration: InputDecoration(
                  hintText: context.tr('writeMessageHint'),
                  hintStyle: const TextStyle(

                    fontSize: 14,
                    color: ColorManager.grayB3,
                  ),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}


