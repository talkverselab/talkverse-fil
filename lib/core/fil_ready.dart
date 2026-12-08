/// 필리핀어로 바뀐 메뉴만 보인다 — 바탕 앱(태국어) 내용이 남은 메뉴는 숨긴다(사용자 지시 2026-12-08 「태국어만 있는 메뉴는 숨겨」).
/// 메뉴 내용을 필리핀어로 바꿀 때마다 그 열쇠를 여기에 더한다. 열쇠: sound(알파벳과 발음) · l0 · grammar · sense ·
/// dialogue · speak · opi · cliff · vocab · review · roots · loan · curriculum · story(학습 탭·옛 스토리) · course · kbd · chunk.
const filReady = <String>{'sound', 'dialogue', 'curriculum', 'cliff', 'l0', 'reading', 'grammar', 'sense'};

bool isFilReady(String key) => filReady.contains(key);
