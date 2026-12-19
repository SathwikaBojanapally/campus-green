import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:serverpod/serverpod.dart';

class AiEndpoint extends Endpoint {
  Future<String> classifyWaste(Session session, String base64Image) async {
    final key = session.server.passwords['geminiApiKey'] ??
                Platform.environment['GEMINI_API_KEY'] ?? '';
    if (key.isEmpty) {
      return jsonEncode({'available': false, 'error': 'AI not configured'});
    }

    const prompt = 'Classify this waste item into exactly one of: wet, dry, recyclable, e-waste. Reply with ONLY compact JSON: {"item":"short name","bin":"one of the four","reason":"one short sentence"}. If unsure, set bin to "dry" and reason to "AI is not sure".';

    final models = ['gemini-3.5-flash-lite', 'gemini-flash-lite-latest'];
    int modelIndex = 0;

    for (int attempt = 0; attempt < 4; attempt++) {
      try {
        String mimeType = 'image/jpeg';
        String base64Data = base64Image;
        if (base64Image.contains(';base64,')) {
          final parts = base64Image.split(';base64,');
          mimeType = parts[0].replaceAll('data:', '');
          base64Data = parts[1];
        }

        final url = Uri.parse('https://generativelanguage.googleapis.com/v1beta/models/${models[modelIndex]}:generateContent?key=$key');
        final response = await http.post(
          url,
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({
            'contents': [
              {
                'parts': [
                  {'text': prompt},
                  {
                    'inline_data': {
                      'mime_type': mimeType,
                      'data': base64Data
                    }
                  }
                ]
              }
            ],
            'generationConfig': {'temperature': 0, 'maxOutputTokens': 120}
          }),
        );

        if (response.statusCode == 404 && modelIndex < models.length - 1) {
          modelIndex++;
          continue;
        }
        if (response.statusCode == 429 || response.statusCode >= 500) {
          await Future.delayed(Duration(milliseconds: 500 * (1 << attempt)));
          continue;
        }
        if (response.statusCode != 200) {
          return jsonEncode({'available': false});
        }

        final jsonResp = jsonDecode(response.body) as Map<String, dynamic>;
        final candidates = jsonResp['candidates'] as List<dynamic>?;
        if (candidates == null || candidates.isEmpty) return jsonEncode({'available': false});

        final content = candidates[0]['content'] as Map<String, dynamic>?;
        final parts = content?['parts'] as List<dynamic>?;
        if (parts == null || parts.isEmpty) return jsonEncode({'available': false});

        final text = parts[0]['text'] as String? ?? '';
        final clean = text.replaceAll('```json', '').replaceAll('```', '').trim();
        final out = jsonDecode(clean) as Map<String, dynamic>;

        final bin = out['bin'] as String? ?? 'dry';
        if (!['wet', 'dry', 'recyclable', 'e-waste'].contains(bin)) {
          return jsonEncode({'available': false});
        }

        return jsonEncode({
          'available': true,
          'item': (out['item'] ?? 'Waste item').toString(),
          'bin': bin,
          'reason': (out['reason'] ?? '').toString(),
        });
      } catch (e) {
        if (attempt == 3) break;
      }
    }
    return jsonEncode({'available': false});
  }
}
