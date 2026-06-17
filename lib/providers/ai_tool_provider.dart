import 'package:flutter/material.dart';

import '../models/ai_tool.dart';
import '../services/ai_tool_service.dart';

class AIToolProvider with ChangeNotifier {
  final AIToolService _aiToolService = AIToolService();
  List<AITool> _aiTools = [];

  List<AITool> get aiTools => _aiTools;

  AIToolProvider() {
    _loadAITools();
  }

  Future<void> _loadAITools() async {
    _aiTools = await _aiToolService.loadAITools();
    notifyListeners();
  }

  Future<void> addAITool(AITool tool) async {
    _aiTools.add(tool);
    await _aiToolService.saveAITools(_aiTools);
    notifyListeners();
  }

  Future<void> updateAITool(int index, AITool tool) async {
    _aiTools[index] = tool;
    await _aiToolService.saveAITools(_aiTools);
    notifyListeners();
  }

  Future<void> deleteAITool(int index) async {
    _aiTools.removeAt(index);
    await _aiToolService.saveAITools(_aiTools);
    notifyListeners();
  }

  Future<void> toggleQuota(int index) async {
    _aiTools[index].quotaReached = !_aiTools[index].quotaReached;
    await _aiToolService.saveAITools(_aiTools);
    notifyListeners();
  }
}
