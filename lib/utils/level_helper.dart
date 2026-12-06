import 'package:flutter/material.dart';

class LevelHelper {
  static String getLevel(int xp) {
    if (xp >= 300) return 'Lendário';
    if (xp >= 150) return 'Guerreiro';
    if (xp >= 50) return 'Aventureiro';
    return 'Novato';
  }

  static String getLevelIcon(int xp) {
    if (xp >= 300) return '👑';
    if (xp >= 150) return '⚔️';
    if (xp >= 50) return '🛡️';
    return '🌱';
  }

  static int getNextLevelXP(int xp) {
    if (xp >= 300) return 300;
    if (xp >= 150) return 300;
    if (xp >= 50) return 150;
    return 50;
  }

  static Color getCategoryColor(String category) {
    switch (category) {
      case 'Social':
        return const Color(0xFF4FC3F7); // azul claro
      case 'Aventura':
        return const Color(0xFFFFB74D); // laranja
      case 'Desafio':
        return const Color(0xFFEF5350); // vermelho
      case 'Reflexão':
        return const Color(0xFFAB47BC); // roxo
      case 'Conhecimento':
        return const Color(0xFF66BB6A); // verde
      default:
        return const Color(0xFFFFD700); // dourado padrão
    }
  }
}