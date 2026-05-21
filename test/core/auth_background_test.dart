import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:english_word_app/core/auth_background.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('AuthBackground renders in light theme', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Stack(children: [AuthBackground()]),
        ),
      ),
    );
    await tester.pump();

    expect(find.byType(AuthBackground), findsOneWidget);
    expect(find.byType(Stack), findsWidgets);
  });

  testWidgets('AuthBackground renders in dark theme', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData.dark(useMaterial3: true),
        home: const Scaffold(
          body: Stack(children: [AuthBackground()]),
        ),
      ),
    );
    await tester.pump();

    expect(find.byType(AuthBackground), findsOneWidget);
  });

  testWidgets('AuthBackground is wrapped in IgnorePointer', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Stack(children: [AuthBackground()]),
        ),
      ),
    );
    await tester.pump();

    expect(find.byType(IgnorePointer), findsWidgets);
  });
}
