import 'dart:async';
import 'package:flutter/material.dart';

class DigitalClock extends StatefulWidget {
  final bool is24HourTimeFormat;
  final TextStyle? hourMinuteDigitTextStyle;
  final TextStyle? amPmDigitTextStyle;
  final BoxDecoration? areaDecoration;
  final Curve? digitAnimationStyle;

  const DigitalClock({
    Key? key,
    this.is24HourTimeFormat = true,
    this.hourMinuteDigitTextStyle,
    this.amPmDigitTextStyle,
    this.areaDecoration,
    this.digitAnimationStyle,
  }) : super(key: key);

  @override
  State<DigitalClock> createState() => _DigitalClockState();
}

class _DigitalClockState extends State<DigitalClock> {
  late Timer _timer;
  late DateTime _currentTime;

  @override
  void initState() {
    super.initState();
    _currentTime = DateTime.now();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _currentTime = DateTime.now();
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  String _formatTime() {
    int hour = _currentTime.hour;
    int minute = _currentTime.minute;

    if (!widget.is24HourTimeFormat) {
      hour = hour % 12;
      if (hour == 0) hour = 12;
    }

    return '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';
  }

  String _getAmPm() {
    if (widget.is24HourTimeFormat) return '';
    return _currentTime.hour >= 12 ? 'PM' : 'AM';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: widget.areaDecoration,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            transitionBuilder: (Widget child, Animation<double> animation) {
              return FadeTransition(
                opacity: animation,
                child: child,
              );
            },
            child: Text(
              _formatTime(),
              key: ValueKey<String>(_formatTime()),
              style: widget.hourMinuteDigitTextStyle,
            ),
          ),
          if (!widget.is24HourTimeFormat) ...[
            const SizedBox(width: 8),
            Text(
              _getAmPm(),
              style: widget.amPmDigitTextStyle,
            ),
          ],
        ],
      ),
    );
  }
}

