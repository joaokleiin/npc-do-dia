import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/mission.dart';

class StorageService {
  static const String _xpKey = 'total_xp';
  static const String _historyKey = 'mission_history';
  static const String _todayKey = 'today_mission_id';
  static const String _todayDateKey = 'today_date';
  static const String _completedTodayKey = 'completed_today';

  // Salva o XP total
  static Future<void> saveXP(int xp) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_xpKey, xp);
  }

  // Lê o XP total
  static Future<int> getXP() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_xpKey) ?? 0;
  }

  // Salva a missão do dia (id) e a data
  static Future<void> saveTodayMission(String missionId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_todayKey, missionId);
    await prefs.setString(_todayDateKey, _today());
  }

  // Lê o id da missão do dia
  static Future<String?> getTodayMissionId() async {
    final prefs = await SharedPreferences.getInstance();
    final savedDate = prefs.getString(_todayDateKey);
    if (savedDate != _today()) return null; // novo dia = nova missão
    return prefs.getString(_todayKey);
  }

  // Marca missão de hoje como concluída
  static Future<void> setCompletedToday(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_completedTodayKey, value);
  }

  // Verifica se a missão de hoje já foi concluída
  static Future<bool> isCompletedToday() async {
    final prefs = await SharedPreferences.getInstance();
    final savedDate = prefs.getString(_todayDateKey);
    if (savedDate != _today()) return false;
    return prefs.getBool(_completedTodayKey) ?? false;
  }

  // Adiciona missão ao histórico
  static Future<void> addToHistory(Mission mission) async {
    final prefs = await SharedPreferences.getInstance();
    final history = await getHistory();
    final entry = {
      ...mission.toMap(),
      'date': _today(),
    };
    history.add(entry);
    await prefs.setString(_historyKey, jsonEncode(history));
  }

  // Lê o histórico
  static Future<List<Map<String, dynamic>>> getHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_historyKey);
    if (raw == null) return [];
    final List decoded = jsonDecode(raw);
    return decoded.map((e) => Map<String, dynamic>.from(e)).toList();
  }

  // Retorna a data de hoje como string
  static String _today() {
    final now = DateTime.now();
    return '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
  }
    // Salva o nome do jogador
  static Future<void> savePlayerName(String name) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('player_name', name);
  }

  // Lê o nome do jogador
  static Future<String?> getPlayerName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('player_name');
  }
}