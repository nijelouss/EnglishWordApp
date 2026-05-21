import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:english_word_app/core/auth_background.dart';
import 'package:english_word_app/core/animated_press_button.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('AuthBackground renders with custom theme color', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.purple),
          useMaterial3: true,
        ),
        home: const Scaffold(
          body: Stack(children: [AuthBackground()]),
        ),
      ),
    );
    await tester.pump();

    expect(find.byType(AuthBackground), findsOneWidget);
  });

  testWidgets('AnimatedPressButton calls onPressed when tapped', (tester) async {
    bool pressed = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: AnimatedPressButton(
            onPressed: () => pressed = true,
            child: const Text('Tap me'),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Tap me'));
    await tester.pumpAndSettle();

    expect(pressed, isTrue);
  });

  testWidgets('AnimatedPressButton handles null onPressed safely', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: AnimatedPressButton(
            onPressed: null,
            child: Text('Tap me'),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Tap me'));
    await tester.pumpAndSettle();
    // Should not throw
  });
}
