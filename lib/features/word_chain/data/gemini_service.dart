import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:http/http.dart' as http;

import 'package:english_word_app/core/app_config.dart';
import 'package:english_word_app/core/exceptions.dart';

class GeminiService {
  static const _model = 'llama-3.3-70b-versatile';
  static const _endpoint = 'https://api.groq.com/openai/v1/chat/completions';

  Future<Map<String, String?>?> generateStory(
    List<String> words,
    String displayMode, {
    bool? demoMode,
  }) async {
    final useDemo = demoMode ?? AppConfig.isDemoMode;

    if (useDemo) {
      try {
        final jsonStr =
            await rootBundle.loadString('assets/demo/demo_story.json');
        final data = jsonDecode(jsonStr) as Map<String, dynamic>;
        return {
          'english_story': data['english_story'] as String?,
          'turkish_story': data['turkish_story'] as String?,
          'image_prompt': data['image_prompt'] as String?,
        };
      } catch (_) {
        throw const GeminiException('Demo içerik yüklenemedi');
      }
    }

    final apiKey = AppConfig.groqApiKey;
    if (apiKey.isEmpty) {
      throw const GeminiException('GROQ_API_KEY .env dosyasında tanımlı değil');
    }
    debugPrint('[StoryService] $_model | Key: ${apiKey.substring(0, 8)}...');

    final requestBody = jsonEncode({
      'model': _model,
      'messages': [
        {
          'role': 'user',
          'content': _buildPrompt(words, displayMode),
        }
      ],
      'max_tokens': 900,
      'temperature': 0.7,
    });

    http.Response httpResponse;
    try {
      httpResponse = await _postWithRetry(requestBody, apiKey);
    } on TimeoutAppException {
      rethrow;
    } on NetworkException {
      rethrow;
    } on GeminiException {
      rethrow;
    }

    debugPrint('[StoryService] HTTP Status: ${httpResponse.statusCode}');

    if (httpResponse.statusCode != 200) {
      debugPrint('[StoryService] Hata yanıtı: ${httpResponse.body}');
      throw GeminiException('HTTP ${httpResponse.statusCode}: ${httpResponse.body}');
    }

    late final Map<String, dynamic> responseJson;
    try {
      responseJson = jsonDecode(httpResponse.body) as Map<String, dynamic>;
    } catch (e) {
      throw GeminiException('API yanıtı parse edilemedi: $e');
    }

    final text = responseJson['choices']?[0]?['message']?['content'] as String?;

    if (text == null || text.isEmpty) {
      debugPrint('[StoryService] Boş yanıt: ${httpResponse.body}');
      throw const GeminiException('Boş yanıt alındı');
    }

    debugPrint('[StoryService] Ham yanıt (ilk 200 kr): ${text.length > 200 ? text.substring(0, 200) : text}');

    try {
      String cleaned = text.trim();
      if (cleaned.startsWith('```')) {
        cleaned = cleaned
            .replaceAll(RegExp(r'^```[a-zA-Z]*\n?'), '')
            .replaceAll(RegExp(r'\n?```$'), '')
            .trim();
      }
      final json = jsonDecode(cleaned) as Map<String, dynamic>;
      return {
        'english_story': json['english_story'] as String?,
        'turkish_story': json['turkish_story'] as String?,
        'image_prompt': json['image_prompt'] as String?,
      };
    } on FormatException catch (e) {
      debugPrint('[StoryService] JSON parse hatası: $e');
      debugPrint('[StoryService] Ham metin: $text');
      throw GeminiException('Geçersiz yanıt formatı: $e');
    }
  }

  Future<http.Response> _postWithRetry(String body, String apiKey) async {
    const timeout = Duration(seconds: 45);
    final url = Uri.parse(_endpoint);

    for (int attempt = 1; attempt <= 2; attempt++) {
      try {
        debugPrint('[StoryService] İstek gönderiliyor (deneme $attempt/2)...');
        return await http
            .post(
              url,
              headers: {
                'Content-Type': 'application/json',
                'Authorization': 'Bearer $apiKey',
              },
              body: body,
            )
            .timeout(timeout);
      } on TimeoutException {
        debugPrint('[StoryService] Deneme $attempt timeout');
        if (attempt == 2) throw const TimeoutAppException('İstek zaman aşımına uğradı');
      } on SocketException catch (e) {
        debugPrint('[StoryService] SocketException: $e');
        throw NetworkException('Ağ bağlantısı hatası: $e');
      } catch (e, st) {
        debugPrint('[StoryService] HATA TÜRÜ : ${e.runtimeType}');
        debugPrint('[StoryService] HATA DETAY: $e');
        debugPrint('[StoryService] STACK     : $st');
        throw GeminiException('${e.runtimeType}: $e');
      }
    }
    throw const TimeoutAppException('İstek zaman aşımına uğradı');
  }

  String _buildPrompt(List<String> words, String displayMode) {
    final wordList = words.join(', ');
    final needsTurkish = displayMode == 'TR' || displayMode == 'EN+TR';

    return '''
You are a creative writing assistant for English learners. Respond ONLY with valid JSON — no markdown, no extra text.

Write an engaging English story (80-100 words) using these words: $wordList

Rules:
- Use each target word EXACTLY ONCE — never repeat a target word
- Give the main character a name and a clear setting
- Mix short and long sentences; include one moment of tension or surprise
- B1 vocabulary level — natural, not childish
- Bold each target word once: **word** (if a suffix is added, bold only the base: **walk**ed)

${needsTurkish ? 'turkish_story: fluent Turkish translation, same tone (do NOT bold anything in Turkish)' : 'turkish_story: null'}
image_prompt: one vivid scene, max 12 words, plain text, end with "digital illustration"

Respond with ONLY this JSON:
{"english_story":"...","turkish_story":${needsTurkish ? '"..."' : 'null'},"image_prompt":"..."}''';
  }
}
