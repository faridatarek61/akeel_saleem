
import 'dart:async';

import 'package:akel_saleem/features/doctor_features/auth/register/view/screens/register_page_layout.dart';
import 'package:akel_saleem/features/doctor_features/auth/register/view/widgets/helper.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class EmailOtpPage extends StatefulWidget {
  final String email;
  final bool isLoading;
  final ValueChanged<String> onVerify;
  final VoidCallback onResend;

  const EmailOtpPage({
    super.key,
    required this.email,
    required this.isLoading,
    required this.onVerify,
    required this.onResend,
  });

  @override
  State<EmailOtpPage> createState() => _EmailOtpPageState();
}

class _EmailOtpPageState extends State<EmailOtpPage> {
  static const int _otpLength = 4;
  static const int _resendSeconds = 60;

  final _otp = TextEditingController();
  final _focus = FocusNode();
  Timer? _timer;
  int _seconds = _resendSeconds;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _otp.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _startTimer() {
    _timer?.cancel();
    setState(() => _seconds = _resendSeconds);
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) return;
      setState(() => _seconds--);
      if (_seconds <= 0) t.cancel();
    });
  }

  String get _timeText {
    final m = (_seconds ~/ 60).toString().padLeft(2, '0');
    final s = (_seconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  void _submit() {
    if (_otp.text.length < _otpLength) {
      showRegisterMessage(context, context.tr('enterFullCode'));
      return;
    }
    widget.onVerify(_otp.text);
  }

  @override
  Widget build(BuildContext context) {
    return RegisterPageLayout(
      title: context.tr('verifyEmailTitle'),
      subtitle: context.tr('verifyEmailSubtitle'),
      isLoading: widget.isLoading,
      onPressed: _submit,
      children: [
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: Text(
            widget.email,
            textDirection: TextDirection.ltr,
            style: regBold(12),
          ),
        ),
        const SizedBox(height: 24),
        GestureDetector(
          onTap: _focus.requestFocus,
          child: Directionality(

            textDirection: TextDirection.ltr,
            child: SizedBox(
              height: 56,
              child: Stack(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      _otpLength,
                          (i) => _OtpBox(
                        char: i < _otp.text.length ? _otp.text[i] : '',
                        active: i == _otp.text.length,
                      ),
                    ),
                  ),

                  Positioned.fill(
                    child: TextField(
                      controller: _otp,
                      focusNode: _focus,
                      autofocus: true,
                      keyboardType: TextInputType.number,
                      maxLength: _otpLength,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      showCursor: false,
                      enableInteractiveSelection: false,
                      style: const TextStyle(color: Colors.transparent),
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        counterText: '',
                      ),
                      onChanged: (_) => setState(() {}),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 24),
        Center(
          child: _seconds > 0
              ? Text(context.tr('resendAfter', namedArgs: {'time': _timeText}), style: regGrey(12))
              : GestureDetector(
            onTap: () {
              widget.onResend();
              _startTimer();
            },
            child: Text(
              context.tr('codeNotSentResend'),
              style: regBold(12).copyWith(color: ColorManager.primary),
            ),
          ),
        ),
      ],
    );
  }
}

class _OtpBox extends StatelessWidget {
  final String char;
  final bool active;

  const _OtpBox({required this.char, required this.active});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 56,
      height: 56,
      margin: const EdgeInsets.symmetric(horizontal: 6),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: active ? ColorManager.primary : Colors.white,
        ),
      ),
      child: Text(
        char.isEmpty ? '—' : char,
        style: char.isEmpty ? regGrey(16) : regBold(18),
      ),
    );
  }
}