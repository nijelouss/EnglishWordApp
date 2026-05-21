import 'dart:math' show pi;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AuthBackground extends StatelessWidget {
  const AuthBackground({super.key});

  static const _specs = [
    // ── Üst bant ─────────────────────────────────────────
    _LetterSpec('A', left:  18, top:  6, angleDeg: -20, size: 40),
    _LetterSpec('B', left:  88, top: 14, angleDeg:  16, size: 32),
    _LetterSpec('C', left: 168, top:  4, angleDeg: -14, size: 38),
    _LetterSpec('D', left: 250, top: 10, angleDeg:  18, size: 34),
    _LetterSpec('E', left: 322, top:  5, angleDeg: -16, size: 40),
    // ── Sol kenar ─────────────────────────────────────────
    _LetterSpec('F', left:  -8, top:  60, angleDeg: -20, size: 40),
    _LetterSpec('G', left:  12, top: 130, angleDeg: -14, size: 34),
    _LetterSpec('H', left:  -6, top: 198, angleDeg: -18, size: 38),
    _LetterSpec('I', left:  16, top: 266, angleDeg: -12, size: 32),
    _LetterSpec('J', left:  -8, top: 334, angleDeg: -20, size: 40),
    _LetterSpec('K', left:  10, top: 402, angleDeg: -14, size: 34),
    _LetterSpec('L', left:  -5, top: 470, angleDeg: -18, size: 38),
    _LetterSpec('M', left:  14, top: 538, angleDeg: -12, size: 32),
    // ── Sağ kenar ─────────────────────────────────────────
    _LetterSpec('N', left: 325, top:  60, angleDeg:  20, size: 38),
    _LetterSpec('O', left: 336, top: 130, angleDeg:  14, size: 40),
    _LetterSpec('P', left: 322, top: 198, angleDeg:  18, size: 34),
    _LetterSpec('Q', left: 335, top: 266, angleDeg:  12, size: 38),
    _LetterSpec('R', left: 320, top: 334, angleDeg:  20, size: 40),
    _LetterSpec('S', left: 334, top: 402, angleDeg:  14, size: 34),
    _LetterSpec('T', left: 321, top: 470, angleDeg:  18, size: 38),
    _LetterSpec('U', left: 335, top: 538, angleDeg:  12, size: 32),
    // ── Alt bant ──────────────────────────────────────────
    _LetterSpec('V', left:  15, top: 612, angleDeg: -18, size: 38),
    _LetterSpec('W', left:  78, top: 625, angleDeg:  16, size: 32),
    _LetterSpec('X', left: 158, top: 610, angleDeg: -14, size: 40),
    _LetterSpec('Y', left: 238, top: 624, angleDeg:  18, size: 34),
    _LetterSpec('Z', left: 318, top: 608, angleDeg: -16, size: 40),
  ];

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;
    return IgnorePointer(
      child: SizedBox.expand(
        child: Stack(
          clipBehavior: Clip.none,
          children: _specs.map((spec) {
            return Positioned(
              left: spec.left,
              top: spec.top,
              child: Transform.rotate(
                angle: spec.angleDeg * pi / 180,
                child: Stack(
                  children: [
                    Text(
                      spec.letter,
                      style: TextStyle(
                        fontSize: spec.size,
                        fontWeight: FontWeight.w900,
                        fontFamily: GoogleFonts.poppins().fontFamily,
                        color: color.withValues(alpha: 0.07),
                      ),
                    ),
                    Text(
                      spec.letter,
                      style: TextStyle(
                        fontSize: spec.size,
                        fontWeight: FontWeight.w900,
                        fontFamily: GoogleFonts.poppins().fontFamily,
                        foreground: Paint()
                          ..style = PaintingStyle.stroke
                          ..strokeWidth = spec.size * 0.16
                          ..strokeJoin = StrokeJoin.round
                          ..color = color.withValues(alpha: 0.11),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

class _LetterSpec {
  const _LetterSpec(this.letter, {required this.left, required this.top, required this.angleDeg, required this.size});
  final String letter;
  final double left;
  final double top;
  final double angleDeg;
  final double size;
}
