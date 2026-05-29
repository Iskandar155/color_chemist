import 'dart:math';

import 'package:flutter/material.dart';

import 'color_circle.dart';
import 'color_value_changer.dart';

void main() {
  runApp(const ColorMixerApp());
}

class ColorMixerApp extends StatelessWidget {
  const ColorMixerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Color Chemist',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1F7A8C)),
        scaffoldBackgroundColor: const Color(0xFFF6F7FB),
        useMaterial3: true,
      ),
      home: const ColorMixerScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ColorMixerScreen extends StatefulWidget {
  const ColorMixerScreen({super.key});

  @override
  State<ColorMixerScreen> createState() => _ColorMixerScreenState();
}

class _ColorMixerScreenState extends State<ColorMixerScreen> {
  int _red = 128;
  int _green = 128;
  int _blue = 128;

  Color get _currentColor => Color.fromRGBO(_red, _green, _blue, 1.0);

  String get _hexCode =>
      '#${_red.toRadixString(16).padLeft(2, '0').toUpperCase()}'
      '${_green.toRadixString(16).padLeft(2, '0').toUpperCase()}'
      '${_blue.toRadixString(16).padLeft(2, '0').toUpperCase()}';

  String get _contrastMessage {
    return _currentColor.computeLuminance() > 0.45
        ? 'Best with dark text'
        : 'Best with light text';
  }

  void _onRedChanged(int value) {
    setState(() {
      _red = value;
    });
  }

  void _onGreenChanged(int value) {
    setState(() {
      _green = value;
    });
  }

  void _onBlueChanged(int value) {
    setState(() {
      _blue = value;
    });
  }

  void _changeColor({required int red, required int green, required int blue}) {
    setState(() {
      _red = red;
      _green = green;
      _blue = blue;
    });
  }

  void _randomizeColor() {
    final random = Random();
    _changeColor(
      red: random.nextInt(256),
      green: random.nextInt(256),
      blue: random.nextInt(256),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Color Chemist'),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF152238),
        elevation: 0,
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 620),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Mix your own digital paint',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          color: const Color(0xFF152238),
                          fontWeight: FontWeight.w900,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Move the RGB sliders and watch the color update instantly.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: const Color(0xFF5A6475),
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  const SizedBox(height: 26),
                  Center(
                    child: ColorCircle(
                      color: _currentColor,
                      hexCode: _hexCode,
                      red: _red,
                      green: _green,
                      blue: _blue,
                    ),
                  ),
                  const SizedBox(height: 20),
                  _InfoStrip(
                    color: _currentColor,
                    hexCode: _hexCode,
                    contrastMessage: _contrastMessage,
                  ),
                  const SizedBox(height: 20),
                  ColorValueChanger(
                    label: 'Red',
                    value: _red,
                    color: Colors.red,
                    icon: Icons.local_fire_department_rounded,
                    onChanged: _onRedChanged,
                  ),
                  const SizedBox(height: 12),
                  ColorValueChanger(
                    label: 'Green',
                    value: _green,
                    color: Colors.green,
                    icon: Icons.eco_rounded,
                    onChanged: _onGreenChanged,
                  ),
                  const SizedBox(height: 12),
                  ColorValueChanger(
                    label: 'Blue',
                    value: _blue,
                    color: Colors.blue,
                    icon: Icons.water_drop_rounded,
                    onChanged: _onBlueChanged,
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: _randomizeColor,
                          icon: const Icon(Icons.auto_awesome_rounded),
                          label: const Text('Surprise me'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => _changeColor(
                            red: 128,
                            green: 128,
                            blue: 128,
                          ),
                          icon: const Icon(Icons.restart_alt_rounded),
                          label: const Text('Reset'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      _PresetSwatch(
                        label: 'Coral',
                        color: const Color(0xFFFF6B6B),
                        onTap: () =>
                            _changeColor(red: 255, green: 107, blue: 107),
                      ),
                      _PresetSwatch(
                        label: 'Mint',
                        color: const Color(0xFF4ECDC4),
                        onTap: () =>
                            _changeColor(red: 78, green: 205, blue: 196),
                      ),
                      _PresetSwatch(
                        label: 'Gold',
                        color: const Color(0xFFFFD166),
                        onTap: () =>
                            _changeColor(red: 255, green: 209, blue: 102),
                      ),
                      _PresetSwatch(
                        label: 'Ink',
                        color: const Color(0xFF1A1B41),
                        onTap: () => _changeColor(red: 26, green: 27, blue: 65),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _InfoStrip extends StatelessWidget {
  final Color color;
  final String hexCode;
  final String contrastMessage;

  const _InfoStrip({
    required this.color,
    required this.hexCode,
    required this.contrastMessage,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE4E7EE)),
      ),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.black.withValues(alpha: 0.08)),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  hexCode,
                  style: const TextStyle(
                    color: Color(0xFF152238),
                    fontFamily: 'monospace',
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  contrastMessage,
                  style: const TextStyle(
                    color: Color(0xFF5A6475),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.visibility_rounded,
            color: color.computeLuminance() > 0.45
                ? const Color(0xFF152238)
                : color,
          ),
        ],
      ),
    );
  }
}

class _PresetSwatch extends StatelessWidget {
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _PresetSwatch({
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      onPressed: onTap,
      avatar: CircleAvatar(backgroundColor: color),
      label: Text(
        label,
        style: const TextStyle(fontWeight: FontWeight.w700),
      ),
      backgroundColor: Colors.white,
      side: const BorderSide(color: Color(0xFFE4E7EE)),
    );
  }
}
