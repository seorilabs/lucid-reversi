# 월식 대결 화면 가이드

2026-12-23에 사용자가 [비교 설계 v1](../../design/2026-12-23-moonlit-ui/design.md)에서 “B”를 선택했다. 이전 [Moonlit Lacquer](moonlit-lacquer.md)의 배경과 기존 돌 테마를 유지하고, 달과 두 돌을 중심으로 점수판을 구성한다. [검수 결과](../../qa/2026-12-23-moonlit-ui/README.md)에서 조건별 실행 근거와 남은 차이를 확인한다.

## 같은 수순으로 대조하기

기준은 8칸 판에서 흑 D3와 백 C3 직후다. 점수는 3 대 3, 직전 수는 C3의 금색 모서리, 가능한 수는 B3, C4, F5, E6의 작은 고리다. 첫 안내와 힌트에는 주변 칸과 구별되는 테두리가 있다. 역 규칙에서는 어느 쪽이 몇 개인지 그대로 쓴다.

- 원래 선택 페이지는 `~/Pages/2026-12-23-lucid-reversi-table/index.html`이다. [설계](../../design/2026-12-23-moonlit-ui/design.md)에 파일 해시가 있다. 선택한 화면과 실제 렌더를 나란히 보려면 `~/Pages/2026-12-23-lucid-reversi-eclipse/index.html`을 연다.
- 제작 기준은 [판과 돌을 그리는 코드](../../../godot/scripts/bootstrap/main.gd), [점수 칩과 공통 UI](../../../godot/scripts/eclipse_ui.gd), [제품 스킨](../../../godot/assets/eclipse/skin.json)이다. 대국판은 Godot 좌표로 움직인다. B안의 시각 요소를 SVG로 분리했다. 문구와 숫자는 테마 글꼴로 출력한다.
- 창은 720×1280을 기준으로 긴 화면의 추가 공간을 영역 사이에 나눈다. 흑과 백을 바꾸면 점수판 바탕과 글자색도 바뀐다. 2인 모드는 왼쪽에 흑을 둔다. 결과 점수 양쪽에는 같은 순서의 돌을 붙인다. 공유 문구는 기존 규칙을 따른다.
- 한국어와 영어 제목은 Jua, 숫자는 Fredoka, 본문은 Noto Sans KR을 쓴다. 일본어 제목에는 M PLUS Rounded 1c를 쓰고 본문에도 일본어 폴백을 둔다. 판 좌표는 Do Hyeon을 유지한다.

## 공용 파일을 갱신할 때

[game-foundation 1.3.0](https://github.com/seorilabs/game-foundation/tree/532e767f5dea7063ef3ae2edd09d0d9e6e16e392/godot/addons/seorilabs_game)에서 UI와 의존 파일만 가져왔다. UI 트리는 `b2f3cc33046c8ecebde32a949911c381a10d52de`이다. [원본 파일 24개의 해시](../../../godot/addons/seorilabs_game/ui-kit.sha256)를 `npm run check:architecture`에서 검사한다. 원본 라이선스의 공백도 유지한다. 기존 플랫폼 SDK와 저장 형식은 그대로다.

[스킨](../../../godot/assets/eclipse/skin.json)의 9분할 경계, 패널 여백, 상태별 파일을 함께 바꾼 뒤 CI와 같은 Godot 4.6.3에서 다음 명령으로 테마를 만든다. 검수용 PNG는 작업 폴더 밖에서 보관하고 검수가 끝나면 지운다.

```sh
"$GODOT_BIN" --headless --path godot --import --quit
"$GODOT_BIN" --headless --path godot --script res://addons/seorilabs_game/ui_kit/build_theme.gd -- --skin res://assets/eclipse
"$GODOT_BIN" --audio-driver Dummy --path godot res://tests/ui_screenshot_runner.tscn -- --size=720x1280 --locale=ko --output="$TMPDIR/eclipse.png"
```

[제안] 점수는 뒤집힘이 끝날 때 즉시 바꾸고 180ms 동안 강조한다. 빛은 한 번에 하나만 380ms 동안 움직인다. 승리와 퍼즐 성공에서만 약 520ms 동안 등장, 메달 강조, 점수 정착을 이어 간다. 공용 입자는 자체 수명 800ms를 따른다. 모션 줄이기를 켜면 최종 상태를 바로 보여 준다. 이 시간은 표현에만 쓰며 입력, 전적, 광고의 판단 기준에 넣지 않는다.

## UI 정적 검사와 사용 위치

[검사 JSON](gate-report.json)은 게임 코드와 리소스에 공용 요소가 있는지 확인한다. 화면을 보고 판정한 결과는 [검수 기록](../../qa/2026-12-23-moonlit-ui/README.md)에 둔다.

| 검사 | 판정 | 적용 위치 |
|---|---|---|
| 표시용 글꼴 | pass | 제목과 숫자, 본문과 일본어 폴백 |
| 스킨 | pass | 버튼 누름과 비활성 상태, 패널, 확인 창 |
| 팝업 모션 | pass | 진행 중 새 대국을 요청할 때 열기와 닫기 |
| 버튼음 | pass | UiSfx 연결과 소리 설정, 셀의 중복음 제외 |
| 3단계 연출 | pass | 결과판, 승리 메달, 최종 점수 |
| 입자 | pass | 승리와 퍼즐 성공의 메달 |
| 화면 층 | pass | 배경, 대국, 팝업, 첫 안내 |
| 점수 칩 | pass | 흑백 돌 수 두 개, 추가 버튼 숨김 |

## 원본 대조

목록의 SHA-256은 `ed23de48adf07c99583ac16397afe4488b215764bb06ac447f9b624352c0413e`다. 23개는 원격 저장소의 `godot/addons/seorilabs_game/` 아래 파일이고 `LICENSE`는 저장소 최상위 파일이다. 처음 가져올 때와 갱신할 때 원본 저장소의 커밋을 지정해 직접 대조한다. 이후 아키텍처 검사는 고정한 파일 목록과 현재 사본의 일치를 확인한다.

```sh
upstream=532e767f5dea7063ef3ae2edd09d0d9e6e16e392
while read -r digest file; do
  path="godot/addons/seorilabs_game/$file"
  if [ "$file" = LICENSE ]; then path=LICENSE; fi
  git -C "$FOUNDATION_DIR" show "$upstream:$path" | cmp - "godot/addons/seorilabs_game/$file" || exit 1
done < godot/addons/seorilabs_game/ui-kit.sha256
```
