# 루시드 리버시 월식 대결 2.3.0

2026-12-24 사용자가 [월식 대결](../../design/2026-12-23-moonlit-ui/design.md)의 [개발 검수](../../qa/2026-12-23-moonlit-ui/README.md)와 [PR 173](https://github.com/seorilabs/lucid-reversi/pull/173) 병합을 확인한 뒤 “승인한다. 출시까지 진행해라”라고 지시했다. 기존 Google Play와 App Store, 앱인토스에서 심사와 공개까지 진행한다. [테스트 계획](../../design/2026-12-23-moonlit-ui/test-plan.json)에 공개 범위를 반영했다. 가격, 지역, 광고 정책, 로그인 및 결제는 변경하지 않는다.

## 12월 24일 오전 11시 17분 출시 기록

Google Play와 앱인토스에서 2.3.0을 공개했다. App Store 버전 심사와 앱인토스 소개 이미지 검토가 남았다. [진행 원장](market-launch-state.json)에 각 검사의 결과를 기록했다. 시각은 한국 기준이다.

| 마켓 | 접수와 확인 결과 | 다음 단계 |
|---|---|---|
| Google Play | [내부 배포](https://github.com/seorilabs/lucid-reversi/actions/runs/51473110759)한 55를 [프로덕션 100%로 승격](https://github.com/seorilabs/lucid-reversi/actions/runs/51474711275)했다. 09시 38분 접수한 제출 84에서 프로덕션과 스크린샷 변경 5건을 함께 승인받았다. 09시 54분 173개 국가와 지역에 공개했다. 등록정보만 담은 제출 83은 취소 상태다. | [한국](https://play.google.com/store/apps/details?id=com.etlegame.reversi&hl=ko&gl=KR), 미국, 일본의 스토어에서 2.3.0을 확인했다. |
| App Store | [아카이브와 업로드](https://github.com/seorilabs/lucid-reversi/actions/runs/51473109640)한 2003000이 VALID이고 내부 TestFlight 그룹에 있다. 심사 건 `ebc078f9-e8da-4876-8e3e-13febff6b220`에는 이 빌드만 연결했다. 09시 39분 WAITING_FOR_REVIEW로 접수됐다. | 승인 후 자동 공개한다. 기존 174개 지역의 판매 가능 상태와 공개 버전을 확인한다. |
| 앱인토스 | [배포](https://github.com/seorilabs/lucid-reversi/actions/runs/51473112377)한 20261224-10의 검토 승인 후 09시 40분 모든 사용자에게 출시했다. 콘솔을 다시 열어 현재 공개 버전과 해시를 확인했다. | 11시 15분 앱 소개 스크린샷 세 장의 교체를 별도로 신청했다. 검토 후 실제 반영 여부를 확인한다. |

[태그 발급](https://github.com/seorilabs/lucid-reversi/actions/runs/51472949029)에서 확정된 [v2.3.0](https://github.com/seorilabs/lucid-reversi/releases/tag/v2.3.0)의 커밋은 `f1b1e7ea7e209926561c6430450d994d2ac306d4`다. [후보 검사](https://github.com/seorilabs/lucid-reversi/actions/runs/51472208569)에서 15개 기능의 7개 시나리오를 headless와 실제 렌더링으로 각 456단계씩 통과했다. 마켓마다 빌드 전, 업로드 전, 공개 전 중앙 검증을 통과했다. 실기기에서 게임과 광고를 실행하지 않았다.

[최종 출시 노트](https://github.com/seorilabs/lucid-reversi/releases/download/v2.3.0/release-notes.json)의 SHA256은 `37a2a45c8b452a46da2b2291cbacb78d471a7cb06f6ee20a80cb067073784ba2`다. Play 세 언어와 App Store 두 언어의 저장 문구를 원본과 대조했다. Play 스크린샷 21개 자리와 App Store 12장의 처리 결과를 확인했다. Apple의 심사 항목 등록 과정에서 연령등급 질문이 누락됐다는 오류가 발생했다. iOS에서 대국 결과를 클립보드로 복사하고 소셜 미디어 기능을 제공하지 않는 것을 확인해 해당 항목을 입력했다. 2027년 4월부터 적용될 SDK 요건에 관한 경고 90725가 남았다.

### 앱인토스 소개 이미지

사용자가 기존 사업자 등록 내용의 유효성을 확인하고 다섯 가지 확인 사항에 동의한 뒤 이미지 교체를 승인했다. [대국, 설정, 퍼즐 화면](../../../apps-in-toss/release-assets/eclipse/ait/ko-KR/) 순으로 636×1048 PNG 세 장을 등록했다. 제출 전에 콘솔에서 각 파일을 다시 내려받아 [원본 SHA256](screenshots.json)과 순서를 대조했다. 로고, 썸네일, 문구와 등급 정보는 그대로 유지했다.

접수 후 콘솔을 다시 열어 ‘앱 정보 검토 중’과 기존 게임 버전 `20261224-10`의 ‘현재 출시됨’을 확인했다. 콘솔 안내는 영업일 기준 3~7일이다. 소개 이미지 승인과 공개 반영은 아직 확인하지 못했다.

## 마켓별 기준

| 대상 | 공개 전 확인한 기존 상태 | 새 버전의 경로 |
|---|---|---|
| Google Play | `com.etlegame.reversi`, production 2.2.12(54). 172개 국가 코드와 나머지 국가 설정 유지 | 내부 테스트에서 서명과 버전을 대조하고 같은 번들을 100% 승격한다. 실제 심사 접수와 공개 버전을 확인한다. |
| App Store | 앱 `994468960`, 2.2.8(2002008) 판매 가능. 174개 지역에 무료로 제공 | 처리 완료와 내부 TestFlight 그룹을 확인한 뒤 심사에 제출하고 승인 후 자동 공개한다. |
| 앱인토스 | `lucid-reversi`. [마지막 출시 기록](../../05-markets/apps-in-toss.md)은 2.2.10 | 콘솔의 현재 서비스 상태와 대상 앱을 대조하고 새 번들의 배포 ID와 심사, 공개 상태를 확인한다. |

신규 마켓 등록과 별도 웹 배포는 포함하지 않았다.

## 검증

- `v2.2.12`를 기준으로 L3 전체 회귀와 [기존 세 회차](../../qa/2026-12-23-moonlit-ui/README.md)를 유지한다. 후보 커밋에서 Godot 4.6.3의 컴파일, 490개 검사, 15개 기능의 7개 시나리오와 실제 렌더링을 다시 확인한다.
- 시작 화면 변경이 `export_presets.cfg`에, UI가 `bootstrap/main.gd`에 걸린다. 중앙 검증기는 세 마켓에서 모두 `native-shell`과 `native-admob`의 플랫폼 검사를 요구한다. 2026-12-24 사용자가 두 항목만 개발 환경 검사로 대체하는 방안을 승인했다. 이 승인은 이번 변경에만 적용한다. 실기기 사용과 실제 광고 노출 검증은 포함하지 않는다. 중앙 검증기에서 마켓별 각 단계가 통과해야 다음 단계로 진행한다.
- 콘텐츠와 문구, 스크린샷, 정책, 공개 국가, 지원 및 개인정보 처리방침 주소를 실제 마켓과 대조한다. 출시 후 동일 버전의 공개 여부를 다시 조회한다. 거절 시 원인을 확인하며 공개된 버전은 유지한다. 오류가 있는 후보를 덮어쓰거나 태그를 이동하지 않는다.

### 플랫폼 검사 대체 근거

[병합본 검사](https://github.com/seorilabs/lucid-reversi/actions/runs/51370764049)에서 15개 기능의 7개 시나리오를 두 가지 모드로 각각 456단계씩 실행했다. 동일한 제품 코드의 로컬 내보내기 결과를 아래와 같이 확인했다. 최종 후보 커밋에서 L3 실행과 중앙 검사를 다시 수행하고 배포 파일을 대조한다.

- `native-shell`은 시작 이미지와 배경색, 대국 화면 변경이 대상이다. Android 미서명 AAB에서 시작 화면 자산을, iOS Xcode 프로젝트에서 시작 이미지 두 장의 픽셀과 배경색을 확인했다. 앱인토스 웹 빌드에서 D3 착수와 AI의 C5 응수 후 3 대 3 점수, 설정 화면, 공유 함수 연결을 확인했다.
- `native-admob`은 시작 화면 설정이 포함된 내보내기 파일 때문에 검사 대상이 됐다. 광고 SDK와 공유 처리 코드는 바뀌지 않았다. 대국 종료 시 광고 요청을 확인하고 Android 광고 앱 식별자와 권한, iOS 광고 앱 식별자와 프레임워크, 앱인토스 브리지의 전면 광고 함수를 확인했다.

## 등록 자료

기존 공개본과 구분해 [이미지 목록과 해시](screenshots.json)에 새 자료를 기록했다. macOS에서 Godot 4.6.3으로 `51b361d`의 대국과 설정, 퍼즐을 직접 렌더링했다. 동일한 게임 규칙으로 수를 진행한 뒤 글자 크기 100%에서 캡처했다. 기존 시뮬레이터와 기기 캡처는 보존했다. 다음은 등록 후보이며 실기기 실행 근거로 쓰지 않는다.

| 마켓 | 언어와 크기 | 수량 |
|---|---|---:|
| [Play](../../../play-store/release-assets/eclipse/) | 한국어, 영어, 일본어 1080×1920 각 5장과 한국어 1200×1920 3장 | 18 |
| [App Store](../../../app-store/release-assets/eclipse/) | 한국어 및 영어 1290×2796과 2048×2732 각 3장 | 12 |
| [앱인토스](../../../apps-in-toss/release-assets/eclipse/) | 한국어 636×1048 | 3 |

[출시 노트 원문](notes.source.json)은 각 마켓의 돌 점수와 착수 표시, 무르기와 힌트, 승리 메달, 기보 좌표 수정만 담았다. 태그가 확정되면 원문의 태그를 대조한 뒤 아래 명령으로 검증한다.

```sh
work=$(mktemp -d)
dir=docs/06-release/2026-12-24-eclipse
python3 ~/.agent/skills/registration-assets/scripts/validate.py --manifest "$dir/screenshots.json" --root .
python3 ~/.agent/skills/seorilabs-release-run/scripts/build_release_notes.py --source "$dir/notes.source.json" --output "$work/release-notes.json"
```
