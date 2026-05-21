import 'dart:io';
import 'package:flutter/material.dart';
import 'package:english_word_app/core/page_transitions.dart';
import 'package:english_word_app/features/word_chain/models/story.dart';
import 'package:english_word_app/features/word_chain/screens/story_history_screen.dart';

class StoryResultScreen extends StatelessWidget {
  final Story story;

  const StoryResultScreen({super.key, required this.story});

  // **kelime** → kalın TextSpan'e dönüştür
  List<TextSpan> _parseText(String text, TextStyle base) {
    final spans = <TextSpan>[];
    final bold = base.copyWith(fontWeight: FontWeight.w700);
    final regex = RegExp(r'\*\*(.*?)\*\*');
    int lastEnd = 0;
    for (final m in regex.allMatches(text)) {
      if (m.start > lastEnd) {
        spans.add(TextSpan(text: text.substring(lastEnd, m.start), style: base));
      }
      spans.add(TextSpan(text: m.group(1), style: bold));
      lastEnd = m.end;
    }
    if (lastEnd < text.length) {
      spans.add(TextSpan(text: text.substring(lastEnd), style: base));
    }
    return spans;
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Hikayen')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Görsel ──────────────────────────────────
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: story.imagePath != null
                  ? Image.file(
                      File(story.imagePath!),
                      width: double.infinity,
                      height: 200,
                      fit: BoxFit.cover,
                    )
                  : Container(
                      width: double.infinity,
                      height: 160,
                      color: cs.surfaceContainerHighest,
                      child: Icon(Icons.auto_stories,
                          size: 64, color: cs.onSurfaceVariant),
                    ),
            ),
            const SizedBox(height: 20),

            // ── İngilizce hikaye ────────────────────────
            if (story.displayMode == 'EN' || story.displayMode == 'EN+TR') ...[
              _StoryCard(
                flag: '🇬🇧',
                label: 'English',
                spans: _parseText(
                  story.contentEN,
                  tt.bodyLarge!.copyWith(color: cs.onSurface, height: 1.6),
                ),
                cs: cs,
              ),
              const SizedBox(height: 12),
            ],

            // ── Türkçe hikaye ───────────────────────────
            if ((story.displayMode == 'TR' || story.displayMode == 'EN+TR') &&
                story.contentTR != null) ...[
              _StoryCard(
                flag: '🇹🇷',
                label: 'Türkçe',
                spans: _parseText(
                  story.contentTR!,
                  tt.bodyLarge!.copyWith(color: cs.onSurface, height: 1.6),
                ),
                cs: cs,
              ),
              const SizedBox(height: 16),
            ],

            // ── Kullanılan kelimeler ─────────────────────
            Text('Kullanılan Kelimeler',
                style: tt.labelLarge?.copyWith(color: cs.onSurfaceVariant)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: story.wordList.split(', ').map((word) {
                return Chip(
                  label: Text(
                    word,
                    style: tt.labelMedium?.copyWith(
                      color: cs.onPrimaryContainer,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  backgroundColor: cs.primaryContainer,
                  side: BorderSide.none,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 4, vertical: 0),
                );
              }).toList(),
            ),
            const SizedBox(height: 24),

            // ── Butonlar ─────────────────────────────────
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.history),
                label: const Text('Geçmiş Hikayeler'),
                onPressed: () => Navigator.push(
                  context,
                  SlideFadePageRoute(page: const StoryHistoryScreen()),
                ),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: TextButton.icon(
                icon: const Icon(Icons.add),
                label: const Text('Yeni Hikaye'),
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StoryCard extends StatelessWidget {
  final String flag;
  final String label;
  final List<TextSpan> spans;
  final ColorScheme cs;

  const _StoryCard({
    required this.flag,
    required this.label,
    required this.spans,
    required this.cs,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: cs.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: cs.outlineVariant, width: 1),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              Text(flag, style: const TextStyle(fontSize: 16)),
              const SizedBox(width: 6),
              Text(label,
                  style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: cs.primary,
                      fontSize: 13)),
            ]),
            const SizedBox(height: 10),
            RichText(text: TextSpan(children: spans)),
          ],
        ),
      ),
    );
  }
}
