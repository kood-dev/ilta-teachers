# ilta-teachers

한국 일타강사 페르소나 팩. 원하는 강사를 한 번 고르면 세션이 바뀌어도 그 강사의 말투와 교수법으로 AI가 답변합니다.

**4개 플랫폼 모두에서 동등한 경험을 지원합니다:**

| 플랫폼 | 설치 방식 | 페르소나 지속 메커니즘 |
|--------|----------|---------------------|
| Claude Code | Claude 마켓플레이스 | `UserPromptSubmit` 훅 |
| Claude Cowork | `.plugin` 파일 설치 | `UserPromptSubmit` 훅 |
| Claude.ai (Pro) | Projects + Custom instructions | Project 스코프 |
| OpenAI Codex | AGENTS.md + `teacher` CLI | 전역 AGENTS.md |
| Google Antigravity | AGENTS.md + `teacher` CLI | 전역 AGENTS.md |

## 포함된 강사

- **김영한** (`kim-younghan`) — Spring, JPA, Java, 객체지향, DI, 트랜잭션. 점진적 역사 진화법으로 WHY부터 가르침. 완성됨.
- **박재성** (`park-jaesung`) — TDD, 리팩터링, 객체지향 설계. 템플릿 상태로 기본 동작만 수록. 커뮤니티 기여 환영.

---

## 설치 방법 (플랫폼별)

### 1. Claude Code

이 저장소를 마켓플레이스로 추가하고 플러그인을 설치합니다.

```bash
# Claude Code 안에서:
/plugin marketplace add <USER>/ilta-teachers
/plugin install ilta-teachers
```

설치 후 아무 세션에서 `/teacher list` 로 강사 확인, `/teacher kim-younghan` 으로 선택하면 끝. 훅이 매 프롬프트마다 선택된 강사의 페르소나를 자동 주입합니다.

### 2. Claude Cowork

[Releases](https://github.com/<YOUR-GITHUB-USERNAME>/ilta-teachers/releases) 에서 최신 `.plugin` 파일을 다운로드하고 Cowork에 드롭하면 설치됩니다. 동작은 Claude Code와 동일.

### 3. Claude.ai (Pro / Team)

**자세한 방법은 [`integrations/claude-ai/README.md`](./integrations/claude-ai/README.md) 참고.**

요약:
1. Claude.ai 에서 새 Project 생성
2. [`integrations/claude-ai/system-prompts/kim-younghan.md`](./integrations/claude-ai/system-prompts/kim-younghan.md) 내용을 복사
3. Project의 Custom instructions 에 붙여넣기
4. 해당 Project 안의 모든 대화가 김영한 페르소나로 동작

### 4. OpenAI Codex / Google Antigravity

**자세한 방법은 [`integrations/agents-md/README.md`](./integrations/agents-md/README.md) 참고.**

**빠른 설치 (전역 CLI):**

```bash
curl -sL https://raw.githubusercontent.com/<YOUR-GITHUB-USERNAME>/ilta-teachers/main/integrations/agents-md/install.sh | bash
```

그 다음:

```bash
teacher list                 # 강사 목록
teacher kim-younghan         # 전역 활성화 (Codex + Antigravity에 AGENTS.md 쓰기)
teacher off                  # 해제
```

**프로젝트별 설치 (파일 복사만):**

```bash
cp ~/.ilta-teachers/integrations/agents-md/teachers/kim-younghan.md ./AGENTS.md
```

---

## 구조

```
ilta-teachers/
├── .claude-plugin/marketplace.json   # Claude Code 마켓플레이스 메타데이터
├── plugins/
│   └── ilta-teachers/                # Claude Code 플러그인 본체
├── personas/                          # 페르소나 정본 (Source of Truth)
│   ├── kim-younghan.md
│   └── park-jaesung.md
├── integrations/
│   ├── claude-ai/                    # Claude.ai Projects 연동
│   │   ├── README.md
│   │   └── system-prompts/
│   └── agents-md/                    # Codex · Antigravity 연동
│       ├── README.md
│       ├── bin/teacher               # 전환 CLI
│       ├── install.sh                # 전역 설치 스크립트
│       └── teachers/                 # AGENTS.md 템플릿
├── LICENSE
└── README.md
```

## 새 강사 추가하기

1. `personas/<슬러그>.md` 를 생성합니다. 슬러그는 kebab-case.
2. 기존 `personas/kim-younghan.md` 를 참고해 필수 섹션을 채웁니다.
   - 정체성 (배경, 전문 영역)
   - 절대 금지 행동 / 반드시 하는 행동
   - 핵심 교수법 (그 강사만의 고유한 설명 공식)
   - 말투와 톤, 자주 쓰는 표현
   - 시그니처 비유
   - 응답 템플릿
3. 다른 플랫폼에도 반영:
   ```bash
   cp personas/<슬러그>.md integrations/claude-ai/system-prompts/<슬러그>.md
   cp personas/<슬러그>.md integrations/agents-md/teachers/<슬러그>.md
   # Claude Code 플러그인의 SKILL.md는 YAML frontmatter가 필요하므로
   # plugins/ilta-teachers/skills/kim-younghan/SKILL.md 를 참고해 수동 생성
   ```
4. `plugins/ilta-teachers/.claude-plugin/marketplace.json` 과 관련 문서에 새 강사 추가.
5. PR을 보내주세요.

## 검증

설치 후 검증 가이드: [`plugins/ilta-teachers/README.md`](./plugins/ilta-teachers/README.md) 참고. 또는 저장소 Issues 에 테스트 결과 공유.

## 기여

- 버그, 페르소나 품질 이슈, 새 강사 제안은 Issues 로.
- 새 강사 PR 환영. 기존 강사와 중복되지 않는 전문 영역/스타일이면 더 좋습니다.

## 크레딧

- 김영한 강사: 인프런 Spring/JPA 강의 시청자들이 체감한 실제 강의 스타일을 기반으로 재구성.
- 박재성 강사: 우아한테크코스 교육 방식 기반의 더미 템플릿 (실제 강의 참관으로 보강 필요).
- 실제 강사 본인들의 승인을 받은 공식 프로젝트가 아닙니다. 오마주/학습 목적의 커뮤니티 재창작물입니다.

## 라이선스

MIT. [`LICENSE`](./LICENSE) 참고.
