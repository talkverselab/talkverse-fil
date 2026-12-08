# 필리핀어앱(fil · 타갈로그어) HANDOFF

_2026-12-08 새 세션. 맥미니6 제어 세션이 사용자 지시(「타갈로그어 캄보디아어 세션 추가 … 저장소 새로 만들기 깃새로 만들기」)로 만들었고, 같은 날 라오어앱을 그대로 복제해 빌드 1 을 올렸다._

## 정해진 것 (사용자 12-08, 이 창)
- **바탕 = 라오어앱**(`talkverse-lo` 9714863 — 라오어앱은 태국어앱 f70ca16 복제본이라 **내용은 태국어 그대로**다). 추천은 인도네시아어였으나 사용자가 「라오스어」를 골랐다.
- **범위 = 소수언어**(NOTICES 12-03): 절벽 낱말 약 1,500 · 회화 150편 · L3(R3)까지 · 내용 검수에 Gemini 단계. 회화 L1 20편×8턴 · L2 30편×12턴 · L3 도메인별(12-02), 작성은 Claude 밑글 그대로 → 검수 모델 검수(12-03 밤).
- **첫 단계 = 복제 후 바로 빌드 1.**
- **앱 이름 「필리핀어유니버스」.**
- 저장소 안에 CLAUDE.md 를 만들지 않는다 — 운영 사실은 이 파일에. 다른 언어 폴더는 읽기만 한다.

## 세션·저장소
- 폴더 `~/talkverse/fil`, 저장소 `talkverselab/talkverse-fil`(**공개** — 비밀·개인 정보·전자책 본문·말뭉치/자막 이름·`~/talkverse/train/` 의 글쓴이 목록은 커밋하지 않는다), 브랜치 `main`.
- screen `rc-fil-lab`, 재시작 `~/logs/rc/start_fil_lab.sh`.
- 따라 한 절차: `~/talkverse/lo/docs/NEW_LANG_START_MEMO.md`(라오어 세션이 쓴 새 언어앱 시작 메모 — 빌드·iOS·uk 알리기·Gemini 크롬·함정).

## 앱 운영 사실
- Dart 패키지 `filipino_universe` · applicationId·번들 ID `com.talkverse.fil` · 폰 이름 「필리핀어유니버스」 · 로그인 client_id `fil`(통합 모드 `talkverse`) · 딥링크 `talkverse.fil://auth` · 저장 접두 `fil_` · 이용권 언어 `fil`, 상품 `lang_fil_*`(**스토어 미등록**).
- Zealot 앱 이름 **「필리핀어유니버스」**. **빌드 1(0.1.0+1, 커밋 d0aa87a) https://apps.talkverse.uk/OfRup/1027 (2026-12-08)** — 내용은 태국어 그대로. PC 백업 `D:\OneDrive\app project\fil\fil-latest.apk`(크기 대조함), `~/talkverse/BUILD_DONE.tsv` 에 적음. 실제 기기에서 켜 보지는 않음.
- 빌드: `flutter build apk --release --build-number=<이전+1>` → `~/bin/zealot-upload build/app/outputs/flutter-apk/app-release.apk "필리핀어유니버스" -c "<한 줄>"` → PC 백업(scp) → BUILD_DONE.tsv → flutter clean(백업 뒤에).
- **iOS: 아직 안 올림** — 빌드 1 때 다른 세션이 xcodebuild 를 쓰고 있었다(M6 은 한 번에 한 세션). 비면 `bash tools/ios_release.sh`. 첫 업로드는 앱 레코드가 없어 실패하는 것이 정상 → export 직후 사용자에게 App Store Connect 앱 레코드(이름 필리핀어유니버스 · 한국어 · 번들 ID `com.talkverse.fil` · SKU `fil`)를 부탁하고, 만들어지면 `bash tools/ios_release.sh --no-build`. 그때까지 `build/` 를 지우지 않는다.
- 서명: 키 파일 없음 → M6 debug 키 폴백(`~/.android/debug.keystore`, Doppler `ANDROID_DEBUG_KEYSTORE_B64`). 서명 키는 새로 만들지 않는다.
- 아이콘: `~/.venvs/img/bin/python ~/talkverse/branding/make_icon.py F --font /System/Library/Fonts/HelveticaNeue.ttc --index 10`(Filipino 의 F — Ñ 는 스페인어와 겹침). uk 의 ICON_SPEC 표에 fil 줄 추가를 알릴 것.
- GitHub Actions 워크플로 없음(라오어가 뺀 그대로).
- 테스트: 83개 중 81 통과. 남은 2개(`curriculum_stage_test` 서버 판 · `curriculum_width_test` 「추천으로 채우기」)는 정체성 값과 무관 — 바탕 앱 자료 쪽, 아직 원인 안 봄. analyze 의 오류는 `packages/talkverse_pitch/test` 것(바탕 앱에도 있음).

## 아직 태국어 그대로인 것
- **화면 내용 전부**: 회화·낱말·글자표·성조연습·L0 문장·언어감각·문법·말하기 시험·외래어, 글꼴(`thai_font.dart`), 사전(`thai_dict_service`), 기기 음성·음성 인식 `th-TH`, 화면 문구 속 「태국어」.
- **타갈로그어에 필요 없는 것**: 태국 글자표·성조연습·사전식 낱말 쪼개기·태국 글꼴(라틴 문자·성조 없음·띄어쓰기 있음). 이 화면들은 내용 전환 때 숨기거나 「알파벳과 발음」·접사(mag-/nag-/-um-/-in-/-an)·초점 화면으로 바꾼다 — 인도네시아어앱의 접사·어근 화면(`~/talkverse/id`)을 참고.
- **서버 주소는 태국어 자리를 읽기만 한다**: `art/th` · `art/script/th` · `api/curriculum/th` · `api/script/th`. 필리핀어 자료를 넣을 때 함께 `fil` 로 돌린다.
- 올리기 도구는 막혀 있다(태국어 서버 자료를 덮지 않게): `tools/script_publish.py`(PREFIX `script/fil` + `FIL_READY = False`), `tools/tts/pack.py`(맨 위 sys.exit), `tools/i18n/pack_content.py`(`script/fil`). `tools/tts/run_all.py`·`tools/tone_pipeline/`·`tools/review_html.py` 는 아직 th 경로. 막은 도구를 시험 삼아 돌리지 않는다.
- 화면 언어 목록(`lib/core/ui_lang.dart`): fil 을 뺐다(가르치는 말). 태국어(th) 번역 묶음이 없어 지금 한국어 + 19개 — th 묶음이 생기면 넣는다(`test/ui_lang_test.dart` 의 20 도 함께).
- `test/`·`integration_test/` 는 태국어 자료 기준.

## uk 에 알릴 것 (아직 안 보냄)
빌드 주소 · 정체성 값(위) · 아이콘 글자 F · 요청: 리뷰 / 서버의 `fil` 자리(client_id `fil`·`talkverse.fil` 딥링크 · art · script · curriculum — 운영 배포라 사용자가 uk 창에서 「배포해」 해야 열림) / ICON_SPEC·NOTICES·언어 수 / 통합 앱 포함 여부. 라오어가 받은 답으로 미루어: 이름만 바뀐 빌드는 TestFlight 내부 시험까지만이고 심사 제출 불가, 바탕 언어 내용이 보이는 메뉴는 그 전까지 숨긴다, `~/talkverse/READY/fil.md` 9칸을 채운다.

## 다음 할 일 (차례 — uk 가 라오어에 준 순서)
1. iOS 빌드 1(xcodebuild 가 비면) → 사용자에게 앱 레코드 요청 → 업로드.
2. uk 에 위 내용 한 번에 알림.
3. 내용 전환: ① 알파벳과 발음 ② L0 자주 쓰는 문장 ③ 절벽 낱말 약 1,500(말뭉치 → `~/corpus/fil/raw/`, 산출은 uz `tools/cliff/cliff_uz.py` 방식, 접사는 기본형으로 셈) ④ L1 회화(Claude 밑글 → Gemini 검수 — M4 Gemini 크롬은 다른 세션과 안 겹치는 포트, 사용자가 로그인) ⑤ 언어감각·문법 ⑥ 화면 문구의 「태국어」 ⑦ 음성은 맨 뒤.
4. 출시국 43개국(`~/talkverse/LAUNCH_COUNTRIES.md`): 필리핀은 동남아 11 에 들어 있다. 첫 출시는 한국.

## VI_STANDARD 확인(기준 vi b4c72bf)
바탕(태국어앱)이 맞춘 상태를 물려받음 — §1 L 표기 · §2 S1~S10 · §3 무료 S5 · §4 열람 기록(저장 키 `fil_`) · §5 음성은 코드 그대로. 내용이 필리핀어로 바뀔 때 §2 급 순서·§3 `curriculum` rev 를 다시 본다. §6 맞춤 회화 메뉴는 사용자 「응」 전이라 해당 없음.
