import 'package:english_word_app/screens/settings/settings_screen.dart';
import 'package:flutter/material.dart';
import 'package:english_word_app/core/exceptions.dart';
import 'package:english_word_app/core/page_transitions.dart';
import 'package:english_word_app/database/database_helper.dart';
import 'package:english_word_app/features/word_chain/data/word_chain_service.dart';
import 'package:english_word_app/features/word_chain/screens/story_result_screen.dart';

class WordSelectionScreen extends StatefulWidget {
  final int userId;
  const WordSelectionScreen({super.key, required this.userId});

  @override
  State<WordSelectionScreen> createState() => _WordSelectionScreenState();
}

class _WordSelectionScreenState extends State<WordSelectionScreen> {
  List<Map<String, dynamic>> _words = [];
  final Set<int> _selectedIds = {};
  String _displayMode = 'EN+TR';
  bool _isLoading = true;
  bool _isGenerating = false;

  @override
  void initState() {
    super.initState();
    _loadWords();
  }

  Future<void> _loadWords() async {
    final words = await DatabaseHelper.instance.getAllWordsByUser(widget.userId);
    setState(() {
      _words = words;
      _isLoading = false;
    });
  }

  Future<void> _generateStory() async {
    setState(() => _isGenerating = true);

    // await'ten önce yakala — async gap'ten sonra context güvensiz
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);

    final selectedWords = _words
        .where((w) => _selectedIds.contains(w['WordID'] as int))
        .toList();
    final wordIds = selectedWords.map((w) => w['WordID'] as int).toList();
    final wordNames = selectedWords.map((w) => w['EngWordName'] as String).toList();

    try {
      final story = await WordChainService().generate(
        wordIds: wordIds,
        wordNames: wordNames,
        displayMode: _displayMode,
      );

      if (story == null) {
        messenger.showSnackBar(
          const SnackBar(content: Text('Hikaye oluşturulamadı, tekrar deneyin')),
        );
        return;
      }

      navigator.push(
        SlideFadePageRoute(page: StoryResultScreen(story: story)),
      );

    } on GeminiException catch (e) {
      debugPrint('[WordSelection] GeminiException: ${e.message}');
      final String msg;
      if (e.message.contains('quota') || e.message.contains('RESOURCE_EXHAUSTED')) {
        msg = 'API kotası aşıldı, birkaç dakika bekleyip tekrar deneyin';
      } else {
        final detail = e.message.length > 120 ? '${e.message.substring(0, 120)}…' : e.message;
        msg = 'Hata: $detail';
      }
      messenger.showSnackBar(SnackBar(
        content: Text(msg),
        duration: const Duration(seconds: 8),
      ));
    } on ImageDownloadException catch (_) {
      messenger.showSnackBar(
        const SnackBar(content: Text('Görsel indirilemedi ama hikaye kaydedildi')),
      );
    } on NetworkException catch (_) {
      messenger.showSnackBar(
        const SnackBar(content: Text('İnternet bağlantınızı kontrol edin')),
      );
    } on TimeoutAppException catch (_) {
      messenger.showSnackBar(
        const SnackBar(content: Text('İstek zaman aşımına uğradı')),
      );
    } catch (e, st) {
      debugPrint('[WordSelection] Beklenmeyen hata: ${e.runtimeType}: $e');
      debugPrint('[WordSelection] Stack: $st');
      messenger.showSnackBar(
        SnackBar(
          content: Text('Beklenmeyen hata: ${e.runtimeType}'),
          duration: const Duration(seconds: 6),
        ),
      );
    } finally {
      if (mounted) setState(() => _isGenerating = false);
    }
  }

  Widget _buildGenerateButton() {
    final canGenerate = !_isGenerating &&
        _selectedIds.length >= 3 &&
        _selectedIds.length <= 7;
    final child = _isGenerating
        ? const SizedBox(
            height: 20,
            width: 20,
            child: CircularProgressIndicator(strokeWidth: 2),
          )
        : const Text('Hikaye Oluştur');
    return ElevatedButton(
      onPressed: canGenerate ? _generateStory : null,
      child: child,
    );
  }

  Widget _buildWordCard(int index) {
    final word = _words[index];
    final id = word['WordID'] as int;
    final isSelected = _selectedIds.contains(id);
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    String title;
    String? subtitle;
    switch (_displayMode) {
      case 'EN':
        title = word['EngWordName'] as String;
        subtitle = null;
      case 'TR':
        title = word['TurWordName'] as String;
        subtitle = null;
      default:
        title = word['EngWordName'] as String;
        subtitle = word['TurWordName'] as String;
    }

    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: isSelected ? cs.primaryContainer : cs.surface,
        foregroundColor:
            isSelected ? cs.onPrimaryContainer : cs.onSurface,
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: isSelected
              ? BorderSide.none
              : BorderSide(color: cs.outline),
        ),
        elevation: isSelected ? 2 : 0,
      ),
      onPressed: () => setState(() {
        if (isSelected) {
          _selectedIds.remove(id);
        } else {
          _selectedIds.add(id);
        }
      }),
      child: Row(
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: tt.bodyMedium
                      ?.copyWith(fontWeight: FontWeight.w600),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: tt.bodySmall,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ],
            ),
          ),
          if (isSelected) ...[
            const SizedBox(width: 4),
            Icon(Icons.check_circle, size: 16,
                color: cs.onPrimaryContainer),
          ],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final count = _selectedIds.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Kelime Seç'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => Navigator.push(
              context,
              SlideFadePageRoute(page: SettingsScreen(userId: widget.userId)),
            ),
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Row(
                    children: [
                      DropdownButton<String>(
                        value: _displayMode,
                        onChanged: (val) =>
                            setState(() => _displayMode = val!),
                        items: ['EN', 'TR', 'EN+TR']
                            .map((m) => DropdownMenuItem(
                                value: m, child: Text(m)))
                            .toList(),
                      ),
                      const Spacer(),
                      Text(
                        '$count / 7 seçildi',
                        style: tt.bodySmall?.copyWith(
                          color: (count >= 3 && count <= 7)
                              ? cs.primary
                              : cs.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: GridView.builder(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 4),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 8,
                      crossAxisSpacing: 8,
                      childAspectRatio: 2.6,
                    ),
                    itemCount: _words.length,
                    itemBuilder: (_, index) => _buildWordCard(index),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: SizedBox(
                    width: double.infinity,
                    child: _buildGenerateButton(),
                  ),
                ),
              ],
            ),
    );
  }
}
