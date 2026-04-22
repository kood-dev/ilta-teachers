# Codex · Antigravity · AGENTS.md 호환 도구 연동

OpenAI Codex CLI, Google Antigravity IDE 등 **AGENTS.md 규격을 지원하는 모든 에이전트 도구**를 위한 연동입니다.

AGENTS.md는 에이전트가 프로젝트를 이해하고 작업하기 위한 지침을 담는 표준 마크다운 파일입니다. 이 폴더의 강사 파일을 `AGENTS.md` 라는 이름으로 프로젝트(또는 사용자 설정 위치)에 두면 해당 강사 페르소나가 자동으로 로드됩니다.

---

## 방법 A: 프로젝트별 설치 (가장 간단)

공부하려는 프로젝트에서:

```bash
# 김영한 강사를 이 프로젝트에 적용
curl -sL https://raw.githubusercontent.com/<USER>/ilta-teachers/main/integrations/agents-md/teachers/kim-younghan.md \
  -o AGENTS.md
```

또는 저장소를 clone한 경우:

```bash
cp /path/to/ilta-teachers/integrations/agents-md/teachers/kim-younghan.md ./AGENTS.md
```

이제 해당 프로젝트 디렉토리에서 `codex` 또는 Antigravity를 실행하면 매 세션마다 김영한 페르소나로 답변합니다.

강사 전환은 AGENTS.md 파일 교체만 하면 됩니다.

---

## 방법 B: 전역 설치 + CLI 전환 (Claude Code 훅과 동등 경험)

`teacher` CLI를 설치하면 한 번 선택한 강사가 **모든 프로젝트**에 적용되며, 명령 한 줄로 전환할 수 있습니다. Claude Code의 `/teacher` 명령과 동등한 경험을 Codex/Antigravity에서도 제공합니다.

### 설치

```bash
curl -sL https://raw.githubusercontent.com/<USER>/ilta-teachers/main/integrations/agents-md/install.sh | bash
```

설치 스크립트가 하는 일:
1. 저장소를 `~/.ilta-teachers` 에 clone
2. `~/.local/bin/teacher` 에 `teacher` CLI 심링크 생성
3. `~/.local/bin` 을 PATH에 추가하는 안내 출력

### 사용

```bash
teacher list                  # 사용 가능한 강사 목록
teacher status                # 현재 선택된 강사 확인
teacher kim-younghan          # 김영한 강사로 전역 전환
teacher park-jaesung          # 박재성 강사로 전환
teacher off                   # 페르소나 해제
```

`teacher <name>` 을 실행하면 다음 위치에 AGENTS.md가 쓰여집니다(존재하는 도구만):

- `~/.codex/AGENTS.md` — Codex CLI가 모든 세션에서 읽는 전역 설정
- `~/.antigravity/AGENTS.md` — Antigravity 전역 설정

프로젝트별 AGENTS.md가 이미 있다면 해당 파일이 우선합니다. 전역 설정은 명시적 프로젝트 설정이 없는 모든 세션에 적용됩니다.

---

## 직접 붙여넣기 (가장 수동)

위 방법들을 쓰지 않고 각 도구의 설정 UI에 직접 페르소나 내용을 붙여넣어도 됩니다.

- **Codex CLI:** `~/.codex/config.toml` 의 `instructions` 필드
- **Antigravity:** 설정 → Agent instructions

`teachers/kim-younghan.md` 의 본문을 복사해서 붙여넣으세요.

---

## 새 강사 추가

`teachers/<슬러그>.md` 파일을 추가하고 저장소에 push하면 됩니다. `teacher list` 명령이 자동으로 새 강사를 인식합니다.

## 제한

- AGENTS.md는 **텍스트 지침**일 뿐입니다. Codex/Antigravity에서 "파일을 수정하지 마라" 같은 규칙은 모델이 자율적으로 지켜야 하는 내용이며, Claude Code 훅처럼 **강제 차단**하지는 않습니다.
- 실제로 어기는 경우가 반복되면 해당 강사의 "절대 금지 행동" 섹션 문구를 더 강하게 다듬어 PR을 보내주세요.
