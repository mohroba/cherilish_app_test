import 'package:flutter/material.dart';

class ForegroundDetector extends StatefulWidget {
  final ValueChanged<bool> onForegroundChanged;
  final Widget child;
  const ForegroundDetector({
    super.key,
    required this.child,
    required this.onForegroundChanged,
  });

  @override
  ForegroundDetectorState createState() => ForegroundDetectorState();
}

class ForegroundDetectorState extends State<ForegroundDetector> {
  bool? _isForeground;
  bool get isForeground => _isForeground ?? false;

  @override
  Widget build(BuildContext context) {
    final isForeground = TickerMode.of(context);
    if (_isForeground != isForeground) {
      _isForeground = isForeground;
      widget.onForegroundChanged(isForeground);
    }
    return widget.child;
  }
}
