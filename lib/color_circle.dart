import 'package:flutter/material.dart';

class ColorCircle extends StatelessWidget {
  final Color color;
  final String hexCode;
  final int red;
  final int green;
  final int blue;
  final double diameter;
  final bool showChannelPills;

  const ColorCircle({
    super.key,
    required this.color,
    required this.hexCode,
    required this.red,
    required this.green,
    required this.blue,
    this.diameter = 230,
    this.showChannelPills = true,
  });

  @override
  Widget build(BuildContext context) {
    final textColor =
        color.computeLuminance() > 0.45 ? Colors.black87 : Colors.white;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          width: diameter,
          height: diameter,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: color.withValues(alpha: 0.55),
                blurRadius: 38,
                spreadRadius: 8,
              ),
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.18),
                blurRadius: 18,
                offset: const Offset(0, 12),
              ),
            ],
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.9),
              width: 6,
            ),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Positioned(
                top: diameter * 0.15,
                left: diameter * 0.21,
                child: Container(
                  width: diameter * 0.31,
                  height: diameter * 0.17,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.22),
                    borderRadius: BorderRadius.circular(40),
                  ),
                ),
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    hexCode,
                    style: TextStyle(
                      color: textColor,
                      fontFamily: 'monospace',
                      fontSize: diameter * 0.12,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  SizedBox(height: diameter * 0.04),
                  Text(
                    'rgb($red, $green, $blue)',
                    style: TextStyle(
                      color: textColor.withValues(alpha: 0.78),
                      fontFamily: 'monospace',
                      fontSize: diameter * 0.065,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        if (showChannelPills) ...[
          const SizedBox(height: 12),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 10,
            runSpacing: 10,
            children: [
              _ColorChannelPill(label: 'R', value: red, color: Colors.red),
              _ColorChannelPill(label: 'G', value: green, color: Colors.green),
              _ColorChannelPill(label: 'B', value: blue, color: Colors.blue),
            ],
          ),
        ],
      ],
    );
  }
}

class _ColorChannelPill extends StatelessWidget {
  final String label;
  final int value;
  final Color color;

  const _ColorChannelPill({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 74,
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withValues(alpha: 0.28)),
      ),
      child: Text(
        '$label $value',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: color.darken(),
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

extension on Color {
  Color darken() {
    final hsl = HSLColor.fromColor(this);
    return hsl.withLightness((hsl.lightness * 0.55).clamp(0.0, 1.0)).toColor();
  }
}
