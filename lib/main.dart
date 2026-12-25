import 'package:flutter/material.dart';

import 'embed.dart';

/// 단독 앱(필리핀어유니버스) 진입점 — 초기화와 앱 위젯은 embed.dart(통합 앱과 같은 코드).
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const BootScreen()); // 기기 설정을 읽는 동안에도 빈 로고에 멈춰 보이지 않게(12-25)
  // 준비 중 오류가 나도 앱은 뜬다(외부 리뷰 12-13) — 묶여 있는 내용으로 열고 서버 확인은 다음에.
  try {
    await embedInit(standalone: true);
  } catch (e, st) {
    debugPrint('embedInit 실패: $e\n$st');
  }
  runApp(embedApp());
}
