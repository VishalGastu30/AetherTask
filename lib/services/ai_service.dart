import 'dart:convert';
import 'package:http/http.dart' as http;
import '../constants.dart';
import '../models/task_model.dart';
import '../models/ai_prioritization_model.dart';

class AIService {
  static const String _endpoint = 'https://api.groq.com/openai/v1/chat/completions';

  Future<AIPrioritization> analyzeAndPrioritize(List<Task> tasks) async {
    if (AppConstants.groqApiKey.isEmpty) {
      throw Exception('Groq API Key is not configured');
    }

    final now = DateTime.now();
    final taskData = tasks.map((t) {
      final daysUntilDue = t.date.difference(now).inDays;
      return {
        'title': t.title,
        'description': t.description,
        'priority': t.priority,
        'status': t.status,
        'daysUntilDue': daysUntilDue,
      };
    }).toList();

    final prompt = '''
Analyze these tasks: ${jsonEncode(taskData)}

Return ONLY a JSON object exactly matching this structure. No markdown formatting or extra text.
{
  "focusTask": { "title": "Most urgent task title", "reason": "Why I should do this right now" },
  "priorityOrder": [
    { "title": "Task title", "urgency": "critical|high|medium|low", "action": "Short action step" }
  ],
  "insight": "A one-sentence productivity insight about my workload"
}
''';

    final response = await http.post(
      Uri.parse(_endpoint),
      headers: {
        'Authorization': 'Bearer ${AppConstants.groqApiKey}',
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'model': 'llama-3.1-8b-instant',
        'messages': [
          {'role': 'system', 'content': 'You are a productivity coach AI.'},
          {'role': 'user', 'content': prompt}
        ],
        'temperature': 0.7,
      }),
    ).timeout(const Duration(seconds: 15));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final String content = data['choices'][0]['message']['content'];
      
      try {
        String jsonStr = content.trim();
        if (jsonStr.startsWith('```json')) {
          jsonStr = jsonStr.replaceAll('```json', '').replaceAll('```', '').trim();
        } else if (jsonStr.startsWith('```')) {
          jsonStr = jsonStr.replaceAll('```', '').trim();
        }
        
        final parsed = jsonDecode(jsonStr) as Map<String, dynamic>;
        return AIPrioritization.fromJson(parsed);
      } catch (e) {
        throw Exception('Failed to parse AI response: $content');
      }
    } else {
      // AI Service Error
      throw Exception('AI request failed: ${response.statusCode}');
    }
  }
}
