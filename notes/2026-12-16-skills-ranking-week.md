# 이번 주 많이 설치된 에이전트 스킬 (skills.sh 순위)

출처: 인스타그램 ai_skill_note 릴스. skills.sh는 이 환경의 네트워크에서 막혀 있어서 순위와 설치 수(1위 13만 5천 회)는 확인하지 못했습니다. 각 스킬의 출처와 설치 방법은 원본 저장소에서 확인했습니다 (2026-12-16).

| 순위 | 스킬 | 출처 | 이 저장소에서 |
|---|---|---|---|
| 1 | agent-browser | vercel-labs/agent-browser (Apache 2.0, v0.45.1) | 선택 설치: `./setup-plugins.sh --with-agent-browser` |
| 2 | hyperframes | heygen-com/hyperframes (Apache 2.0), 공식 마켓플레이스 | 기본 설치에 추가 |
| 3 | remotion-best-practices | remotion-dev/skills | 이미 설치 목록에 있음 |
| 5 | frontend-design | Anthropic | 이미 설치 목록에 있음 |

## agent-browser

- 에이전트가 웹사이트를 직접 조작하는 명령줄 도구입니다. 페이지를 짧은 텍스트로 바꿔 읽고(`snapshot`), `@e1` 같은 번호로 버튼을 누릅니다.
- **기본 설치에 넣지 않은 이유:**
  - Playwright 플러그인과 하는 일이 겹칩니다. 둘 다 두면 브라우저가 두 종류 뜰 수 있습니다.
  - Claude Code와 별개로 브라우저를 띄워 두고, 명령이 없어도 최대 1시간 동안 켜 둡니다.
- **둘 중 하나만 쓰는 것을 권합니다.**
  - agent-browser로 바꾸려면: `claude plugin disable playwright@claude-plugins-official` → `./setup-plugins.sh --with-agent-browser`
  - 다 쓴 뒤에는 `agent-browser close`로 브라우저를 닫습니다.
- **메모리 감시:** Claude Code 밖에서 계속 떠 있는 자동화 브라우저도 "자동화 브라우저" 묶음으로 따로 잡아서 한도를 넘으면 종료합니다. 평소 쓰는 Chrome은 건드리지 않습니다.

## hyperframes

- HTML, CSS, 애니메이션으로 만든 화면을 MP4 영상으로 렌더링합니다. Remotion과 비슷하지만 React가 필요 없습니다.
- Node.js 22.19 이상이 필요합니다.
- 설치할 때 "플러그인이 쓰는 패키지 일부가 설치되지 않았다"는 경고가 나왔습니다. 일부 기능이 안 되면 `npx skills add heygen-com/hyperframes`로 다시 설치합니다.
- **설치 없이 쓰는 방법:** claude.ai 커넥터 디렉터리에도 "HyperFrames by HeyGen"이 있어서, 채팅에서 바로 쓸 수 있습니다.
- 렌더링이 무거우니 메모리 감시를 켜 두세요.

## 디자인 팁

AI가 만든 화면이 다 비슷해 보이면 "제목 위 영어 대문자 이름표, 버튼 끝 화살표부터 빼 달라"고 하세요. 요청 문장은 `prompts/no-ai-look-design.md`에 있습니다.
