import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart' show rootBundle;
import 'package:path_provider/path_provider.dart';

import '../models/ai_tool.dart';

class AIToolService {
  Future<String> get _localPath async {
    final directory = await getApplicationDocumentsDirectory();
    return directory.path;
  }

  Future<File> get _localFile async {
    final path = await _localPath;
    return File('$path/ai_tools.json');
  }

  Future<List<AITool>> loadAITools() async {
    try {
      final file = await _localFile;
      if (await file.exists()) {
        final contents = await file.readAsString();
        final List<dynamic> json = jsonDecode(contents);
        return json.map((item) => AITool.fromJson(item)).toList();
      } else {
        final String jsonString = await rootBundle.loadString('assets/ai_tools.json');
        final List<dynamic> json = jsonDecode(jsonString);
        await saveAITools(json.map((item) => AITool.fromJson(item)).toList());
        return json.map((item) => AITool.fromJson(item)).toList();
      }
    } catch (e) {
      return [];
    }
  }

  Future<File> saveAITools(List<AITool> tools) async {
    final file = await _localFile;
    final List<Map<String, dynamic>> json = tools.map((tool) => tool.toJson()).toList();
    return file.writeAsString(jsonEncode(json));
  }
}
