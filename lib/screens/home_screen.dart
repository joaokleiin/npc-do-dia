import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:share_plus/share_plus.dart';
import '../data/missions_data.dart';
import '../models/mission.dart';
import '../services/storage_service.dart';
import '../services/oracle_service.dart';
import '../utils/level_helper.dart';
import 'history_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Mission? todayMission;
  bool isCompleted = false;
  int totalXP = 0;
  String playerName = '';
  String oracleAdvice = '';

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final savedId = await StorageService.getTodayMissionId();
    final completed = await StorageService.isCompletedToday();
    final xp = await StorageService.getXP();
    final name = await StorageService.getPlayerName();
    final advice = await OracleService.getAdvice();

    Mission mission;
    if (savedId == null) {
      allMissions.shuffle();
      mission = allMissions.first;
      await StorageService.saveTodayMission(mission.id);
    } else {
      mission = allMissions.firstWhere((m) => m.id == savedId);
    }

    setState(() {
      todayMission = mission;
      isCompleted = completed;
      totalXP = xp;
      playerName = name ?? 'Aventureiro';
      oracleAdvice = advice;
    });
  }

  Future<void> _completeMission() async {
    if (todayMission == null || isCompleted) return;

    final newXP = totalXP + todayMission!.xp;
    await StorageService.setCompletedToday(true);
    await StorageService.saveXP(newXP);
    await StorageService.addToHistory(todayMission!);

    setState(() {
      isCompleted = true;
      totalXP = newXP;
    });

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '+${todayMission!.xp} XP conquistados!',
          style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFFFFD700),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final level = LevelHelper.getLevel(totalXP);
    final levelIcon = LevelHelper.getLevelIcon(totalXP);
    final nextXP = LevelHelper.getNextLevelXP(totalXP);
    final progress = totalXP >= 300 ? 1.0 : totalXP / nextXP;

    return Scaffold(
      backgroundColor: const Color(0xFF1A1A2E),
      appBar: AppBar(
        backgroundColor: const Color(0xFF16213E),
        title: Text(
          'NPC do Dia',
          style: GoogleFonts.cinzelDecorative(
            color: const Color(0xFFFFD700),
            fontSize: 22,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Row(
              children: [
                const Icon(Icons.star, color: Color(0xFFFFD700), size: 20),
                const SizedBox(width: 4),
                Text(
                  '$totalXP XP',
                  style: GoogleFonts.cinzel(
                    color: const Color(0xFFFFD700),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: todayMission == null
          ? const Center(child: CircularProgressIndicator(color: Color(0xFFFFD700)))
          : SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Card do jogador
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF16213E),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFFFD700).withOpacity(0.3)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(levelIcon, style: const TextStyle(fontSize: 24)),
                            const SizedBox(width: 10),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  playerName,
                                  style: GoogleFonts.cinzel(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  level,
                                  style: GoogleFonts.lato(
                                    color: const Color(0xFFFFD700),
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: LinearProgressIndicator(
                            value: progress,
                            backgroundColor: Colors.white12,
                            color: const Color(0xFFFFD700),
                            minHeight: 6,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          totalXP >= 300
                              ? 'Nível máximo atingido!'
                              : '$totalXP / $nextXP XP para o próximo nível',
                          style: GoogleFonts.lato(color: Colors.white38, fontSize: 11),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'MISSÃO DE HOJE',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.cinzel(
                      color: const Color(0xFFFFD700),
                      fontSize: 13,
                      letterSpacing: 4,
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Card da missão
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: const Color(0xFF16213E),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: const Color(0xFFFFD700), width: 1.5),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: LevelHelper.getCategoryColor(todayMission!.category).withOpacity(0.15),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: LevelHelper.getCategoryColor(todayMission!.category).withOpacity(0.7),
                                ),
                              ),
                              child: Text(
                                todayMission!.category,
                                style: GoogleFonts.cinzel(
                                  color: LevelHelper.getCategoryColor(todayMission!.category),
                                  fontSize: 11,
                                ),
                              ),
                            ),
                            Text(
                              '+${todayMission!.xp} XP',
                              style: GoogleFonts.cinzel(
                                color: const Color(0xFFFFD700),
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        Text(
                          todayMission!.title,
                          style: GoogleFonts.cinzel(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          todayMission!.description,
                          style: GoogleFonts.lato(
                            color: Colors.white70,
                            fontSize: 15,
                            height: 1.6,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Botão concluir ou status concluído
                  if (isCompleted)
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.green.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.green.withOpacity(0.5)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.check_circle, color: Colors.green),
                          const SizedBox(width: 8),
                          Text(
                            'Missão concluída! Volte amanhã.',
                            style: GoogleFonts.lato(
                              color: Colors.green,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    ElevatedButton(
                      onPressed: _completeMission,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFFD700),
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: Text(
                        'MISSÃO CONCLUÍDA',
                        style: GoogleFonts.cinzel(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                          letterSpacing: 2,
                        ),
                      ),
                    ),
                  const SizedBox(height: 16),
                  // Card do Oráculo
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF16213E),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.purple.withOpacity(0.5)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Text('🔮', style: TextStyle(fontSize: 16)),
                            const SizedBox(width: 8),
                            Text(
                              'ORÁCULO DO DIA',
                              style: GoogleFonts.cinzel(
                                color: Colors.purple[200],
                                fontSize: 11,
                                letterSpacing: 2,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          oracleAdvice.isEmpty ? 'Consultando o oráculo...' : '"$oracleAdvice"',
                          style: GoogleFonts.lato(
                            color: Colors.white60,
                            fontSize: 13,
                            fontStyle: FontStyle.italic,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Botão compartilhar
                  OutlinedButton.icon(
                    onPressed: () {
                      Share.share(
                        '🎮 Minha missão do NPC do Dia:\n\n"${todayMission!.title}"\n\n${todayMission!.description}\n\nVale ${todayMission!.xp} XP!',
                      );
                    },
                    icon: const Icon(Icons.share, color: Color(0xFFFFD700)),
                    label: Text(
                      'Compartilhar missão',
                      style: GoogleFonts.lato(color: const Color(0xFFFFD700)),
                    ),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFFFFD700)),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                  const SizedBox(height: 8),
                  // Botão histórico
                  TextButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const HistoryScreen()),
                      );
                    },
                    icon: const Icon(Icons.history, color: Color(0xFFFFD700)),
                    label: Text(
                      'Ver histórico',
                      style: GoogleFonts.lato(color: const Color(0xFFFFD700)),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
    );
  }
}