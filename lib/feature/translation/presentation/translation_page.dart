import 'package:flutter/material.dart';
import '../../../core/di/service_locator.dart';
import '../../translation/domain/usecase/translate_text.dart';

class TranslationPage extends StatefulWidget {
  const TranslationPage({super.key});

  @override
  State<TranslationPage> createState() => _TranslationPageState();
}

class _TranslationPageState extends State<TranslationPage> {
  final TextEditingController _controller = TextEditingController();
  String? translatedText = '';
  String selectedSourceLang = 'en';
  String selectedTargetLang = 'es';
  bool _isTranslating = false;

  final List<Map<String, String>> languages = [
    {'name': 'English', 'code': 'en'},
    {'name': 'Spanish', 'code': 'es'},
    {'name': 'French', 'code': 'fr'},
    {'name': 'German', 'code': 'de'},
    {'name': 'Russian', 'code': 'ru'},
    {'name': 'Italian', 'code': 'it'},
    {'name': 'Chinese', 'code': 'zh'},
    {'name': 'Japanese', 'code': 'ja'},
    {'name': 'Korean', 'code': 'ko'},
    {'name': 'Portuguese', 'code': 'pt'},
    {'name': 'Arabic', 'code': 'ar'},
    {'name': 'Turkish', 'code': 'tr'},
    {'name': 'Hindi', 'code': 'hi'},
    {'name': 'Dutch', 'code': 'nl'},
    {'name': 'Polish', 'code': 'pl'},
    {'name': 'Swedish', 'code': 'sv'},
    {'name': 'Czech', 'code': 'cs'},
    {'name': 'Ukrainian', 'code': 'uk'},
    {'name': 'Greek', 'code': 'el'},
    {'name': 'Hebrew', 'code': 'he'},
  ];

  Future<void> translateText() async {
    final text = _controller.text;
    if (text.isEmpty) return;

    setState(() => _isTranslating = true);

    try {
      final result = await sl<TranslateText>()(text, selectedSourceLang, selectedTargetLang);
      setState(() => translatedText = result.translatedText);
    } catch (e) {
      setState(() => translatedText = 'Error: ${e.toString()}');
    } finally {
      setState(() => _isTranslating = false);
    }
  }

  void _swapLanguages() {
    setState(() {
      final temp = selectedSourceLang;
      selectedSourceLang = selectedTargetLang;
      selectedTargetLang = temp;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        title: const Text('Text Translator', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.grey[850],
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Input Text Field
            Container(
              decoration: BoxDecoration(
                color: Colors.grey[800],
                borderRadius: BorderRadius.circular(12),
              ),
              child: TextField(
                controller: _controller,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: 'Enter text to translate',
                  labelStyle: TextStyle(color: Colors.grey[400]),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.all(16),
                ),
                maxLines: 4,
              ),
            ),
            const SizedBox(height: 16),

            // Language Selectors
            Container(
              decoration: BoxDecoration(
                color: Colors.grey[800],
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButton<String>(
                          value: selectedSourceLang,
                          dropdownColor: Colors.grey[800],
                          style: TextStyle(color: Colors.white),
                          underline: Container(),
                          onChanged: (String? newValue) {
                            setState(() => selectedSourceLang = newValue!);
                          },
                          items: languages.map((lang) {
                            return DropdownMenuItem<String>(
                              value: lang['code'],
                              child: Text('From: ${lang['name']!}',
                                  style: TextStyle(color: Colors.white)),
                            );
                          }).toList(),
                        ),
                      ),
                      IconButton(
                        icon: Icon(Icons.swap_horiz, color: Colors.blue[300]),
                        onPressed: _swapLanguages,
                      ),
                      Expanded(
                        child: DropdownButton<String>(
                          value: selectedTargetLang,
                          dropdownColor: Colors.grey[800],
                          style: TextStyle(color: Colors.white),
                          underline: Container(),
                          onChanged: (String? newValue) {
                            setState(() => selectedTargetLang = newValue!);
                          },
                          items: languages.map((lang) {
                            return DropdownMenuItem<String>(
                              value: lang['code'],
                              child: Text('To: ${lang['name']!}',
                                  style: TextStyle(color: Colors.white)),
                            );
                          }).toList(),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Translate Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue[700],
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: _isTranslating ? null : translateText,
                child: _isTranslating
                    ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white),
                )
                    : const Text('Translate', style: TextStyle(fontSize: 16)),
              ),
            ),
            const SizedBox(height: 24),

            // Translation Result
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey[800],
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Translation:',
                      style: TextStyle(
                          color: Colors.grey[400],
                          fontSize: 14),
                    ),
                    const SizedBox(height: 8),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Text(
                          translatedText ?? 'Translation will appear here',
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}