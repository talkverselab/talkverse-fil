# 필리핀어앱(fil · 타갈로그어) HANDOFF

_2026-12-08 새 세션. 맥미니6 제어 세션이 사용자 지시(「타갈로그어 캄보디아어 세션 추가 … 저장소 새로 만들기 깃새로 만들기」)로 만들었고, 같은 날 라오어앱을 그대로 복제해 빌드 1 을 올렸다._

## 12-29 — 다른 앱의 나은 기능 옮김(다음 빌드부터), 서버 rev 52, 빌드 없음
- 시작 단계 하나가 실패해도 이어짐 · 스토어 확인 10초 제한 · 가격을 받은 상품만 보임 · 갱신 문구 매월·3개월마다·매년(21개 언어, km·tr 번역) · 로그인 방법 목록을 못 받으면 네 가지 모두 · 내려받기 시간 제한. 기기 확인은 안 함.

## 인계 (12-27) — 미얀마어 세션이 이어받음
사용자가 미얀마어·필리핀어·크메르어·몽골어 코드를 미얀마어 중심으로 합치기로 함. 합치기는 미얀마어 세션이 하고, 이 세션은 닫음. 스토어 앱(번들 ID·상품)은 언어마다 그대로. **합칠 때 볼 답은 [`MERGE_ANSWERS.md`](MERGE_ANSWERS.md).**

### 12-27 낮 — 인계받은 뒤
- 사용자 결정(12-27, 질문 창): **「네 벌 그대로, 나은 기능만 옮김」** — 코드를 한 벌로 합치지 않는다. 이 세션이 네 앱(my·mn·km·fil)을 맡고, 앱·번들 ID·상품·화면·저장 열쇠는 각자 그대로. 빌드는 사용자가 말할 때만. `MERGE_ANSWERS.md` 의 「한 벌로 합치기」 제안은 쓰지 않고, 앱마다 다른 점·주의점으로만 본다.
- 고친 것(다음 빌드부터): 낱말 그림은 낱말이 정확히 맞을 때만, 아이폰 올리기 성공 판정, 회화 폴더 누락 시험, 원고 목록 안전 저장, 로그인 기기 이름 th → fil. 남은 옮길 거리는 `~/talkverse/my/HANDOFF.md` 맨 위.

### 지금 상태
- 코드 c460eb1 까지 푸시됨. 서버 원고 rev 51 = 앱의 `assets/data/script_rev.json`. 커밋하지 않은 것·돌고 있는 것 없음.
- 나가 있는 앱: 안드로이드 빌드 15(https://apps.talkverse.uk/OfRup/1537), TestFlight 0.1.0 (2612251750). 둘 다 앱 코드 894e125.
- 마지막 확인: `flutter test` 78개 통과. **빌드 15 와 그 뒤 고친 것은 기기에서 켜 보지 않음. 독음·번역은 원어민 확인 없음.**

### 기다리는 일
1. **다음 빌드(사용자가 말할 때)**: 빌드 15 뒤에 고친 앱 코드가 들어감 — 5900a2e·d6db375·054a684·1353553·c32ca0c·f24c26c·79accca·d230239·3a4b059·c460eb1. 기기에서 볼 것: 첫 켜기와 내려받기 화면(「나중에」 뒤 다시 묻지 않는지), 단어 카드 뜻·읽기, 다른 화면 언어에서 회화 카드·커리큘럼 연습의 제목·메모, 덮어 설치한 뒤 옛 기록이 남는지, 안드로이드 구독 실제 결제.
2. **PC 가 켜지면**: 빌드 15 APK → `D:\OneDrive\app project\fil\`, `.work/ipa/` 의 IPA(24.9MB, git 밖) → `D:\OneDrive\app project\filipino_universe\ios\`. 옮긴 것을 확인한 뒤 맥의 IPA 를 지움. **그 전에 `.work/` 나 이 폴더를 지우지 말 것.**
3. **그림 요청 2건**(차례는 uk): `~/talkverse/READY/fil_culture_art_request_20261225.md`, `fil_tv_scene_request_20261214.md`. 넣기 전에 `art_service.dart` 의 `urlInText`·`_byRank` 를 낱말이 똑같을 때만 붙게 고침.
4. **녹음 목록 다시 내기**: 독음이 옛것(353줄), 대사가 바뀐 15줄은 녹음이 안 쓰임, 필수 회화 10편은 녹음 없음.
5. **작은 것**: iOS 시작 그림이 기본 그림, `docs/store/store_listing.md` 가 아직 「150편」(지금 160편), 로그인 기기 이름이 `th` 로 감(`account.dart` `_device`), 구독 끝나는 날을 기기에서 셈함.

### 사용자 결정이 남은 것
- 안드로이드 정식 서명 키(지금은 디버그 키), 스토어 개인정보 문구를 언어별로 둘지.
- 문화 점검 보고서의 「문화가 아닌 잘못」 목록은 아직 승인받지 않음 — 고치지 말 것.
- 라오어·크메르어·미얀마어 화면 번역을 원어민에게 볼지.

### 사용자가 정한 것 (바꾸지 말 것)
- 앱 이름 「필리핀어유니버스」. 절벽 구간은 구어 표 80·127·348·1,238(끝 2,500).
- 뺀 낱말: gago·lintik·tanga(거친 말), tae(uk 지시로 뺌). `fil_lemma_ko.tsv` 비고에 까닭이 있음 — 되살리지 말 것.
- 필수 회화 1편: 전화번호 끝자리는 말하지 않고 손가락으로 보여 줌.
- 회화 그림 자리는 새 그림이 올 때까지 동네 지도로 대신함.
- 태국어에만 있는 메뉴는 숨김. 전자책 교재의 본문·예문은 앱과 공개 저장소에 옮기지 않음.
- 물을 것은 고르는 방식으로 사용자에게 바로 묻고 알림을 보냄. 빌드는 말할 때만.

### 자주 쓰는 명령 (이 폴더에서)
```bash
flutter analyze lib test && flutter test                        # 확인
python3 tools/rd_fil.py --fill                                  # 독음 채우기(필수 회화 tv_* 는 덮지 않음)
python3 tools/cliff/to_app.py && python3 tools/rd_fil.py --fill # 단어표(data/cliff/fil_lemma_ko.tsv) → 앱
python3 tools/i18n/pack_ui.py                                   # 화면 문구(data/i18n/tr) → 앱 묶음
python3 tools/i18n/pack_content.py [--upload]                   # 뜻 번역(data/i18n/content_tr) → 서버
python3 tools/script_publish.py                                 # 서버와 다른 것 보기
python3 tools/script_publish.py --publish                       # 서버에 올리기(「빠짐」이 1 이상이면 멈추고 uk 에)
python3 ~/talkverse-uk/tools/i18n_server_diff.py fil            # 문구가 서버에 다 있는지
~/talkverse/READY/build_turn.sh fil flutter build apk --release # 안드로이드(뒤에서 돌릴 것)
~/bin/zealot-upload build/app/outputs/flutter-apk/app-release.apk "필리핀어유니버스" -c "바뀐 것 한 줄"
~/talkverse/READY/build_turn.sh fil bash tools/ios_release.sh   # TestFlight(uk 가 말할 때)
```
빌드 전에 `pubspec.yaml` 번호를 올리고(다음 16), 끝나면 `~/talkverse/BUILD_DONE.tsv` 에 한 줄, `flutter clean`. `tools/zealot_push.sh` 는 태국어 앱 것이라 쓰지 말 것.

## 지금 상태 (12-26) — 단어표 고침·거친 말 뺌(다음 빌드부터), 서버 rev 51, 빌드 없음
- **뺀 낱말 3개**(사용자 결정 「모두 빼기」): gago·lintik(목록에 있던 것), tanga(「멍청하다」, 우리가 찾은 것). `fil_lemma_ko.tsv` 비고 「욕설(뺌)」. 절벽 낱말 1,125개. 회화 대사는 그대로. bakla 는 사용자가 12-25 에 뜻을 바꾸기로 한 낱말이라 두고, buwisit(짜증)·loko·baliw 도 둠.
- **뜻 7개**: sama·ulat(「벌레」 뺌)·sakali(「한 번」 → 「혹시」)·karami(「대다수」 → 「많은 양」)·sulit(「시험」 뺌)·pari·pare(신부 → 신부(사제)). 20개 언어 뜻도 맞춤. 옛 뜻 번역은 이미 나간 빌드가 쓰니 남김.
- **읽기**: niyon 뇬 → 니욘, opinyon 오삐뇬 → 오삔욘, giyera·biyenan·filipino, h 뒤 iy 는 줄이지 않음(hiya 햐 → 히야, kolehiyo·relihiyon·enerhiya). 회화 15편의 독음도 같이. `rd_fil.py --fill` 은 손으로 다듬은 필수 회화(tv_*)를 덮지 않게 함.
- **읽기 pl·bl (WORDFIX3)**: 낱말 가운데 pl·bl 을 받침으로 적던 것을 쁠라·블라로(eroplano 에로쁠라노, publiko 뿌블리꼬, posible 뽀시블레) — 단어 카드 7개·회화 16줄·언어감각 1줄. 규칙은 `rd_fil.py`. kl 은 aklat·bulaklak 처럼 끊어 읽어 받침으로 두고 reklamo 만 레끌라모. 단어 카드는 다음 빌드부터.
- **WORDFIX4**: tae(똥) 뺌(비고 「배설물 낱말(뺌)」) → 절벽 낱말 1,124개. t·r 뒤의 iy 는 줄이지 않게(`rd_fil.py`): tiyo 띠요·tiya 띠야·tiyan 띠얀·tiyak 띠약·riyan 리얀·nariyan 나리얀, 회화 4줄(rev 51). sadya 「사자」는 그대로 둠 — dy 는 medyo 메조·radyo 라조처럼 ㅈ 소리. puwit(엉덩이)은 낮은 말이 아니라 둠.
- **회화 속 영어 낱말 읽기**: 필리핀어식으로 적히던 것(deadline 데아드리네, good 고오드)을 실제 소리로(데드라인, 굿) — 회화 323줄·언어감각 3줄, rev 50. 표는 `rd_fil.py` 의 `_EN`(새 영어 낱말은 여기에 더하고 --fill). 굳은 말(motor·normal·promo)은 그대로, 전부터 로마자로 두던 영어(flight, order 등)도 그대로. 단어 카드에는 해당 없음. 원어민 확인은 안 함.
- 「영어 뜻 비어 있음」 지적은 해당 없음 — 영어 뜻은 번역 묶음에 다 있음. ngipin·ngiti 의 「(응)」은 이 앱의 적는 법이라 둠. 낱말 화면 머리글의 옛 숫자 「1,423위」를 2,500위로 고침.
- **WORDCHECK2 마·바·아·자 확인**: 넷 다 없음 — 회화 1,941줄에 낱말 칩 0개·「새 단어」 0개, 뜻을 자르는 코드 없음, 뜻으로 찾는 화면 없음. 칩·새 단어·단어 찾기를 넣게 되면 그 문서를 다시 볼 것.
- **회화 그림 컷 나누기**: 두 줄에 한 컷 → 대사 줄을 컷 수로 고르게(`ArtService.cutNo`, 시험 `scene_cut_test`). 아직 회화 그림이 없어 지금 화면은 그대로, 다음 빌드부터.
- **그림을 넣기 전에 할 것**: `art_service.dart` 의 `urlInText`(글자 일부만 겹쳐도 붙음)와 `_byRank`(순위로 찾음)를 낱말이 똑같을 때만 붙게 고친다(NOTICES 12-26).
- **PC 가 돌아오면**: 안드로이드 빌드 15 와 `.work/ipa/filipino_universe_0.1.0_2612251750_894e125.ipa` 를 PC 에 백업한 뒤 맥의 IPA 지우기.
- **「엉뚱한 뜻」 오류 확인**(uk WORDCHECK2 2번, 서버 rev 48): 회화 💡 표현 메모 450개 가운데 185개(116편)가 그 표현이 없는 마지막 줄에 달려 있어 표현이 나오는 줄로 옮김(까닭 = `tools/newconv/to_app.py` 가 글자가 똑같을 때만 찾고 못 찾으면 마지막 줄에 달았음 → 이제 낱말로 찾고 못 찾으면 멈춤). 옛 메모 묶음의 번역은 `data/i18n/old_notes.json` 으로 남김. 발음 화면 보기 뜻 번역 11곳 고침. 회화 카드·커리큘럼 연습의 제목과 메모가 다른 화면 언어에서 한국어로 나오던 세 자리도 고침(다음 빌드부터). 시험 `test/dialogue_note_test.dart`·`test/word_table_test.dart`(20개 언어).
- **낱말 뜻을 화면 언어 20개에서 모두 확인**(1,125개씩, 영어는 이 세션이, 나머지 19개는 Opus 5.6 에이전트): 틀린 번역 207곳을 고쳐 서버에 올림(옛 값·새 값 `data/review/words_all_langs_20261226.tsv`). 서버 번역만 바뀐 것이라 깔린 앱에도 바로 통함. 한국어 뜻도 셋 고침(다음 빌드부터): kina(「~의」는 틀림, 「~에게, ~네 집에」)·metro(「미터」 더함)·andito(「여기에 있다」). 옛 열쇠는 남김. 필리핀어 화면은 보지 않음(뜻이 영어로 나옴). 원어민 확인은 없음.
- **글자가 같은 화면 문구에 가린 낱말 뜻 20개**(회사 → 「Office」, 식당 → 「Eatery」, 친구 → 「Friends」 등): 뜻을 가르지 않고, 낱말 카드가 뜻풀이 묶음을 먼저 보게 함(`showMeaning`, 다음 빌드부터). 묶음에 낱말 뜻을 모두 넣어 서버에 올림. 번역 빠진 낱말은 20개 언어에서 0개, 필리핀어 화면만 1,125개 가운데 1,102개가 필리핀어 뜻이 없어 영어로 나옴(번역하지 않음).
- **남은 것**: 녹음 목록(audio/manifest)의 독음은 옛것이라, 녹음된 줄은 앱이 그 독음을 보임(l3_wk_03 1번 줄 「오삐뇬」, 햐 로 적힌 줄들) — 녹음 목록을 다시 낼 때 같이 고칠 것. 시험 `test/word_table_test.dart`.

## 지금 상태 (12-25 밤 늦게) — 첫 실행 내려받기 「나중에」 고침(다음 빌드부터), 서버 rev 46, 빌드 없음
- **「나중에」**(uk 공지 12-25 23:00): 고르면 켤 때마다 다시 묻지 않음(`art_later_v1`, 다 받으면 지움. 그림 판이 바뀌어도 묻지 않음). 프로필 → 설정 「학습 자료 내려받기」에 남은 개수·크기가 보이고 거기서 이어 받기·멈추기, 다 받으면 줄이 없어짐. 멈추면 받던 파일도 바로 끊고, 바로 다시 눌러도 새로 받음. 못 받은 것이 있으면 개수와 「다시 받기」.
- **실제에 맞춘 표시**: 서버에 그림은 0장이고 회화 음성만 있음(남·여 판 1,800개씩). 화면이 「그림 1800장」이라고 하던 것을 「회화 음성 1800개 · 약 63MB」 꼴로 바꿈(여성판 약 56MB, 표본 150개씩 잰 평균 36·32KB). 그림이 올라가면 「그림 N장」이 저절로 붙음 — 그때 장당 크기(`ContentSync.remaining`)를 다시 잴 것.
- 새 문구 9개를 21개 묶음에 번역해 서버 **rev 46** 에 올리고 다시 받아 대조함(더하기만 함, 옛 빌드 문구는 `extra_keys.json` 에 남김). 원어민 확인은 없음. 시험 `test/sync_ask_test.dart`. **기기에서 보지 않음.**

## 지금 상태 (12-25 밤) — 켤 때 화면부터 그리게 고침(다음 빌드부터), 빌드 없음
- **켜기**(uk 공지 12-25 20:45): `embedInit` 은 기기에 있는 것만 읽고 바로 돌아옴. 서버 원고(3초까지)와 그림 목록(6초까지)은 `_startupWork` 가 시작 화면(`BootScreen`, 「Filipino」+도는 표시) 뒤에서 함께 확인 → 끝나면 내려받기 → 화면 언어 → 홈. 단독 앱은 `main` 이 준비 전에도 같은 화면을 먼저 그림. 서버가 답하지 않으면 시작 화면이 6초쯤 보인다.
- 원고가 늦게 오면 뒤에서 마저 받고, 열려 있는 회화 목록이 바뀜(전에는 `revision` 을 듣는 화면이 없었음). 화면 문구도 다시 읽음. 원고·그림 받기는 파일마다 새로 연결하지 않음.
- 덧고침(uk 공지 ④⑥⑦): 통합 앱에서만 바로 문장의 동네 지도가 대신 그린 그림으로 나오던 것(`l0_map.dart` 에 `assetPath`), 언어를 바꿀 때 한국어가 비칠 수 있던 것(`UiLang._load` 가 먼저 비우지 않음), 기기의 원고 상태를 읽는 중에 또 부르면 다 읽기 전에 돌아가던 것(`ScriptSync.init`). `Image.asset`·`rootBundle` 에 `assetPath` 가 빠지면 `store_names_test` 가 잡는다. ⑤는 앞에서 고침, ⑧은 해당 없음(가격을 기다리지 않음).
- 시험 `test/startup_test.dart`(통합 앱 길로 실제 embedInit, 답하지 않는 서버). **기기에서 재 보지 않음** — 다음 빌드에서 새로 설치해 확인.

## 지금 상태 (12-25 저녁) — 필수 회화 1편 번호 고침(서버 rev 45), 아이폰 빌드 올림
- **필수 회화 1편(사용자 결정 「끝자리를 말하지 않게」)**: 8·9번 줄과 장면 설명을 바꿈. 들리는 숫자는 10자리(맞는 것 …238, 틀린 것 …236), 마지막 한 자리는 손가락으로 보여 줌. Fable 이 쓰고 → 제미나이 검수(`data/review/tv01_20261225/`, 두 줄 모두 고침 제안. 8번은 그대로, 9번은 「Tapos… ganito na lang po.」로 다듬음 — 이 다듬은 말은 다시 검수받지 않음) → 20개 언어 번역. 서버 **rev 45**, 다시 받아 대조함. rev 44 사본 `data/newdlg/server_rev44/`(i18n 묶음은 git b42819b 와 같아 뺌). 녹음은 없음(다시 녹음할 것 없음).
- **아이폰(TestFlight) 올림**: 0.1.0 빌드 **2612251750**(12-25 17:53, 안드로이드 15 와 같은 앱 코드 894e125). 마이크·음성 인식 설명을 뺀 채로 업로드 통과. 애플 처리 뒤 TestFlight 에 뜨는지와 기기 실행은 아직 확인하지 않음. 심사 제출 없음. IPA 는 `.work/ipa/`(git 밖)에 있음 — PC 재개 뒤 `D:\OneDrive\app project\filipino_universe\ios\` 로 옮기고 지울 것. 시작 화면 그림이 기본 그림이라는 경고가 있었음(업로드에는 지장 없음).

## 지금 상태 (12-25 17:10) — 빌드 15 올림
- **빌드 15**(0.1.0+15, 앱 코드 894e125): https://apps.talkverse.uk/OfRup/1537 · 서명 키는 전과 같음(a27f9b30…). **기기에서 켜 보지 않음** — 아래 「다음 빌드에서 볼 것」을 이 빌드로 확인할 것.
- 남은 것: PC 백업(PC 재개 뒤), 그림 2건 차례(uk).
- 서버 원고 rev 44: 목록에서 태국어 파일 3개(sfp·practice_th·th_l0_sentences) 이름을 뺌. 파일은 서버에 없었음(404, 올린 기록 없음) — 지울 것 없음.

## 지금 상태 (12-25) — 문화 고침(서버 rev 42) + 태국 자료 정리, 빌드 없음
- **문화 고침(사용자 결정 12-25)**: 회화 8편의 줄 15개·제목 2개(l3_fr_05 「약속은 여섯 시」, l3_fr_12 「물이 찬 골목」)를 바꿈. 제미나이 검수(`data/review/culture_20261225/`) → 20개 언어 번역. 🍻 24편은 🤝 로, 장례 🕯️·세례 👶·새벽 미사 ⭐·물난리 🌧️ (`tools/newconv/to_app.py` `EMOJI_EP`). rev 41 사본 `data/newdlg/server_rev41/`(i18n 묶음은 git 929650c 와 같아 뺌).
- **낱말(다음 빌드부터)**: puta 뺌(`fil_lemma_ko.tsv` 비고 「욕설(뺌)」), bakla 뜻 바꿈. 절벽 낱말 1,128개.
- **태국 자료 정리(다음 빌드부터)**: 가려 두었던 태국어앱 화면·서비스·자료·글꼴 2종·쓰지 않는 패키지(drift·csv·record·speech_to_text·talkverse_pitch)를 지움. **되살릴 때는 git 34340c6 에서 꺼낸다.** 다시 들어오는지는 `test/thai_leftover_test.dart` 가 본다. 태국 글자 표시용 이름(`thai_decor.dart`, `AppColors.khram` 따위)은 코드 이름일 뿐이라 둠.
- 독음 단추는 켬·끔 둘만(성조·로마자 단계는 태국어 자료가 있어야 해서 뺌). 진행 탭은 달성률·배지만.
- **첫 실행 순서(다음 빌드부터)**: 내려받기 → 화면 언어 → 홈(`embed.dart` `firstRunHome`). 고르기 전에는 기기 언어로 짐작해 내려받기 화면을 보이고, 목록에 없는 말(필리핀어 기기 포함)은 영어. 내려받기 제목은 「그림 내려받기」→「그림을 내려받는 중」. 시험 `test/first_run_test.dart`. 번역 묶음은 서버에 아직 안 올림(다음 원고 올림 때 같이 감) — 다음 빌드 때 한국어 기기에 새로 깔아 홈까지 가는지 볼 것.
- 화면 번역: 이미 깔린 앱이 쓰는 문구는 `extra_keys.json` 에 남김. 태국 문구 89개만 뺌(깔린 앱에서는 앱 안 옛 사전으로 나온다).
- **녹음 견주기**: 녹음 글이 지금 원고와 다르면 소리도 화면 글도 원고를 따름(`audioFitsScript`). **안드로이드 구독** 바꿔 사기·이미 산 것 확인·만료일도 고침.
- **다음 빌드에서 볼 것**: iOS `pod install`(뺀 패키지), 마이크·음성 인식 설명을 Info.plist 에서 뺐으니 업로드가 통과하는지, 넓은 화면 첫 그림(동네 지도), 회화·진행·프로필 화면, 옛 앱 위에 깔았을 때 기록이 남는지, 안드로이드 구독 실제 결제.
- 그림 요청 `~/talkverse/READY/fil_culture_art_request_20261225.md`(첫 화면 새 그림, 지도의 식당 등).

## 지금 상태 (12-14) — 토크버스 필수 회화 5편, 빌드 14
- 5편 `tv_01~05`(R1, 숫자·시간·요일·돈·큰 숫자, 편당 14줄·끝줄 반전) = `assets/data/dialogues/R1/{life,friends}/` (사본 `data/newdlg/TV/`), 각 편 `"series": "토크버스 필수 회화"` · 서버 원고 rev 39(12-21 Fable 판).
- 앱: `Dialogue.series`/`essential`, `DialogueService.essentials` → 회화 첫 화면 오늘의 컷 아래 맨 위 줄 「⭐ 토크버스 필수 회화」 + 칸마다 「★ 필수」(편 id 를 코드에 두지 않음 — 서버 원고에서 series 를 달고 떼면 그대로). 주제 목록에서는 필수 편을 뺀다. 확인 시험 `integration_test/tv_shots_test.dart`, 컷 `~/talkverse/READY/shots/fil/tv_essential/`.
- **검수 못 함**: M4 제미나이 크롬(9273)이 로그아웃 상태(LOGOUT) — 쿠키 복사 금지라 진행. 사용자가 M4 `~/chrome-gemini-fil` 프로필에서 구글 로그인하면 `GEMINI_RAW=1 GEMINI_AUTO=1 GEMINI_STABLE=8 GEMINI_CDP_PORT=9273 /usr/bin/python3 tools/gemini_send.py data/newdlg/TV/gemini_prompt_20261214.md data/newdlg/TV/gemini_review_20261214.txt`(도구는 vi eadf1a5d ANS 줄로 고침). **검수 작업(보내기·답 읽기·원고 반영)은 Opus 하위 에이전트(model opus)로**(12-14 사용자 지시, NOTICES) — 본 세션·Sonnet 으로 돌리지 않는다.
- **번역 남음**(12-14 uk 공지: 사용자가 말할 때까지 20개 언어 번역 금지): 5편 제목·장면·뜻은 한국어만. 뱃지 두 문구만 vi 묶음 것을 가져옴(vi 화면 언어는 ko 앱 vi 묶음).
- **Fable 재작성 끝(12-21)**: 12-19 한도가 풀려 Fable 하위 에이전트로 5편을 처음부터 새로 씀(1 충전 번호·2 밴 출발 시간·3 에어컨 수리 요일·4 바나나 깎기·5 콘도 집세) → 서버 원고 rev 39. 빌드는 하지 않음(빌드 14 에 묶인 5편은 옛 Opus 원고 — 서버 원고를 받으면 새 것으로 바뀜). 파일 자리는 옛 것 그대로(tv_02·03 은 friends) — 자리를 옮기면 설치된 앱의 묶음 파일과 겹칠 수 있어서. 값(바나나 80·집세 15,000·콘도 400만·타호 20)은 어림이라 검수 때 확인.
- **필수 회화 6~10편(12-21 밤, RELAY_tv_from_ko_20261221)**: Fable 하위 에이전트가 새로 씀 — 6 호칭(Kuya·Ate·po) · 7 '우리'(tayo/kami) · 8 '아니'(hindi·wala·huwag) · 9 시제(kumain·kumakain·kakain) · 10 ang·ng. 원고 `data/newdlg/TV/tv_06~10.json`(12-25 서버 rev 40 에 올림). 편별 고른 까닭 `data/newdlg/TV/why.json`, 1~5편 고칠 만한 곳 `data/newdlg/TV/notes_01_05_20261221.md`(적어만 둠 — tv_01 번호 앞자리 0917 이 실제 통신사 앞자리인 것 포함). 아티팩트 「필리핀어 필수 회화」 https://claude.ai/artifact/139Teex7SfyXvPNV6HS28e (slug 004cb36c-6b9d-4916-bafb-8328d0e39567, 만드는 도구 `tools/tv_page.py <저장소> data/newdlg/TV/why.json <출력>`). 12-25 검수 끝.
- **필수 회화 10편 끝(12-25, 사용자 승인 — NOTICES)**: 제미나이 검수(M6 9226, `READY/gemini_turn.py`) → 고칠 줄은 Opus 5.6 이 정함(1~5편 18줄, 6~10편 6줄) → 20개 언어 번역 171줄(`data/i18n/content_tr/<코드>/newconv_tv.json`, Opus 5.6) → 서버 **rev 40**(1~5편 교체 + 6~10편 새로, 뜻 묶음 21개 파일). 올린 뒤 서버에서 다시 받아 대조함. 되돌릴 사본 = `data/newdlg/TV/server_rev39/`(올리기 직전 서버 파일과 대조함). 1편 번호는 끝자리를 말하지 않음(12-25 사용자 결정, 맨 위 항목). 검수 답 `data/newdlg/TV/gemini_review_20261225_*.txt`.
- **이용권 화면 편수(12-25)**: 「회화 160편 전부(무료 39편)」·「무료: … 회화 39편 …」 — 필수 10편(모두 무료)이 더해져 150/29 → 160/39, 번역 21개 묶음도 맞춤. 묶음은 서버 rev 41 에 올림, 문구는 다음 빌드에서 보인다. 옛 문구 열쇠는 이미 깔린 앱용으로 `extra_keys.json` 에 남김. 편수를 또 바꾸면 여기도 고칠 것. `docs/store/store_listing.md` 는 아직 150편.
- **기기 저장 이름(12-25, 다음 빌드부터)**: 태국어앱에서 딸려 온 `th` 이름을 `fil` 로 — 뜻풀이 묶음 `fil_i18n_content_*.json`, 서버 원고·그림·자료 폴더 `Application Support/fil`(`dataDir()`), 외래어 퀴즈 기록은 Prefs 로. 단독 앱에서만 옛것을 한 번 옮기고(`adoptLegacy`) 통합 앱에서는 옛 th 를 건드리지 않음. 시험 `test/store_names_test.dart`. 실제 기기에서 옮겨지는지는 다음 빌드 때 확인.
- **조연 이름(12-25, 사용자 지시)**: 역할로만 적힌 조연에게 이름을 지음 — 회화 8편(필수 6편 Lola Pacing · l1_sh_14 Kuya Jasper · 16 Ate Rowena · 17 Ms. Camille · 30 Ate Marissa · 33 Kuya Noel · 35 Manong Lito · 37 Kuya Jerome) + 언어감각 대화 5개(Ate Cely·Lola Remy·Kuya Jerome·Ate Rica·Aling Fely). 이름표만 바꾸고 대사는 그대로, 호칭이 옛 배역과 성별·나이가 같아 음성 배역(`tools/tts/cfg.py`)도 그대로 맞음. 서버 **rev 41**(이용권 편수 번역 묶음 21개도 함께 올라감). rev 40 사본 `data/newdlg/server_rev40/`(i18n 묶음은 커밋 0661dc3 과 같아 뺌).
- 남은 것(필수 회화): 음성, 그림(요청서는 1~5편만 있음·아직 그림에 안 넘김), 실제 앱 화면 확인(다음 일괄 빌드 때), lo·km·my 번역 원어민 확인. 뜻 묶음은 `{name}` 개수가 원문과 다르면 그 줄을 빼므로 번역을 고칠 때 개수를 맞출 것.
- **빌드 일시 정지**(12-14 12:20 공지): 새 빌드·화면 컷은 사용자가 「빌드」라고 할 때 uk 차례로 한 번에.
- **하위 에이전트는 전부 Fable**(12-21 밤 사용자 지시, NOTICES 맨 위) — 제미나이 검수 에이전트도 Fable 로. 검수 프롬프트 `data/newdlg/TV/gemini_prompt_20261214.md` 는 옛 원고 기준이라 검수 전에 새 5편으로 다시 만들 것.
- 그림 요청서 `~/talkverse/READY/fil_tv_scene_request_20261214.md` — 12-21 Fable 원고에 맞춰 36컷 전부 다시 씀(첫 줄 「Fable 작성 원고」), 검수 전. 음성은 GPU 차례 때.
- ⚠ `tools/tts/`·`data/tts/` 의 커밋 안 된 변경(12-21 10:42~15:42)은 이 세션이 만든 것이 아님 — 손대지 않음.

## 지금 상태 (12-13) — 외부 앱 리뷰(26개 언어) 수정 + L0 동네 지도, 빌드 13
- 빌드 13: https://apps.talkverse.uk/OfRup/1384 · PC 백업 끝(크기 대조) · 서버 원고 rev 37 · iOS 는 올리지 않음(통합 앱은 uk). 확인 컷 `~/talkverse/READY/shots/fil/fix_review26/`.
- 고친 것: 결제(구매·복원 예외, 복원 30초, 영수증 400만 버림, 기한 남은 것만 복원됨, 안드로이드 구독 바꾸기 매개변수, 종합 이용권 칸 합치기) · 결제창(X, 숫자로 쓴 혜택, 「설정」·앱 이름 해지 안내, 상품 못 받으면 숨김) · 이용 기록 공용 판(로그인 때만, 로그아웃·탈퇴 때 비움) · 계정 요청 15초·탈퇴 창 구독 안내·「심사용 계정으로 로그인」 · 태국어 저장소 내용 길(ContentStore) 끔·태국어 글 3곳·개인정보 주소(공용 talkverse.uk/privacy — fil 전용 쪽 없음) · 내려받기 먼저 묻고 나중에는 멈춤·언어 바꿀 때 안 뜸·시작 대기 4~6초·main 예외 · 서버 원고는 다 받은 뒤 한 번에 · 설치 권한·FileProvider·업데이트 화면·마이크 권한(tools:node=remove) 뺌 · Gradle 9.3.1·AGP 9.1.1·Kotlin 2.4.0(Flutter 3.50 요구) · 회화 화면 태국어 묶음·진행 탭 0/0 칸 가림 · 홈 불꽃·프로필 실제 값 · 필리핀어 음성 없음 안내(voice 고르기 th 버그) · 뒤로 가면 소리 멈춤 · 두 화면 여백 · 스토어 문서 fil 판.
- L0 지도: 바로 문장 6묶음 → 장소 핀(집·사리사리 가게·카페·학교·식당·지프니 정류장), 그림 = 서버 art/map/fil/l0_town.jpg, 자리는 ko 배치. L0 코스(64문장 과정)가 생기면 묶음을 거기로 옮긴다.
- **남김**: 구독 기한을 기기에서 「거래+기간+3일」로 계산(서버가 최종 — 고치려면 서버 응답 필요) · 릴리스 서명 키(지금 디버그 키, 새 키 만들기는 사용자 결정) · iOS PrivacyInfo.xcprivacy·권한 문구 언어별(Xcode 프로젝트 수정 — iOS 빌드로 확인 필요)·iOS 마이크 설명(speech 묶음이 남아 있어 빼면 업로드 거절 위험) · 진행 중 화면 PopScope · fil 전용 개인정보처리방침 쪽(uk 사이트).
- ⚠ Flutter 3.50 에서 `flutter drive` 가 앱 print 를 안 넘겨 tools/pane_shots.py 가 못 찍는다 → `flutter test <대상> -d <UDID>` 로 돌리며 SHOT 줄을 받는다. 시뮬레이터는 TV-iPhone(FAA5F574…)·CL-iPhone 으로 바뀜(iPhone 18 Pro 없음).
- 남은 큰 일은 그대로: 음성·장면 그림·원어민 확인.

## 지금 상태 (12-10 17:50) — uk 화면 리뷰 2차 통과, 세션 닫아도 됨
- 빌드 10: 안드로이드 https://apps.talkverse.uk/OfRup/1315 · iOS TestFlight 빌드 10 · PC 백업(9·10) · 서버 원고 rev 36. 화면 컷 `~/talkverse/READY/shots/fil/`(fix2 = 2차).
- **남은 것**: ① 음성(회화·문장, 지금은 기기 TTS) ② 장면 그림(지금 이모지 자리표) ③ 원어민 확인(필리핀어 원고·lo/km/my 화면 번역) ④ 필리핀어 L0 코스 내용(만들면 fil_ready 에 `l0course` 넣어 메뉴·L0 배지 다시 엶) ⑤ 가린 메뉴(내 코스·OPI 등)의 필리핀어화 ⑥ M4 Gemini 크롬(포트 9273) 끄기.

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
- **iOS: TestFlight 업로드 끝**(12-08 15:18, 0.1.0 빌드 **2612081506**, 사용자가 앱 레코드를 만든 뒤 `bash tools/ios_release.sh --no-build`). 내용은 태국어 그대로 — 내부 시험용. IPA 백업 PC `D:\OneDrive\app project\filipino_universe\ios\`. 다음부터는 `bash tools/ios_release.sh`(다른 세션 xcodebuild 가 없을 때만).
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

## uk 답 (12-08, 빌드 1 알린 뒤 — 정보이고 사용자 승인은 아님)
- 판정은 lo·km 과 같다: 내용이 태국어라 **심사 불가**(TestFlight 내부 시험은 괜찮음). 태국어 내용이 보이는 메뉴는 숨기고 차례대로 바꾼다.
- fil 만 다른 점: 라틴 문자·성조 없음 → 「문자·자음 3분류·성조」 화면은 빼고 **발음(강세·성문 폐쇄음·ng)만 짧게**, 그 자리에 **동사 초점 접사(mag-·-um-·-in·i-)** 와 **영어가 섞이는 말투**를 언어감각으로 세운다.
- 차례: 발음 → L0 자주 쓰는 문장 → 절벽 낱말 약 1,500 → L1 회화(Claude 밑글 → Gemini 검수) → 언어감각·문법 → 화면 문구의 「태국어·방콕」 전부 → 음성(맨 뒤, 기기 TTS).
- 미끼 언어라 비용 낮게 — 그림은 공용 DB 것, 새로 그리지 않는다.
- 코드: 가르치는 언어 코드와 화면 언어 코드가 둘 다 `fil` 이어도 된다. 내 앱 화면 언어 목록에서는 fil 을 빼고 vi 를 둔다(이미 그렇게 됨).
- uk 가 한 것: NOTICES · `~/talkverse/READY/fil.md` · 홈페이지(미배포, 카드 이름 타갈로그어) · 현황 아티팩트. ICON_SPEC 에는 줄을 넣지 않음 — 아이콘 값은 이 파일에(위).
- 서버 `fil` 자리는 사용자가 uk 창에서 「배포해」 한 뒤(lo·km 과 함께 올려 둠). 통합 앱은 내용이 필리핀어가 되고 uk 판정이 난 뒤. 단독 앱 심사 제출은 사용자가 정한 순서가 올 때까지 하지 않는다.

## 참고 자료 — 전자책 세션 전달(12-08, 사용자 지시 「앱 작업 때 참고」)
- 필리핀어 교재 판독본 2권(B0856 입문서 174쪽 · B0857 회화책 264쪽)이 PC `E:\전자책\01_전자책_외국어\_판독본HTML\xx\` 에 있다. 파일 이름·가져오는 법은 `RELAY_from_ebook.md`(커밋 안 됨), 없으면 전자책 세션에 묻는다. 가져올 때는 저장소 밖(스크래치)에 둔다.
- **소장 전자책이라 개인용** — 본문·예문을 저장소(공개)·앱에 그대로 넣지 않는다. 문법 순서·주제·표현 범위를 확인하는 데만 쓴다. `<span class="uncertain">` 은 판독이 불확실한 글자.

## Gemini 크롬(회화 검수)
- M4 포트 **9273**, 프로필 `~/chrome-gemini-fil`(12-08 켬). 켜기: `ssh macmini4 'open -na "Google Chrome" --args --remote-debugging-port=9273 --user-data-dir=$HOME/chrome-gemini-fil --no-first-run --no-default-browser-check https://gemini.google.com/app'`, M6 터널 `ssh -fN -L 9273:127.0.0.1:9273 macmini4`. 구글 로그인은 사용자가 직접(쿠키 복사 금지). 작업이 끝나면 끈다.

## 절벽·회화 진행 (2026-12-08)
- **빌드 2**(커밋 82e3aa0): 태국어 내용뿐인 메뉴 숨김 + 「알파벳과 발음」. 안드로이드 https://apps.talkverse.uk/OfRup/1044 · iOS TestFlight 2612081646. 메뉴를 여는 열쇠 표 = `lib/core/fil_ready.dart`(지금 `sound` 하나) — 메뉴 내용을 필리핀어로 바꿀 때마다 열쇠를 더한다.
- **빈도표 v1(확정 전)**: `python3 tools/cliff/cliff_fil.py ~/corpus/fil/raw data/cliff` → `data/cliff/`(top2500 plain·balanced·spoken·web, summary). 말뭉치 `~/corpus/fil/raw`(구어 61만 줄·462만 낱말, 웹 85만 줄·1,566만 낱말 — 필리핀어 기능어가 둘 이상인 줄만). 누적 55·60·70·80% 끝 순위: 구어 80·127·348·1,238 / 반반 129·236·764·2,388. 상위 1,500 이 덮는 몫: 구어 81.4% · 반반 75.9%.
  - 웹 쪽은 상품·기계 글이 많아(produkto·ultrasonic·windows) **구어 표를 기준으로 삼는 것이 낫다** — 사용자 확정 전.
  - `tools/cliff/flag_fil.py` → `fil_top2500_spoken_flag.csv`: 이름(tom·mary·seo …)·영어 낱말 후보 189개에 표시(지우지 않음, `fil_removed.json`). 
- **절벽구간 확정(사용자 12-08 「응」)**: 기준 = 구어 표, 끝 순위 **L0A 80 · L0B 127 · L1 348 · L2 1,238**(누적 55·60·70·80%). 기록 `data/cliff/fil_cliff.json`.
- **기본형 묶기**: `python3 tools/cliff/lemma_fil.py ~/corpus/fil/raw data/cliff/fil_top2500_spoken_flag.csv data/cliff/fil_top2500_spoken_lemma.csv` — 이음말(-ng)·줄임·접사(앞·가운데·뒤·되풀이)를 떼고, 뗀 꼴이 말뭉치에 실제로 있을 때만 받는다. 규칙이 틀린 것은 도구 안 FIX·KEEP 에 손으로 적음(순위표를 읽으며 약 150개).
  - 구간별 새 기본형: L0A 72 · L0B 32 · L1 149 · L2 555 → L2 까지 **808개**. 순위 2,500 까지 가면 **1,447개**(누적 85.0%) — 소수언어 범위 「약 1,500」과 맞아 **L3 끝을 2,500 위로 두는 안**(사용자 확정 전).
  - 기본형은 아직 후보다: 뒤쪽 순위(1,500~2,500)는 읽어 보지 않았고, 한 어근에 뜻이 갈리는 꼴(kita 보다/수입, bukas 내일/열다, mahal 사랑/비싸다)은 한 덩어리로 묶여 있다. 뜻풀이를 붙일 때 가른다.
- **L1 회화 10편 확정**: 밑글 `data/newconv/draft/l1.txt` → Gemini 검수(프롬프트 `python3 tools/newconv_prompt.py data/newconv/draft/l1.txt <첫> <끝>`, 보내기 `GEMINI_RAW=1 GEMINI_AUTO=1 GEMINI_STABLE=8 GEMINI_CDP_PORT=9273 /usr/bin/python3 tools/gemini_send.py <프롬프트> <저장>`, 답 `data/newconv/gemini/raw/`) → 확정 `data/newconv/review/l1.txt`, 고친 30곳 `review/l1_changes.txt`.
  - Gemini 가 되풀이해 짚은 것(다음 밑글부터 지킨다): 값·시간 숫자는 영어로(thirteen pesos·twenty minutes) · 모음 뒤는 rito/rin · 구어에서는 ang 을 뺀다(Ako na magbabayad) · 음식은 mag- 동사로(nag-adobo) · 처음 보는 기사는 Tito 가 아니라 Kuya/Manong.
  - `GEMINI_STABLE=4` 로 보내면 답이 중간에 끊긴다 → 8 로.
- 아직 안 한 것: L1 남은 10편(목표 20) · L0 문장 · 한글 독음 규칙 · 앱 자료 변환(to_app)과 회화 메뉴 열기 · 회화 커버율 · 글쓴이 목록 · 진행률 아티팩트 · `READY/fil.md` 9칸.

## 번역은 12-14 부터 (uk 전달 12-08 — 사용자 지시라고 함)
- 보류 다섯 언어(kk·ms·lo·fil·km)의 20개 언어 번역(뜻풀이·화면 문구)은 **12-14(월)에 uk 가 시작을 알린 뒤** 한다. 그 전에는 시작하지 않는다. 내용 작성(회화·L0·절벽)은 이 창에서 받은 지시대로 계속.

## 다음 할 일 (차례 — uk 가 라오어에 준 순서)
2. `~/talkverse/READY/fil.md` 9칸 채우기 · 태국어 내용이 보이는 메뉴 숨기기(uk 요청 — 사용자 지시를 받고).
3. 내용 전환: ① 알파벳과 발음 ② L0 자주 쓰는 문장 ③ 절벽 낱말 약 1,500(말뭉치 → `~/corpus/fil/raw/`, 산출은 uz `tools/cliff/cliff_uz.py` 방식, 접사는 기본형으로 셈) ④ L1 회화(Claude 밑글 → Gemini 검수 — M4 Gemini 크롬은 다른 세션과 안 겹치는 포트, 사용자가 로그인) ⑤ 언어감각·문법 ⑥ 화면 문구의 「태국어」 ⑦ 음성은 맨 뒤.
4. 출시국 43개국(`~/talkverse/LAUNCH_COUNTRIES.md`): 필리핀은 동남아 11 에 들어 있다. 첫 출시는 한국.

## VI_STANDARD 확인(기준 vi b4c72bf)
바탕(태국어앱)이 맞춘 상태를 물려받음 — §1 L 표기 · §2 S1~S10 · §3 무료 S5 · §4 열람 기록(저장 키 `fil_`) · §5 음성은 코드 그대로. 내용이 필리핀어로 바뀔 때 §2 급 순서·§3 `curriculum` rev 를 다시 본다. §6 맞춤 회화 메뉴는 사용자 「응」 전이라 해당 없음.

## 12-08 저녁 — 세 줄 동시 진행(uk 전달: 사용자 「회화도 덜끝났지 빨리해」「제미나이 검수까지」, 번역 12-14 대기 풂)
- **밑글 150편 다 씀**: `data/newconv/draft/` l1(40편 × 8턴) · l2(30 × 12) · l3_a(여행 tr·생활 lf 32) · l3_b(연애 lv·친구 fr 32) · l3_c(일 wk 16), L3 는 14턴.
- **Gemini 검수**: L1 40편 반영 끝(`review/l1.txt`, 고친 줄 `review/l1_changes.txt`). L2·L3 는 대기열 `bash tools/gemini_queue.sh '*' > .work/gemini_all.log`(prompts/ 에 있고 raw/ 에 없는 것을 한 건씩·60초 간격, BLOCKED·LOGOUT 이면 멈춤). 답이 오면 읽고 바꿈 목록(옛 글<TAB>새 글)을 만들어 `python3 tools/newconv_apply.py <밑글> <첫 id> <끝 id> <tsv> <단계>` 로 review 에 잇는다. L3 은 tr → lf → lv → fr → wk 차례로 `review/l3.txt` 에.
- 검수에서 받아들이지 않은 것(일부러): 문장 끝 e → eh, n’yo → niyo, kakalagay → kalalagay(구어 그대로 둠). 받아들인 것: 모음 뒤 rito/roon, Ano’ng → Anong(L1 통일), palitan, picturan, mag-aadobo.
- **뜻풀이 번역**: `python3 tools/i18n/newconv_extract.py`(확정본 → `data/i18n/content_src/newconv_<단계>.json`) → `tools/i18n/newconv_work.py split | status <코드> | merge <코드>`(조각 `.work/tr/src/`, 번역 `.work/tr/<코드>/`, 원고 `data/i18n/content_tr/<코드>/newconv_<단계>.json`), 지침 `data/i18n/NEWCONV_BRIEF.md`. 20개 = de en es fr hi id it ja kk km lo mn ms my nl pt th uz vi zh-Hant. L1(631항목)을 Sonnet 2개가 도는 중. **단계를 l1 → l2 → l3 차례로 뽑아야 번호가 안 밀린다.**
- `build/` 가 도중에 통째로 지워진 일이 있어(원인 모름) 작업 파일은 `.work/`(gitignore)로 옮겼다.
- **서버 fil 자리 생김(uk 18:5x)**: 로그인 앱 등록(client fil)·상품 lang_fil·이용권. script/fil·art/fil 은 올리면 생긴다. 올리기 전 도구 PREFIX(script/th)와 앱 주소를 th → fil 로 바꿀 것 — 아직 안 바꿈.
- 사용자에게 여쭌 채 답 없는 것: L3 끝을 순위 2,500(기본형 1,447개)으로 둘지.

- **(12-08 19:55) 회화 150편 확정** — `review/l1.txt`(40)·`l2.txt`(30)·`l3.txt`(80, tr·lf·lv·fr·wk 차례). 고친 줄은 `review/l*_changes.txt`(196줄). Gemini 지적과 원문을 나란히 보는 도구 `tools/newconv_show.py`. 번역: L1·L2 는 20개 언어 끝(`data/i18n/content_tr/<코드>/newconv_l1.json`·`_l2.json`), L3 1,722항목은 Sonnet 2개가 도는 중 — 끝나면 `newconv_work.py merge <코드>` 20번 → 커밋. lo·km·my 번역은 담당이 원어민 확인을 권함.
- **다음**: 회화를 앱 자료로 바꾸기(to_app — lo/uz 것 참고)·회화 메뉴 열기(`fil_ready` 에 dialogue)·앱 주소 th → fil·서버 올리기 → 새 빌드. L0 문장, 낱말 1,500 뜻풀이(→ 번역), 문법·언어감각, 화면 문구. Gemini 크롬(M4 9273)은 L0 문장 검수까지 쓰고 끈다.

## 12-08 20:10 — 회화 150편이 앱에 들어감(빌드 3)
- `python3 tools/newconv/to_app.py`: 확정본 → `assets/data/dialogues/R1~R3/<주제>/<id>.json`(L1→R1 40 · L2→R2 30 · L3→R3 80), 태국어 편 301개 지움, pubspec 폴더 줄·커리큘럼 기본값 `assets/curriculum_fil.json`(3단계)도 씀. 턴 칸 이름 `th` 는 코드가 읽는 자리라 그대로(내용은 필리핀어). `rd`(한글 독음)·`lemmas` 는 빈 칸. 통째 표현은 그 표현이 나오는 턴의 note.
- 열쇠 표 `lib/core/fil_ready.dart` = sound · dialogue · curriculum. 가린 것: 학습 탭·오늘의 미션(story — 옛 스토리 L1~L3.json 은 비움), 퀵메뉴의 내 코스·바로 문장·단어장·문장 말하기·키보드연습·청크 검색·복습, 프로필의 독음 표시(reading)·태국어 글꼴(thaifont)·앱 소개(about), 회화 화면의 청크 검색(chunk).
- 앱이 읽는 서버 주소를 fil 로: art/fil · art/script/fil · api/script/fil · api/curriculum/fil. 읽어 주는 음성 fil-PH. 개인정보 주소(talkverse/th/privacy)는 그대로 — 홈페이지 fil 쪽이 생기면 바꾼다.
- 테스트 83개 통과(건너뜀 2: 옛 스토리 자료·성조 연습 자료). 앞서 실패하던 curriculum 테스트 2개의 원인은 저장 접두(th_ → fil_)였고 고쳤다.
- **빌드 3**(0.1.0+3): 안드로이드 https://apps.talkverse.uk/OfRup/1127 · PC 백업 끝 · BUILD_DONE 적음. iOS 는 `bash tools/ios_release.sh` 로 올리는 중(로그 `.work/ios_release.log`).
- ⚠ **서버 올리기는 아직 못 함**: `python3 tools/script_publish.py --publish`(script/fil 에 회화 150편 + index, rev 29 → 30)가 이 창의 자동 권한 검사에 막혔다. 사용자가 이 창에서 승인하면 실행하고 `assets/data/script_rev.json` 을 커밋. 이어서 뜻풀이 묶음 `python3 tools/i18n/pack_content.py --upload`(script/fil/i18n_content/<코드>.json). 올리기 전까지 앱 안 뜻풀이는 한국어만 나온다(화면 언어를 바꿔도 회화 뜻은 한국어).
- 번역 L3: en·zh-Hant·es·de·fr·it·pt·nl·id·ms 합침. ja·vi·th·hi·lo·km·my·kk·uz·mn 은 도는 중 — 끝나면 merge.
- 낱말: 기본형 1,447개 한국어 뜻을 Sonnet 이 다는 중(지침 `data/cliff/GLOSS_KO_BRIEF.md`, 조각 `.work/gloss_ko/src|out/w_00~04.tsv`). 끝나면 검토 → `data/cliff/fil_lemma_ko.tsv` → 낱말 화면 자료(lo `tools/cliff/to_app.py` 참고) → 뜻 번역 20개 언어.
- 화면 문구에 남은 「태국어」는 숨긴 메뉴 안쪽 것. 화면 문구 20개 언어 번역에는 새 문구(알파벳과 발음 등)가 아직 없다.

- **(20:20) iOS 빌드 3 올림** — TestFlight 0.1.0 빌드 2612082000.
- **(20:20) 낱말 한국어 뜻 1차(Sonnet, 검토 전)**: `data/cliff/fil_lemma_ko.tsv`(순위·기본형·품사·뜻·비고, 1,447줄). 비고 없음 923 + 뜻갈림 19 = 942(구간 누계 L0A 68 · L0B 99 · L1 238 · L2 615 · L3 942). 외래 325 · 조각 162 · 묶음의심 6 · 고유 4 · 불확실 6. **손볼 것**: ① 「외래」에 스페인어에서 들어와 필리핀어가 된 말(regalo·grupo·impormasyon·militar)까지 들어감 — 영어 그대로인 것(dad·online·restaurant)만 빼고 나머지는 살린다 ② 「조각」 가운데 활용형(ayusin·huminto·naintindihan·manonood)은 `tools/cliff/lemma_fil.py` 의 FIX 에 어근(ayos·hinto·intindi·nood)을 넣어 다시 묶는다 ③ 묶음의심 6개(tayo·kita·lalim·tili·lawa·atay)는 lemma_fil.py 에서 가른다. 이 손질 뒤에야 가르칠 낱말 수가 정해진다(지금 어림 1,100~1,250) — 사용자에게 L3 끝 순위를 다시 여쭐 것(2,500 까지로는 1,500 에 못 미침).
- **(21:40) 뜻풀이 번역 L3 나머지 10개 언어(ja·vi·th·hi·lo·km·my·kk·uz·mn) 합침** — 회화 뜻풀이 2,937항목이 20개 언어 모두 `data/i18n/content_tr/<코드>/newconv_l{1,2,3}.json` 에 있음. status 는 줄 수·한글 남음·{name} 만 보므로 lo·km·my 는 원어민 확인 권함. 서버 올리기(pack_content --upload)는 여전히 승인 대기.
- **(22:00) 낱말 묶기 손질 끝**: `tools/cliff/lemma_fil.py` 에 바로잡기 표(활용형 → 어근 약 110, 줄임꼴 → 본디 낱말 약 45, kita·tayo·lalim·lawa 가르기)와 DROP(낱글자·접사 조각 17)을 더해 다시 묶음 → 기본형 1,447 → **1,313**. `data/cliff/fil_lemma_ko.tsv` 도 새로 씀(새 어근 33개 뜻은 Fable 이 닮). 「외래」는 영어 철자 그대로인 163개만 남김(스페인어계 problema·libro·regalo 등 162개는 가르칠 낱말로 살림). **가르칠 낱말 = 비고 없음 1,126 + 뜻갈림 19 = 1,145**(구간 누계 L0A 69 · L0B 102 · L1 244 · L2 704 · L3 1,145). 1,500 을 채우려면 빈도표를 순위 3,400 안팎까지 늘려야 함 — 사용자 결정 대기. 뜻은 아직 Gemini 검수 전.

## 12-08 22:30 — 서버 올림 · 낱말 메뉴 엶(빌드 4)
- **서버(사용자 승인 「서버 접근 영구 허용」, 이 창 12-08)**: `script_publish.py --publish` 로 script/fil **rev 30**(회화 150편, 태국어 편 301개는 목록에서 빠짐), `pack_content.py --upload` 로 script/fil/i18n_content/<코드>.json 21개(언어마다 문장 3,140 · 이름 틀 159). 앱 주소에서 내려받기 확인. pack_content 는 `newconv_*.json` 만 싣는다(태국어앱에서 딸려 온 content_tr 의 dialogues·vocab·wordsets 는 안 실음). 권한 설정 파일은 건드리지 않았다 — 다음에도 올리기가 자동 검사에 막히면 사용자에게 다시 여쭐 것.
- **낱말 범위 = 순위 2,500 까지(사용자 「1,145개」)**. Gemini 검수 6건(`data/cliff/gemini/prompts|raw/w_00~05.md`, 지적 196줄) 반영 → 묶기 규칙에 변이·이음말 꼴을 더하고 뜻 159줄을 고침(`data/cliff/gemini/changes.tsv`: 앞 뜻 → 고친 뜻 · 이유). 중복이 묶여 **가르칠 낱말 1,129개**(L0A 69 · L0B 102 · L1 237 · L2 695 · L3 1,129 누계). 받지 않은 지적: makita·tumayo·kumita·magkaroon 을 어근으로 되돌리기(대명사 kita·tayo 와 겹쳐 일부러 가름), tuto·eto·niyon·upo.
- 앱: `python3 tools/cliff/to_app.py` → `assets/data/wordsets/fil_cliff_words.json`(th_cliff_words.json 지움), 구간 상수 `lib/services/cliff_service.dart`(80·127·348·1,238·2,500, 이름 L0A·L0B·L1·L2·L3), 열쇠 표에 `cliff`. 낱말 그림·한글 독음은 없음. 낱말 뜻은 아직 한국어만(20개 언어 번역 전 — NOTICES 15:45 「나」 겹침: 낱말 뜻은 pack_content 의 "c" 칸·`UiLang.trWord()` 로 실어야 함, 스페인어 eedbb9c 참고).
- **빌드 4**(0.1.0+4): 안드로이드 https://apps.talkverse.uk/OfRup/1150 · PC 백업·BUILD_DONE 끝. iOS 는 올리는 중(`.work/ios_release.log`).
- **다음**: 낱말 뜻 20개 언어 번역(Sonnet) → 서버 묶음 · L0 자주 쓰는 문장(밑글 → Gemini) · 한글 독음 규칙 · 문법·언어감각 · 화면 문구 · 화면 찍기 줄(`READY/shots/wait_turn.sh fil`) · Gemini 크롬(M4 9273)은 L0 문장 검수 뒤 끔.

## 12-08 23:00 — 바로 문장·낱말 뜻 번역(빌드 5)
- **바로 문장(L0)**: 밑글 `data/l0/phrases.txt`(형식 `@id|이름|이모지` / `필리핀어|한글 독음|한국어 뜻`) 64문장·6묶음 → `assets/data/phrases/quick_phrases.json`(칸 이름 th·roman·ko 는 화면이 읽는 그대로). Gemini 검수 `data/l0/gemini/prompts|raw/l0.md` — 받은 것: 문어체 두 문장을 Nice to meet you po·Excuse me po 로, ba 넣기, 뜻 다듬기, 더할 문장 5개. 받지 않은 것: 끝소리 g 를 ㅇ 으로(부송·구똥 — 틀림), pasensya 철자, 바르야. 열쇠 표에 `l0`. 독음은 손으로 적음(알파벳과 발음 화면과 같은 규칙: p·t·k = ㅃ·ㄸ·ㄲ).
- ⚠ Gemini 답이 `|` 나 `;;` 로 칸을 나누게 하면 첫 줄에서 끊겨 들어왔다(세 번). 「표 없이 번호 목록, 칸은 / 로」라고 시키니 온전히 왔다 — 다음 프롬프트도 그렇게.
- **낱말 뜻 번역**: 1,129낱말 × 20개 언어 → `data/i18n/content_tr/<코드>/words.json`{한국어 뜻: 번역}(지침 `data/i18n/WORDS_BRIEF.md`). 바로 문장 70줄 × 20 → `phrases.json`. pack_content 가 newconv·words·phrases 를 실어 올림(언어마다 문장 4,289). 화면의 Text 가 한국어 뜻을 그대로 열쇠로 찾아 옮긴다 — 화면 문구(ui_src)와 글자가 같은 뜻은 화면 문구 번역이 이긴다: 「금」「목」은 요일 약자와 겹쳐 「금(귀금속)」「목(몸)」으로 바꿈. 남은 겹침 7개(친구·이름·정보·가운데·여행·시작·길이)는 뜻이 같아 그대로.
- **빌드 5**(0.1.0+5): 안드로이드 https://apps.talkverse.uk/OfRup/1155 · PC 백업·BUILD_DONE 끝. iOS 올리는 중.
- **다음**: 회화 한글 독음(rd) 규칙 → 회화·낱말에 채우기 · 문법·언어감각 · 화면 문구(「필리핀어가림」 등 새 문구는 20개 언어 번역에 아직 없음) · 화면 찍기 줄 · 음성은 맨 뒤 · Gemini 크롬(M4 9273) 끄기는 문법 검수까지 본 뒤.
- **(23:40) 한글 독음**: `tools/rd_fil.py`(규칙: p·t·k = ㅃ·ㄸ·ㄲ, ng = 받침 ㅇ, 모음 사이 l = ㄹㄹ, tr·pr 은 뜨라·쁘라, siy·diy·tiy+모음 = 샤·쟈·쨔; 영어 낱말·이름은 로마자 그대로) → `python3 tools/rd_fil.py --fill` 로 회화 1,800턴과 낱말 1,129개의 rd 를 채움. 회화를 다시 확정하면(to_app) 이어서 --fill 을 돌릴 것. 서버 **rev 31**. 열쇠 표에 `reading`(프로필의 독음 표시). 한계: 강세·끊는 소리 없음, 목록에 없는 영어 낱말은 필리핀어식으로 읽힘(player → 쁠라예르) — ENG 목록(도구 안)에 더하면 됨. 낱말 독음·독음 설정은 다음 빌드(6)부터.

## 12-09 00:00 — 문법 12과(빌드 6)
- **문법**: 밑글 `data/grammar/lessons.txt`(형식 `@id|이모지|제목|부제|머리말` / `#꼴|이름|설명` / `필리핀어|한국어 뜻`) 12과·51항목·예문 102 → `python3 tools/grammar/to_app.py` → `assets/data/grammar/lessons.json`(독음은 rd_fil 규칙). Gemini 검수 `data/grammar/gemini/prompts|raw/g_00~02.md` 에서 33곳 반영. 받지 않은 것: 자연스럽지만 줄임꼴을 권한 것(Sa 'yo, Kain na tayo), 초보자용으로 줄인 설명을 길게 풀라는 것.
- 화면: 태국어 어말조사 과는 `isFilReady('sfp')` 로 가림(`grammar_hub_screen.dart`), 문법 카드의 엠블럼·강조는 필리핀어 낱말을 찾음(`grammar_topic_screen.dart`). 열쇠 표에 `grammar`. 언어감각(sense_course.json)은 아직 태국어 — 가림.
- 번역: 문법 230줄 × 20개 언어 → `data/i18n/content_tr/<코드>/grammar.json`. pack_content 가 newconv·words·phrases·grammar 를 실음(언어마다 문장 4,512). 서버 원고 **rev 32**.
- ⚠ **Gemini 답이 첫 줄에서 끊기던 까닭**: 답이 화면에서 접혀 innerText 에 첫 문단만 잡혔다. `GEMINI_TEXTCONTENT=1`(gemini_send.py — 숨은 글까지 문단별로 읽음)을 주면 온전히 들어온다. 대기열은 `GEMINI_TEXTCONTENT=1 GQ_P=<prompts> GQ_R=<raw> bash tools/gemini_queue.sh '<무늬>'`. 앞 절의 「| 로 칸을 나누면 끊긴다」는 추측은 틀렸을 수 있다(같은 원인일 가능성).
- **빌드 6**(0.1.0+6): 안드로이드 https://apps.talkverse.uk/OfRup/1168 · PC 백업·BUILD_DONE 끝. iOS 올리는 중(끝나면 flutter clean — 디스크 여유 26Gi 로 30 아래).
- **다음**: 언어감각 익히기(sense_course.json 형식 보고 필리핀어로 — 회화 통째 외우기 10급) · 화면 문구(새 한국어 문구의 20개 언어 번역, 숨긴 메뉴 안쪽의 「태국어」) · 화면 찍기 줄 · 음성 · lo·km·my 원어민 확인.

## 12-09 00:35 — 언어감각 10급(빌드 7)
- **언어감각**: 밑글 `data/sense/course.txt`(형식 `@id|제목|머리말` / `S|말하는 이|필리핀어|한국어`({낱말|번호} = 색칠) / `F|각주` / `R|참고 제목` / `P|머리|풀이`) 10급·대화 100문장·참고 86 → `python3 tools/sense/to_app.py` → `assets/data/grammar/sense_course.json`. Gemini 검수 `data/sense/gemini/prompts|raw/s_00~02.md` 에서 20곳 반영. 열쇠 표에 `sense`.
- ⚠ **written_by 칸에 AI 이름을 적으면 script_publish 가 「작업 기록 남음」으로 거절**한다 — 다른 앱처럼 `x` 로 둔다(to_app 에 반영). 커밋 a93ce5b 제목은 「rev 33 으로 올림」이지만 실제 올림은 c7fe298.
- 번역: 324줄 × 20개 언어 → `content_tr/<코드>/sense.json`(색칠 표시 번호 일치 검사함). pack_content 가 newconv·words·phrases·grammar·sense 를 실음(언어마다 문장 4,832). 서버 원고 **rev 33**.
- iOS 빌드 6: Apple 서버 500(「Error Downloading App Information」)으로 세 번 실패, 네 번째(`--no-build`)에 올라감 — 2612090001. 같은 오류가 나면 잠시 뒤 `bash tools/ios_release.sh --no-build` (flutter clean 하기 전에).
- **빌드 7**(0.1.0+7): 안드로이드 https://apps.talkverse.uk/OfRup/1177 · PC 백업·BUILD_DONE 끝. iOS 올리는 중.
- **아직 가린 메뉴**(태국어 자료): 학습 탭·오늘의 미션(story), 내 코스(course), 단어장(vocab), 문장 말하기(speak), OPI(opi), 복습(review), 어근(roots), 외래어(loan), 키보드연습(kbd), 청크 검색(chunk), 태국어 글꼴(thaifont), 앱 소개(about), 문법의 어말조사 과(sfp).
- **다음**: 화면 문구(새 한국어 문구·알파벳과 발음 화면의 20개 언어 번역 — ui_src·l10n_dict 구조 확인부터) · 화면 찍기 줄 · 음성 · lo·km·my 원어민 확인 · Gemini 크롬(M4 9273) 끄기.

## 12-10 10:50 — 화면 문구 번역 마무리·태국어 화면 언어(빌드 8)
- **화면 문구**: 알파벳과 발음 화면의 변수 문구 56줄은 `data/i18n/extra_keys.json` 에 적어 extract_ui 가 잡게 했다(tr(p.title) 식이라 괄호 안 문자열로 안 잡힘). 새 문구 14줄과 함께 20개 언어 번역 → `data/i18n/tr/<코드>.json`. 필리핀어 화면 문구 빠진 68줄도 채움. 「필리핀어가림」을 「Hide Filipino」처럼 동사형으로 고침. 원본 1,025개, `pack_ui.py --check` 전 언어 빈 칸 0.
- **태국어 화면 언어**: `tr/th.json` 새로 만듦(1,025), pack_ui CODES·`ui_lang.dart` langs 에 th 추가(언어 21개, 시험 고침). 태국어 뜻 묶음(`content_tr/th`)은 원래 있던 것을 씀 — 이번에 다시 옮긴 원고(`.work/tr_th/*.th.tsv`)는 쓰지 않고 남겨 둠. 서버 원고 **rev 34**, 뜻 묶음 다시 올림(올리기는 한 언어라도 실패하면 거기서 멈춘다 — 끝 줄에 「올리기 실패 <코드>」가 나오면 다시 돌릴 것).
- **빌드 8**(0.1.0+8): 안드로이드 https://apps.talkverse.uk/OfRup/1239 · PC 백업(크기 대조)·BUILD_DONE 끝. iOS 2612101048 올림.
- **다음**: 화면 찍기 줄 · 숨긴 메뉴 필리핀어화(문구 61개에 「태국어·방콕」 남음) · 음성 · lo·km·my 원어민 확인 · Gemini 크롬(M4 9273) 끄기.

## 12-10 16:30 — 화면 찍기·영어 화면 점검(빌드 9)
- 찍기: `integration_test/review_shots_test.dart`(kk 본보기) → `python3 tools/pane_shots.py <UDID> .work/shots integration_test/review_shots_test.dart`. **iPhone Duo 는 화면이 둘이라 캡처가 안 됨 — iPhone 18 Pro(7F936BF0…) 사용.** 컷·README = `~/talkverse/READY/shots/fil/`.
- 고친 것: 영어 화면 첫 화면이 한국어로 남던 것(navigatorKey 전역이라 위젯 재사용 — `_screens` 를 getter 로), `{name}` → 알렉스/Alex, 이어 붙인 제목·💡 메모·언어감각 색칠 뜻을 따로 번역, 태국어 흔적(앱 이름·상품 묶음·표장), 「1 months」 단수, 발음 화면 한글 독음은 한국어 화면에서만.
- **L0 코스(L0CourseScreen, 17일·204문장)는 태국어 자료** — 열쇠 `l0course` 가 없어 첫 화면 L0 타일은 바로 문장(64)을 열고 진행 탭 L0 갈래는 가림. 필리핀어 L0 코스 자료를 만들면 fil_ready 에 `l0course` 를 넣는다.
- 서버 원고 rev 35. 빌드 9 안드로이드 https://apps.talkverse.uk/OfRup/1305 (PC 백업은 PC 이전 중이라 미룸 — NOTICES 14:05).
- 17:30 uk 리뷰 1차 9건 반영(17ad353) — 빌드 10 https://apps.talkverse.uk/OfRup/1315, PC 백업 9·10 끝. ⚠ `ssh pc` 별칭이 desktop-3ctm7d3 로 바뀌어 이 맥에서 이름을 못 찾음 → `Administrator@100.127.143.37` 로 scp. 절벽 구간 화면 이름은 순위만(kCliffNames 는 내부). pubspec 빌드 번호를 빌드마다 같이 올릴 것(프로필에 보임).
- 12-22 13:45 문법 세션(2060 VoxCPM2, 사용자 「모두 진행해」 12-21): 앱 회화 전편(tv 5편 빼고) 첫 음성 — 음성 도구 새로(tools/tts, cfg.py·numread.py), 감정 칸이 없어 문장부호로 어림 — 150/150편 서버에 올림(후처리 2단계), 마지막 QA 나쁨 1조각(가장 나은 판 씀). 작업 폴더 ~/tts_work/fil/run_1221
