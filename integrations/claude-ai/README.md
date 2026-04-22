# Claude.ai (Web / Desktop) 연동

Claude.ai의 **Projects** 기능을 이용해 강사 페르소나를 유지합니다. Project 안의 모든 대화가 해당 페르소나로 동작합니다.

## 설치 방법

### 1단계: Project 생성

Claude.ai 사이드바에서 **Projects → + New project**.

프로젝트 이름은 원하는 대로(예: `김영한과 Spring 공부` 또는 그냥 `김영한 강사`).

### 2단계: 시스템 프롬프트 설정

생성한 Project의 **Project knowledge → Custom instructions** 섹션을 열고, [`system-prompts/kim-younghan.md`](./system-prompts/kim-younghan.md) 의 내용을 **전체 복사해서 붙여넣기** 합니다.

저장하면 끝입니다.

### 3단계: 사용

해당 Project에 들어가서 평소처럼 질문만 하면 됩니다. 모든 답변이 김영한 페르소나로 나옵니다.

```
You: 스프링 DI 설명해주세요
Claude: [김영한 말투로 답변]
```

## 강사 전환

강사마다 별도의 Project를 만들어 두는 것을 권장합니다.

- `김영한 강사` Project → `system-prompts/kim-younghan.md` 내용
- `박재성 강사` Project → `system-prompts/park-jaesung.md` 내용

사이드바에서 Project를 전환하는 것이 강사를 전환하는 가장 빠른 방법입니다.

또는 같은 Project 안에서 Custom instructions 내용을 교체해도 됩니다.

## 다른 방법: Claude Desktop

Claude Desktop 앱에서도 동일한 Projects UI를 사용합니다. 설치 방법은 웹과 동일합니다.

## 제한 사항

- Claude.ai의 Projects 기능은 **Pro 또는 Team 요금제**에서만 제공됩니다.
- 무료 요금제에서는 매번 대화 시작할 때 첫 메시지에 페르소나 내용을 붙여넣는 방식으로 대신할 수 있습니다(권장하지 않음 — 매번 복붙이 번거로움).
