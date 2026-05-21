import 'package:flutter_test/flutter_test.dart';
import 'package:english_word_app/game/wordle_engine.dart';

void main() {
  group('checkWordleGuess', () {
    test('all letters correct', () {
      final result = checkWordleGuess('APPLE', 'APPLE');
      expect(result, [
        LetterMatch.correct,
        LetterMatch.correct,
        LetterMatch.correct,
        LetterMatch.correct,
        LetterMatch.correct,
      ]);
    });

    test('all letters absent', () {
      final result = checkWordleGuess('ZZZZZ', 'APPLE');
      expect(result.every((m) => m == LetterMatch.absent), isTrue);
    });

    test('letters present but wrong position', () {
      final result = checkWordleGuess('PAPER', 'APPLE');
      expect(result[0], LetterMatch.present); // P present
      expect(result[1], LetterMatch.present); // A present
      expect(result[2], LetterMatch.correct);  // P correct (pos 2)
      expect(result[3], LetterMatch.present); // E present
      expect(result[4], LetterMatch.absent);   // R absent
    });

    test('duplicate letters obey frequency rule', () {
      // APPLE has two P's; PUPPY has three P's
      // First pass: P[2] == P[2] → correct, targetFreq[P] goes 2→1
      // Second pass: P[0] → present (1 left), P[3] → absent (0 left)
      final result = checkWordleGuess('PUPPY', 'APPLE');
      expect(result[0], LetterMatch.present); // P present (1 remaining)
      expect(result[1], LetterMatch.absent);  // U absent
      expect(result[2], LetterMatch.correct); // P correct
      expect(result[3], LetterMatch.absent);  // P absent (freq exhausted)
      expect(result[4], LetterMatch.absent);  // Y absent
    });

    test('single letter word', () {
      final result = checkWordleGuess('A', 'A');
      expect(result, [LetterMatch.correct]);
    });

    test('case insensitive comparison', () {
      final result = checkWordleGuess('apple', 'APPLE');
      expect(result.every((m) => m == LetterMatch.correct), isTrue);
    });

    test('no overlap at all', () {
      final result = checkWordleGuess('WORLD', 'CRANE');
      expect(result[0], LetterMatch.absent);  // W
      expect(result[1], LetterMatch.absent);  // O
      expect(result[2], LetterMatch.present); // R present in CRANE
      expect(result[3], LetterMatch.absent);  // L
      expect(result[4], LetterMatch.absent);  // D
    });
  });
}
