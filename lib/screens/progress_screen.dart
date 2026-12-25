import '../widgets/achievement_section.dart';
import 'package:flutter/material.dart' hide Text;
import '../core/tr_text.dart';

import '../core/theme.dart';
import '../core/l10n.dart';

/// 학습 진행 — 달성률과 배지(`Achieve`). 기록이 바뀌면 [AchievementSection] 이 스스로 다시 그린다.
class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        backgroundColor: AppColors.cream,
        foregroundColor: AppColors.khram,
        elevation: 0,
        title: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(tr('학습 진행'), style: const TextStyle(color: AppColors.khram, fontWeight: FontWeight.w800, fontSize: 16)),
            const SizedBox(height: 2),
            const Text('Pag-unlad', style: TextStyle(color: AppColors.khramLight, fontSize: 10, letterSpacing: 2)),
          ],
        ),
        centerTitle: true,
      ),
      body: ListView(padding: const EdgeInsets.all(16), children: const [AchievementSection()]),
    );
  }
}
