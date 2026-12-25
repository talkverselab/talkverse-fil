import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:filipino_universe/data/account.dart';
import 'package:filipino_universe/data/entitlement.dart';
import 'package:filipino_universe/data/purchase.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('시험 권한 — 프로만으로는 안 열리고 프로+OPI · 평생 · 종합이 연다', () {
    Account.examLangs.value = const [];
    bool ex(Map<String, int> owned) {
      Purchase.owned.value = owned;
      return Entitlement.exam;
    }

    expect(ex(const {}), isFalse);
    expect([ex(const {'lang_fil_1m': 0}), ex(const {'lang_fil_3m': 0}), ex(const {'lang_fil_1y': 0})], [false, false, false]);
    expect([ex(const {'lang_fil_exam_1m': 0}), ex(const {'lang_fil_exam_3m': 0}), ex(const {'lang_fil_exam_1y': 0})], [true, true, true]);
    expect([ex(const {'lang_fil_life': 0}), ex(const {'all_1y': 0}), ex(const {'all_life': 0})], [true, true, true]);
    expect([ex(const {'lang_ja_exam_1y': 0}), ex(const {'lang_ja_life': 0})], [false, false]); // 다른 언어 것은 안 됨
    expect(ex(const {'lang_fil_exam_1m': 1}), isFalse); // 기한이 지남
    Purchase.owned.value = const {'lang_fil_exam_1m': 0};
    expect(Entitlement.premium, isTrue); // 프로+OPI 는 프로를 포함
    Purchase.owned.value = const {'lang_fil_1y': 0};
    expect([Entitlement.opiOpen(0), Entitlement.opiOpen(1)], [true, false]); // 첫 주제만 맛보기
    Account.examLangs.value = const ['fil']; // 계정 권한 응답의 exam
    expect([Entitlement.exam, Entitlement.opiOpen(16)], [true, true]);
    Account.examLangs.value = const [];
    Purchase.owned.value = const {};
  });
}
