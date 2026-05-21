import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:english_word_app/database/database_helper.dart';
import 'package:english_word_app/screens/auth/register_screen.dart';
import 'package:english_word_app/screens/auth/forgot_password_screen.dart';
import 'package:english_word_app/screens/home/home_screen.dart';
import 'package:english_word_app/core/page_transitions.dart';
import 'package:english_word_app/core/animated_press_button.dart';
import 'package:english_word_app/core/auth_background.dart';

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
    return Scaffold(
      appBar: AppBar(title: const Text('Giriş Yap')),
      body: Stack(
        children: [
          const AuthBackground(),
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

