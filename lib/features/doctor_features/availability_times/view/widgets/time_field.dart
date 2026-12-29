import 'package:akel_saleem/utils/custom_widgets/custom_textField.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:flutter/material.dart';

class TimeField extends StatefulWidget {
  final String hint;
  final String lable;
  final TimeOfDay? time;
  final ValueChanged<TimeOfDay> onPicked;

  const TimeField({
    super.key,
    this.lable = '',
    required this.hint,
    required this.time,
    required this.onPicked,
  });

  @override
  State<TimeField> createState() => _TimeFieldState();
}

class _TimeFieldState extends State<TimeField> {
  final _controller = TextEditingController();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _updateText();
  }

  @override
  void didUpdateWidget(TimeField oldWidget) {
    super.didUpdateWidget(oldWidget);
    _updateText();
  }

  void _updateText() {
    _controller.text = widget.time?.format(context) ?? '';
  }

  Future<void> _pick() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: widget.time ?? const TimeOfDay(hour: 9, minute: 0),
    );
    if (picked != null && mounted) widget.onPicked(picked);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _pick,
      child: AbsorbPointer(
        child: CustomTextField(
           label: widget.lable,
          hint: widget.hint,
          controller: _controller,
          suffixIcon: const Icon(Icons.access_time_rounded,color: ColorManager.primary,),
        ),
      ),
    );
  }
}