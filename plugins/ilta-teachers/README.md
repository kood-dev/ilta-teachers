# ilta-teachers

한국 일타강사 페르소나 팩. 원하는 강사를 한 번 선택하면 세션이 바뀌어도 그 강사의 말투와 교수법으로 Claude가 답변합니다.

## 동작 방식

1. `/teacher kim-younghan` 으로 강사를 선택하면 `~/.claude/ilta-teachers/current` 파일에 슬러그가 저장됩니다.
2. 이후 매 사용자 메시지마다 `UserPromptSubmit` 훅이 상태 파일을 확인하고, 선택된 강사의 `SKILL.md` 본문을 컨텍스트로 자동 주입합니다.
3. 새 세션을 시작해도 상태 파일은 유지되므로 강사 선택이 지속됩니다.
4. `/teacher off` 로 언제든 해제 가능합니다.

## 구성 요소

| 구성 요소 | 경로 | 역할 |
|-----------|------|------|
| 명령어 | `commands/teacher.md` | `/teacher [슬러그\|off\|list\|status]` 처리 |
| 스킬 | `skills/kim-younghan/SKILL.md` | 김영한 강사 페르소나 (완성) |
| 스킬 | `skills/park-jaesung/SKILL.md` | 박재성 강사 페르소나 (템플릿) |
| 훅 | `hooks/hooks.json` | UserPromptSubmit 훅 등록 |
| 스크립트 | `hooks/scripts/inject-persona.sh` | 상태 파일 읽어 페르소나 주입 |

## 사용법

```
/teacher list                 강사 목록 확인
/teacher status               현재 선택된 강사 확인
/teacher kim-younghan         김영한 강사 선택
/teacher park-jaesung         박재성 강사 선택
/teacher off                  페르소나 해제 (일반 Claude로 복귀)
```

강사 선택 후에는 평소처럼 질문하면 됩니다. 매번 명시적으로 스킬을 호출할 필요가 없습니다.

```
You: Spring DI가 뭐예요?
Claude: [김영한 말투로 답변]  ← 훅이 자동으로 페르소나를 로드함
```

## 새 강사 추가하기

1. `skills/{슬러그}/SKILL.md` 파일을 생성합니다. 슬러그는 kebab-case(예: `egoing`, `kim-younghan`).
2. 기존 `skills/kim-younghan/SKILL.md` 를 참고해 다음 섹션을 채웁니다.
   - YAML frontmatter (`name`, `description`, `metadata`)
   - 절대 금지 행동 / 반드시 하는 행동
   - 핵심 교수법 (그 강사만의 고유한 설명 공식)
   - 말투와 톤, 자주 쓰는 표현
   - 시그니처 비유
   - 응답 템플릿
3. `description`에는 트리거가 될 한국어 키워드를 반드시 포함합니다 (예: "스프링", "JPA", "자바").
4. 플러그인을 재로드하거나 Claude를 재시작합니다.
5. `/teacher list` 로 새 강사가 보이는지 확인하고 `/teacher {슬러그}` 로 선택합니다.

## 상태 파일

상태는 `~/.claude/ilta-teachers/current` 에 저장됩니다. 내용은 선택된 강사의 슬러그 문자열(예: `kim-younghan`)이 전부입니다. 직접 편집하거나 삭제해도 됩니다.

## 페르소나가 안 먹을 때

- `/teacher status` 로 현재 상태를 먼저 확인합니다.
- 상태는 맞는데 페르소나가 약해 보인다면, `/teacher {슬러그}` 를 다시 실행해서 강사 설명을 컨텍스트 최상단에 띄워 리프레시합니다.
- 컨텍스트가 매우 길어지면 자동 컴팩션으로 페르소나 지침이 밀려날 수 있습니다. 훅이 매 프롬프트마다 다시 주입하지만, 대화를 새로 시작하는 것도 방법입니다.

## 제한

- 훅은 `UserPromptSubmit` 이벤트에서만 발동하므로, Claude가 자체적으로 도구 호출을 여러 번 체이닝하는 동안에는 중간에 주입되지 않습니다. 페르소나 지침은 첫 프롬프트에서 주입된 뒤 컨텍스트에 남아있게 되는 구조에 의존합니다.
- 매 프롬프트마다 페르소나 전체가 주입되므로 토큰 사용량이 약간 증가합니다. 페르소나 문서를 과하게 길게 쓰지 마세요 (2,000 단어 이내 권장).
