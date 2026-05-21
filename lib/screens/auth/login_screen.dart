import 'dart:math' show pi;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:english_word_app/database/database_helper.dart';
import 'package:english_word_app/screens/auth/register_screen.dart';
import 'package:english_word_app/screens/auth/forgot_password_screen.dart';
import 'package:english_word_app/screens/home/home_screen.dart';
import 'package:english_word_app/core/page_transitions.dart';
import 'package:english_word_app/core/animated_press_button.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _loginController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _loginController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    return Scaffold(
      appBar: AppBar(title: const Text('Giriş Yap')),
      body: Stack(
        children: [
          IgnorePointer(child: _LoginBackground(color: primary)),
          SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 48),
                Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    child: Image.asset(
                      'assets/icon/engame_icon.png',
                      width: 100,
                      height: 100,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Center(
                  child: Text(
                    'engame',
                    style: GoogleFonts.poppins(
                      fontSize: 32,
                      fontWeight: FontWeight.w800,
                      color: Theme.of(context).colorScheme.primary,
                      letterSpacing: -1.5,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Center(
                  child: Text(
                    'İngilizce öğrenmenin oyunlaşmış hali',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
                const SizedBox(height: 48),
                TextField(
                  controller: _loginController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'E-posta veya Kullanıcı Adı',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _passwordController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Şifre',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: AnimatedPressButton(
                    onPressed: () async {
                      final login = _loginController.text.trim();
                      final password = _passwordController.text;

                      if (login.isEmpty || password.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Lütfen tüm alanları doldurun')),
                        );
                        return;
                      }

                      final messenger = ScaffoldMessenger.of(context);
                      final navigator = Navigator.of(context);

                      final result = await DatabaseHelper.instance.loginUser(
                        login,
                        password,
                      );

                      if (!mounted) return;

                      if (result != null) {
                        navigator.pushReplacement(
                          SlideFadePageRoute(
                            page: HomeScreen(
                              userId: result.userId,
                              userName: result.userName,
                            ),
                          ),
                        );
                      } else {
                        messenger.showSnackBar(
                          const SnackBar(
                            content: Text('E-posta / kullanıcı adı veya şifre yanlış'),
                          ),
                        );
                      }
                    },
                    child: const Text('Giriş Yap'),
                  ),
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      SlideFadePageRoute(page: RegisterScreen()),
                    );
                  },
                  child: const Text('Hesabın yok mu? Kayıt Ol'),
                ),
                const SizedBox(height: 8),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      SlideFadePageRoute(page: const ForgotPasswordScreen()),
                    );
                  },
                  child: const Text('Şifremi Unuttum'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Decorative floating words behind the login form ─────────────────────────

class _WordSpec {
  const _WordSpec(this.word, {required this.left, required this.top, required this.angleDeg, required this.size});
  final String word;
  final double left;
  final double top;
  final double angleDeg;
  final double size;
}

class _LoginBackground extends StatelessWidget {
  const _LoginBackground({required this.color});
  final Color color;

  // Üst bant  → logo üstünde (y < 48), tüm genişliğe yayılır
  // Sol kenar → form padding'in dışında (x < 24), üstten alta
  // Sağ kenar → form padding'in dışında (x > 336), üstten alta
  // Alt bant  → form içeriği bittikten sonra (y > 590)
  static const _words = [
    // ── Üst bant ────────────────────────────────────────
    _WordSpec('A', left:  18, top:  6, angleDeg: -20, size: 40),
    _WordSpec('B', left:  88, top: 14, angleDeg:  16, size: 32),
    _WordSpec('C', left: 168, top:  4, angleDeg: -14, size: 38),
    _WordSpec('D', left: 250, top: 10, angleDeg:  18, size: 34),
    _WordSpec('E', left: 322, top:  5, angleDeg: -16, size: 40),
    // ── Sol kenar ────────────────────────────────────────
    _WordSpec('F', left:  -8, top:  60, angleDeg: -20, size: 40),
    _WordSpec('G', left:  12, top: 130, angleDeg: -14, size: 34),
    _WordSpec('H', left:  -6, top: 198, angleDeg: -18, size: 38),
    _WordSpec('I', left:  16, top: 266, angleDeg: -12, size: 32),
    _WordSpec('J', left:  -8, top: 334, angleDeg: -20, size: 40),
    _WordSpec('K', left:  10, top: 402, angleDeg: -14, size: 34),
    _WordSpec('L', left:  -5, top: 470, angleDeg: -18, size: 38),
    _WordSpec('M', left:  14, top: 538, angleDeg: -12, size: 32),
    // ── Sağ kenar ────────────────────────────────────────
    _WordSpec('N', left: 325, top:  60, angleDeg:  20, size: 38),
    _WordSpec('O', left: 336, top: 130, angleDeg:  14, size: 40),
    _WordSpec('P', left: 322, top: 198, angleDeg:  18, size: 34),
    _WordSpec('Q', left: 335, top: 266, angleDeg:  12, size: 38),
    _WordSpec('R', left: 320, top: 334, angleDeg:  20, size: 40),
    _WordSpec('S', left: 334, top: 402, angleDeg:  14, size: 34),
    _WordSpec('T', left: 321, top: 470, angleDeg:  18, size: 38),
    _WordSpec('U', left: 335, top: 538, angleDeg:  12, size: 32),
    // ── Alt bant ─────────────────────────────────────────
    _WordSpec('V', left:  15, top: 612, angleDeg: -18, size: 38),
    _WordSpec('W', left:  78, top: 625, angleDeg:  16, size: 32),
    _WordSpec('X', left: 158, top: 610, angleDeg: -14, size: 40),
    _WordSpec('Y', left: 238, top: 624, angleDeg:  18, size: 34),
    _WordSpec('Z', left: 318, top: 608, angleDeg: -16, size: 40),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Stack(
        clipBehavior: Clip.none,
        children: _words.map((spec) {
          return Positioned(
            left: spec.left,
            top: spec.top,
            child: Transform.rotate(
              angle: spec.angleDeg * pi / 180,
              child: Stack(
                children: [
                  // Dolu iç — düşük opaklık
                  Text(
                    spec.word,
                    style: TextStyle(
                      fontSize: spec.size,
                      fontWeight: FontWeight.w900,
                      fontFamily: GoogleFonts.poppins().fontFamily,
                      color: color.withValues(alpha: 0.07),
                    ),
                  ),
                  // Kalın yuvarlak kenarlık → şişik/balon efekti
                  Text(
                    spec.word,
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
    );
  }
}