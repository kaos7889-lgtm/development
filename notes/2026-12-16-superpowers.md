# Superpowers 플러그인: 바로 만들지 않고 생각부터 하게 하기

출처: 인스타그램 engineer.max.ai 게시물 → 원본 github.com/obra/superpowers (MIT 라이선스)
2026-12-16 확인: Anthropic 공식 마켓플레이스(`claude-plugins-official`)에 등록돼 있고, Claude Code 2.1.348에서 v7.0.2가 설치되는 것까지 확인했습니다. 게시물에 나온 "깃허브 별 33만 개"는 확인하지 못했습니다.

## 무엇을

켜 두면 Claude가 요청을 받자마자 코드를 짜지 않고 정해진 순서를 따릅니다. 스킬이 자동으로 작동하므로 따로 부를 필요가 없습니다.

1. **brainstorming:** 진짜 원하는 게 뭔지 먼저 묻고, 이해한 내용을 되짚어 확인합니다.
2. **writing-plans:** 일을 2~5분짜리 작업으로 쪼개고, 작업마다 고칠 파일과 확인 방법을 적습니다.
3. **test-driven-development:** 실패하는 테스트를 먼저 만들고, 통과할 때까지 고칩니다.
4. **requesting-code-review:** 단계마다 계획과 비교해 스스로 검토합니다.

이 밖에 systematic-debugging(원인부터 찾는 디버깅), verification-before-completion(완료라고 말하기 전 확인), writing-skills(스킬 만들기) 같은 스킬도 들어 있습니다.

## 어떻게

```bash
cd ~/claude-learning && git pull
./setup-plugins.sh        # superpowers 포함 8개 설치
./setup-low-load.sh       # 다시 실행하면 Superpowers용 순차 처리 지침이 추가됨
```

또는 Claude Code 안에서 `/plugin install superpowers@claude-plugins-official`을 실행합니다.
첫 요청 문장은 `prompts/superpowers-first-ask.md`에 있습니다.

## 주의점 (이 Mac 설정에서 특히 중요)

- **기본 실행 방식이 서브에이전트 병렬 작업입니다.** `subagent-driven-development`는 작업마다 새 서브에이전트를 띄우고, `dispatching-parallel-agents`는 여러 개를 동시에 띄웁니다. 메모리가 부족한 이 Mac에는 맞지 않습니다.
  - 대신 `executing-plans`를 씁니다. 현재 세션에서 순서대로 실행하고 마지막에 한 번 검토하는 방식으로, README에서도 가장 가벼운 방식(cheapest)이라고 설명합니다.
  - `setup-low-load.sh`의 전역 지침에 이 내용을 넣어 두었습니다. 서브에이전트 동시 실행 제한(1개)도 함께 걸려 있습니다.
- **git worktree로 작업 폴더를 새로 만듭니다.** 그 폴더에서 설치·빌드를 다시 하므로 디스크와 메모리를 더 씁니다. 지침에는 "먼저 사용자에게 묻기"로 넣었습니다.
- **오래 자율 작업을 합니다.** 몇 시간씩 이어서 작업할 수 있습니다. 메모리 감시(`setup-mem-guard.sh`)를 켜 두는 것이 좋습니다.
- **간단한 일에는 과합니다.** 한 줄 수정에도 질문과 계획을 거칩니다. 필요 없을 때는 `claude plugin disable superpowers@claude-plugins-official`로 끕니다.
- **텔레메트리:** brainstorming의 시각 보조 기능이 제작사 로고를 불러올 때 버전 정보가 전송됩니다. 끄려면 환경 변수 `SUPERPOWERS_DISABLE_TELEMETRY=1`을 설정합니다.
