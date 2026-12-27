# 미얀마어·필리핀어·크메르어·몽골어 코드 합치기 — 필리핀어 쪽 답 (2026-12-27)

미얀마어 앱(`~/talkverse/my/app/lib`)과 필리핀어 앱(`~/talkverse/fil/lib`)을 견줘 쓴 것. 공용 파일 44개 가운데 저장·받기·결제·회화·커리큘럼 쪽은 차이를 읽었고, 화면 파일 가운데 큰 것(홈·프로필·단어·회화 재생)은 차이의 앞부분만 읽었다. **기기에서 켜 보거나 빌드해 보지 않았다.** km·mn 은 견주지 않았다. my 폴더는 읽기만 했다(그때 my 는 9e31c7a, 서버 rev 41).

## ① 필리핀어가 미얀마어보다 나은 곳 (합칠 때 fil 것을 가져올 곳)
| 곳 | 나은 점 |
|---|---|
| `services/content_sync` | 회화 음성도 그림과 같은 목록·판으로 기기에 받음(학습자 성별 것만). 음성 목록만 실패해도 그림은 받음. 멈추면 받던 파일을 바로 끊고, 멈춘 받기와 새 받기가 섞이지 않음(`_gen`). 남은 그림·음성·MB 를 따로 알려 줌. 「나중에」 뒤에는 그림 판이 바뀌어도 다시 묻지 않음(my 는 판마다 다시 물음) |
| `services/dialogue_audio` | 받아 둔 파일이 있으면 파일로 재생(my 는 늘 주소로 재생 → 인터넷이 없으면 소리가 안 남). 이름 자리 `{name}` 이 든 줄도 녹음과 대사를 맞춰 봄 |
| `screens/sync_screen` | 음성 개수와 그림 장수를 따로 적음. 설정에서 멈추면 「이어 받기」로 돌아감 |
| `data/purchase`·`data/account`·`data/entitlement` | 「프로+시험」 구독과 시험 권한(`exam`)까지 다룸. 옛 이용권 저장값을 더 긴 기한으로 합침 |
| `services/curriculum_service` | 켜 있는 동안 서버 새 판이 오면 바로 바꿔 씀. 데이터가 없을 때 회화 레벨로 단계를 만들어 줌 |
| `core/tr_text`·`core/ui_lang` | 글을 화면에 그릴 때 저절로 번역을 찾음(자리마다 `trc` 를 붙이지 않아도 됨). 고른 언어의 뜻 묶음만 서버에서 받음. 이름이 든 문장 `{0}` 틀. 번역이 없으면 영어 |
| `widgets/word_art_thumb`·`showMeaning` | 글자가 같은 화면 문구(회사 → Office)보다 낱말 뜻을 먼저 찾음 |
| `embed` | 앱이 뒤로 가면 소리를 멈춤. 늦게 온 원고·문구를 다시 읽어 그림 |
| `services/dialogue_service` | 학습자 이름을 바꿀 수 있음(기본 알렉스·스텔라). 이름에 맞춰 조사도 고침. my 는 이름이 고정 |
| `widgets/l0_map` | 장소를 `assets/data/map_places.json` 에서 읽음(my 는 코드에 박힘). 묶음이 있는 장소만 핀. 그림을 못 읽으면 그린 동네가 나옴 |
| 시험 | `startup_test`·`first_run_test`·`sync_ask_test`·`store_names_test`·`content_tr_test`·`dialogue_note_test`·`word_table_test`·`paywall_gate_test`·`purchase_replace_test`·`scene_cut_test` — 합친 뒤에도 필리핀어 자료로 돌릴 것 |

### 필리핀어에만 있는 파일이 하는 일
| 파일 | 하는 일 |
|---|---|
| `core/backend` | 언어 코드(`fil`)와 서버 주소 한 곳 |
| `core/fil_ready` | `kOpiReady=false` — 말하기 시험이 없어서 결제 화면의 「프로+시험」 묶음을 숨김 |
| `core/display_feature_inset` | 접는 폰에서 가려지는 자리 비키기(my 는 `platform.dart` 의 `avoidDisplayFeatures`) |
| `data/learn_api`·`services/dev_notes`·`screens/dev_notes_screen`·`widgets/dev_note_overlay` | 검수용 화면 메모. 개발 빌드에서만 열림 |
| `screens/conversation_screen` | 회화 첫 화면(필수 회화·단계·맞춤 회화) |
| `screens/quick_phrases_screen` | 바로 문장(L0) 64문장과 동네 지도 |
| `screens/fil_sound_screen` | 알파벳과 발음: 글자 28개·강세·끊는 소리·ng |
| `screens/grammar_hub_screen`·`grammar_topic_screen` | 초급 문법 12과(`assets/data/grammar/lessons.json`) |
| `services/cliff_service` | 절벽 단어 1,124개의 구간 이름·색 |
| `services/auth_service`·`screens/account_screen` | 로그인 화면 |
| `services/update_service` | 앱 버전 글자만 보임(앱 안 업데이트는 없앰) |
| `widgets/today_mission`·`achievement_section`·`memo_toggle`·`thai_decor` | 홈의 오늘 할 일·달성률·메모·꾸밈(`thai_decor` 는 이름만 태국) |

### 미얀마어 것을 남길 곳 (fil 이 뒤진 곳)
| 곳 | my 가 나은 점 |
|---|---|
| `services/content_sync` | 받다가 멎으면 60초에 끊음, 목록은 20초에 끊음. 목록이 없을 때 다시 받는 길(`ensureListed`). 장면 목록이 없어도(404) 넘어감 |
| `services/script_sync` | 상태 파일을 임시 이름으로 쓴 뒤 바꿔 중간에 꺼져도 안 깨짐. 늦게 온 원고를 알리는 `applied` |
| `services/art_service` | 그림을 낱말이 똑같을 때만 붙임. **fil 은 아직 순위(`_byRank`)와 글자 일부(`urlInText`)로도 붙어 엉뚱한 그림이 나올 수 있음 — my 것을 쓸 것** |
| `data/purchase` | 상품 받는 상태를 나눠 보임, 겹쳐 받지 않음, 10초에 끊음. 언어 구독 → 종합 이용권으로 바꾸기. 통합 앱에서 내 상품만 봄 |
| `embed` | 준비 단계마다 따로 감싸 하나가 실패해도 켜짐 |
| `data/account` | 기기 이름을 `my` 로 보냄. **fil 은 아직 `th` 로 보냄**(`_device`) — 합칠 때 `fil` 로 |
| `services/turn_text`·낱말 칩·단어 창·문장 말하기 | fil 에는 없음(아래 ② 메뉴 표) |

## ② 합치면 안 되는 곳
1. **패키지는 언어마다 따로.** 통합 앱(`talkverse-app`)이 `burmese_universe` 와 `filipino_universe` 를 한 앱에서 함께 쓴다. 이용권·화면 언어·로그인 상태가 static 이라 한 패키지를 두 언어가 나눠 쓰면 서로 덮는다. 원본은 한 벌, 패키지는 언어 수만큼.
2. **`embedInit` 의 인자 뜻이 반대다**: fil `embedInit({standalone})`, my `embedInit({embedded})`. 하나로 맞추면 `talkverse-app` 의 부르는 쪽도 같이 고쳐야 한다.
3. **대사 칸 이름이 다르다**: fil 원고·코드는 `th`(태국어 앱에서 온 이름, 내용은 필리핀어), my 는 `my`/`tl`. 서버 원고도 `th` 라서 **읽는 쪽이 둘 다 받아야 한다.** 이름을 바꿔 서버에 올리면 이미 깔린 빌드가 대사를 못 읽는다.

### 언어 설정 한 곳에 둘 값
| 항목 | 필리핀어 | 미얀마어 |
|---|---|---|
| 언어 코드 / 음성 | `fil` / `fil-PH`(없으면 `tl-PH`) | `my` / `my-MM` |
| 패키지 | `filipino_universe` | `burmese_universe` |
| 번들 ID·applicationId | `com.talkverse.fil` | `com.talkverse.my` |
| 안드로이드 namespace | `com.talkverse.fil` | `com.talkverse.app` |
| 로그인 돌아오는 주소 | `talkverse.fil` | `talkverse.my` |
| 로그인 앱 이름(단독 / 통합) | `fil` / `talkverse` | `my` / `talkverse` |
| 저장 머리글 / 기기 폴더 | `fil_` / `Application Support/fil` | `my_` / `…/my` |
| 앱 이름 = Zealot 이름 | 필리핀어유니버스 | (my 것) |
| 글꼴 | Sarabun | (my 것) |
| 단계 경계(순위) | 80·127·348·1,238·2,500 | (my 것) |
| 무료 범위 | 회화 160편 중 39편(원고의 `free`), 문법 2과, 언어감각 5급 | (my 원고·서버) |
| 커리큘럼 | `/api/curriculum/fil` 은 비어 있음(rev 0) → 앱의 `assets/curriculum_fil.json` rev 1 을 씀 | `/api/curriculum/my` |
| 맞춤 회화 | `https://talkverse.uk/api/script/fil` | (my 것) |

- **상품**(스토어에 등록된 이름이라 바꾸지 말 것): `lang_fil_1m` 3,900 · `_3m` 9,000 · `_1y` 19,900 · `_life` 65,000 · `lang_fil_exam_1m` 5,900 · `lang_fil_exam_3m` 13,500 · `lang_fil_exam_1y` 29,900. 종합은 `all_1y` 79,000 · `all_life` 329,000(모든 앱 같음).
- **저장 열쇠**: 화면 언어는 fil `ui_lang`(옛 `app_lang` 도 읽음), my `app_lang`. 끝낸 회화는 fil `dialogue_done`, my `achievements_v1`. 독음은 둘 다 `show_ko_reading` 이 있고 my 는 `reading_aid_show` 가 더 있음. 커리큘럼 판은 fil `curriculum_plan`, my `curriculum_content`. **합친 코드가 fil 의 옛 열쇠를 읽지 않으면 깔린 앱의 기록이 사라진다.** `art_manifest_th_v1` 은 그림 목록 캐시라 버려도 됨. 빌드 14 까지의 `th` 폴더를 한 번 옮기는 코드(`adoptLegacy`)도 남길 것.
- **화면 언어 목록**에서 자기 언어는 뺀다(fil 앱에는 my 가 있고 fil 이 없음).
- **읽기 표시**: 한글 독음 켬·끔만. 로마자·성조 없음. 독음 규칙은 `tools/rd_fil.py`(my `rd_my.py` 와 합치지 말 것).
- **학습 내용**: 원고·단어표·문법·발음·언어감각·20개 언어 뜻 번역은 언어마다 따로.

### 필리핀어에서 끌 메뉴 (my 에 있지만 자료가 없거나 언어에 안 맞음)
| 메뉴 | 까닭 |
|---|---|
| 성조 연습(`tone_drill`) | 필리핀어에 성조가 없음 |
| 글자표·글자 조립(`letter_chart`·`glyph_sheet`·`letter_sound_sheet`) | 로마자를 씀 → `fil_sound_screen` 을 켤 것 |
| 문장 말하기(`speaking_practice`) | 마이크 권한을 뺀 채 스토어용 빌드를 올림. 켜려면 권한 문구부터 |
| 외래어(`gairaigo`)·주제별 단어·동사 활용·문법 테스트·단어 카드·문장 카드·표현 찾기 | 필리핀어 자료 없음 |
| 회화의 낱말 칩·「새 단어」·단어 창 | 회화 1,941줄 모두 `lemmas`·`new` 가 비어 있음 |
| 말하기 시험(OPI)·「프로+시험」 상품 | 메뉴가 없음(`kOpiReady`) |

켤 메뉴: 바로 문장, 회화, 알파벳과 발음, 문법(12과), 언어감각(10급), 맞춤 회화, 절벽 단어, 토크버스 커리큘럼.

## ③ 그림 — 다른 언어와 같이 쓰면 안 되는 것
지금 필리핀어 서버에 **단어 그림 0장, 회화 장면 0장**. 앱 안 동네 지도 한 장(`assets/images/map/l0_town.jpg`)만 있다. 그래서 같이 쓰기 시작하면 모두 새로 붙는 그림이다.

- **글자가 아니라 뜻으로 맞출 것.** 필리핀어 단어표는 로마자라 다른 언어와 글자가 우연히 같을 수 있고, 한국어 뜻으로 맞출 때도 아래는 헷갈린다: `pari`·`pare` 신부(사제) ↔ `nobya` 신부(여자 친구) · `tiyan` 배(몸) ↔ `barko`·`bangka` 배(탈것) · `tsaa` 차(마시는) ↔ `kotse` 자동차 · `mayor` 시장(사람).
- **미얀마·캄보디아·몽골 그림을 쓰지 말 낱말**: `simbahan`(성당), `pari`·`pare`(가톨릭 신부), `kasal`(성당 결혼식), `libing`(장례), `pera`(페소), `damit`·`suot`(옷 — 롱지·델 아님), `pagkain`(음식), `bahay`·`tahanan`(집), `tindahan`(사리사리 가게), `bangka`(방카 배), `pulis`·`sundalo`(제복), `istasyon`·`tren`(고가 전철), `bayan`·`nayon`(마을), `hari`·`reyna`·`kaharian`(왕 — 나라 옷차림).
- **회화 장면은 언어끼리 나눠 쓰지 말 것.** `tv_01`~`tv_10` 은 **번호가 같아도 언어마다 이야기가 다르다**(fil tv_08 = 할로할로, tv_04 = 90페소). `l1_sh_*`·`l2_sh_*`·`l3_*` 도 fil 만의 번호다. 편 번호로 그림을 찾는 코드는 언어까지 함께 봐야 한다.
- **필리핀에서만 맞는 장면**: 지프니(l1_sh_35·l2_sh_09), 트라이시클(l1_sh_39·l2_sh_10), 성당·새벽 미사·세례식(l1_sh_33·l2_sh_27·l3_fr_08·l3_fr_13), 장례(l3_fr_15), 피에스타·시눌룩(l2_sh_12·l3_fr_02·l3_fr_10), 카린데리아·피시볼·아도보(l2_sh_13·26·24), 방카·섬 여행(l3_tr_03·07), 마닐라 베이(l1_sh_34), 에드사 길(l2_sh_19).
- **같이 써도 될 것**: 나라가 드러나지 않는 물건·동물·몸·날씨·감정 낱말. 표정과 옷차림까지 나라 색이 없는 것만.
- 미얀마 쪽 파고다·승려·롱지·타나카 그림은 필리핀어에 쓰지 말 것.
- **붙이기 전에**: 위 ①의 `art_service` 를 my 것으로 바꾸고, `ContentSync.remaining` 의 장당 크기를 다시 재고, 컷 규칙(`cutNo`)은 양쪽이 같다.
- 기다리는 그림 요청 2건: `~/talkverse/READY/fil_culture_art_request_20261225.md`(바닷가 길 그림·동네 지도 고침), `~/talkverse/READY/fil_tv_scene_request_20261214.md`(필수 회화 1~5편 36컷). 차례는 uk 가 줌.

## ④ 서버
| 무엇 | 경로·판 | 조심할 것 |
|---|---|---|
| 원고 | 창고 `talkverse-art` 의 `script/fil/`, 읽기 `https://auth.talkverse.uk/art/script/fil/…` · **rev 51**, 183개(회화 160·문구 21·문법 2) | rev 는 언어마다 따로 센다(my 41). 앱은 더 높은 rev 만 받으니 **낮추거나 새로 세지 말 것** |
| 뜻 번역 묶음 | `script/fil/i18n_content/<언어>.json`(목록 밖, rev 와 무관) | my 는 `i18n/content_<언어>.json`(목록 안)이고 안쪽 모양도 다름(fil `s`·`t`, my `__w`). **깔린 빌드 13~15 는 fil 경로를 읽으니 옮긴 뒤에도 옛 경로를 남길 것** |
| 화면 문구 | `script/fil/i18n/<언어>.json` | 옛 빌드가 쓰는 열쇠(`data/i18n/extra_keys.json`)를 빼지 말 것 |
| 회화 음성 | `art/fil/audio/manifest` 3,600개(1,800줄 × 남·여) | 필수 회화 10편(141줄)은 녹음 없음 → 기기 음성. 15줄은 녹음 글과 지금 대사가 달라 기기 음성으로 읽음(l1_sh_40 의 4·5·6·8, l3_fr_05 의 4·7·8, l3_fr_11 의 14, l3_fr_12 의 6·13·14, l3_lf_04 의 10, l3_tr_06 의 14, l3_tr_10 의 2, l3_tr_16 의 4). 녹음 목록의 **독음은 옛것**이고 녹음된 줄은 앱이 그 독음을 보임 — 353줄이 지금 원고와 다름. **합칠 때 독음은 원고 것을 보이게 하면 바로 풀림** |
| 그림 목록 | `art/fil/manifest`·`art/fil/scene/manifest` 둘 다 0개 | |
| 계정·이용권·기록 | `auth.talkverse.uk/v1/…`, 언어 이름 `fil` | 표에 적힌 언어 이름을 바꾸면 산 이용권과 기록이 끊김. 표의 짜임은 이 세션이 보지 않았음(uk 담당) |

- 올리기는 `tools/script_publish.py` 하나로. 줄 번호·편 이름이 바뀌면 `tools/turn_lock.py` 가 막는다(번호로 녹음과 기록이 이어져 있음). **지우기는 uk 에 요청.**
- 올리기 전 사본: `data/newdlg/server_rev41`·`server_rev44`, `data/newdlg/TV/server_rev39`.

## ⑤ iOS·안드로이드 빌드
| | 필리핀어 | 합칠 때 조심할 것 |
|---|---|---|
| 버전 | `0.1.0+15` | 다음은 16 이상. my 번호와 섞지 말 것 |
| 안드로이드 서명 | `android/key.properties` 없음 → **맥의 디버그 키**(지문 a27f9b30…)로 서명한 채 나가 있음 | **my 에는 `key.properties` 가 있다. 그 파일이 필리핀어 빌드에도 걸리면 키가 바뀌어 깔린 앱 위에 설치되지 않고, 지우고 다시 깔면 기록이 사라진다.** Play 에 처음 올리기 전에 정식 키를 정하는 것은 사용자 결정으로 남아 있음 |
| 안드로이드 권한 | 마이크·앱 설치 권한을 매니페스트에서 지움(`tools:node="remove"`) | my 는 마이크를 씀. 매니페스트는 언어마다 달라야 함 |
| iOS | 팀 QP8QRMA9CC, 최소 iOS 15.0, Apple 로그인 권한, 암호화 질문 생략 | 마이크·음성 인식 문구는 my 에만 있음. 말하기를 끈 필리핀어에는 넣지 말 것 |
| iOS 올리기 | `tools/ios_release.sh [--no-build] [--no-upload] [--no-pc] [--build N]` | TestFlight 마지막 = 0.1.0 (2612251750), 앱 코드 894e125 |
| Zealot | `~/bin/zealot-upload <파일> "필리핀어유니버스" -c "…"` | 마지막 = 빌드 15, https://apps.talkverse.uk/OfRup/1537 |

- **쓰지 말 도구**(태국어 앱에서 딸려 온 것): `tools/zealot_push.sh`(태국어 앱 이름·저장소로 되어 있음), `tools/ios/make_ios_cert.py`, `*_th.py`, 성조 도구(`build_tone_drill.py`·`tone_pipeline`), `review_html.py`.
- 두 언어 빌드가 같이 돌아도 `~/talkverse/READY/build_turn.sh` 로 차례를 서야 한다. 한 폴더에서 두 언어를 함께 빌드하면 `build/` 를 서로 덮으니 폴더를 나눌 것.
- 기다리는 일은 `HANDOFF.md` 맨 위에 있다.
