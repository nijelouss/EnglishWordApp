import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:english_word_app/screens/auth/login_screen.dart';
import 'package:english_word_app/screens/auth/register_screen.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('LoginScreen renders without errors', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: LoginScreen()),
    );
    await tester.pump();

    expect(find.byType(LoginScreen), findsOneWidget);
    expect(find.byType(TextField), findsWidgets);
  });

  testWidgets('RegisterScreen renders without errors', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: RegisterScreen()),
    );
    await tester.pump();

    expect(find.byType(RegisterScreen), findsOneWidget);
    expect(find.byType(TextField), findsWidgets);
  });
}
