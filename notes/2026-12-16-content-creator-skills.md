# 콘텐츠 제작용 클로드 플러그인·스킬 10개

출처: 인스타그램 junhizm_ 릴스 ("한 달 치 릴스, 이제 5분이면 만들어요")
2026-12-16에 하나씩 실제 출처를 찾아 확인했습니다. 설치 가능한 것은 Claude Code 2.1.348에서 직접 설치해 봤습니다.

## 확인 결과

| # | 릴스 속 이름 | 실제 출처 | 상태 |
|---|---|---|---|
| 1 | Skill Creator | `skill-creator@claude-plugins-official` (Anthropic) | 이미 설치 목록에 있음 |
| 2 | Reels Scripting | 출처 불명 (릴스 작성자가 DM으로만 공개) | **설치 안 함** |
| 3 | Repurpose | 출처 불명 | **설치 안 함** |
| 4 | Nano Banana | 비슷한 이름의 개인 저장소가 여러 개 있고, 모두 Gemini API 키가 필요함 | **설치 안 함**. 이미 연결된 힉스필드 커넥터로 대신 가능 |
| 5 | Remotion | `remotion-dev/skills` (Remotion 공식) | 추가 (skills CLI) |
| 6 | Marketing 플러그인 | `marketing@knowledge-work-plugins` (Anthropic) | 추가 |
| 7 | Marketing Skills | `marketing-skills@marketingskills` (coreyhaines31, MIT) | 추가 |
| 8 | Firecrawl | `firecrawl@claude-plugins-official` (공식 마켓플레이스) | 추가 |
| 9 | Frontend Design | `frontend-design@claude-plugins-official` (Anthropic) | 이미 설치 목록에 있음 |
| 10 | Document Skills | `document-skills@anthropic-agent-skills` (Anthropic) | 추가 |

## 설치

```bash
cd ~/claude-learning && git pull
./setup-plugins.sh
```

## 하나씩 쓰는 법

- **Remotion:** 말로 설명하면 리액트 코드로 영상을 만듭니다. 예: `/remotion-create 레코드 가게 홍보 영상 만들어 줘`, 미리보기는 `/remotion-studio`, 파일로 내보내기는 `/remotion-render`입니다.
  - 라이선스: 개인과 3명 이하 조직은 무료이고, 그보다 큰 회사는 유료 라이선스가 필요합니다.
- **Marketing (Anthropic):** 콘텐츠 기획, 캠페인 계획, 브랜드 말투 유지에 씁니다.
- **Marketing Skills:** 카피라이팅, 전환율(CRO), 가격, 심리, SEO 스킬이 묶여 있습니다. 쓸 일이 많지 않으면 필요한 것만 골라 설치해도 됩니다. 예: `npx skills add coreyhaines31/marketingskills --skill copywriting`
- **Firecrawl:** 경쟁사 사이트를 읽어서 정리합니다. 원격 MCP 서버라 처음 쓸 때 로그인이 필요하고, 무료 사용량을 넘기면 요금이 나옵니다.
- **Document Skills:** "이 내용으로 PPT 만들어 줘"라고 하면 실제 .pptx 파일을 만듭니다. 엑셀, 워드, PDF도 됩니다.
- **썸네일 (Nano Banana 대신):** 이미 연결된 힉스필드 커넥터로 claude.ai에서 이미지를 만듭니다. API 키를 따로 받을 필요가 없습니다.

## 주의점

- **릴스 대본·리퍼포징 스킬은 출처가 불분명합니다.** DM으로 받은 파일은 내용을 직접 읽어 보고 설치하세요. 스킬은 Claude와 같은 권한으로 실행되기 때문입니다. 받으시면 여기에 붙여 주세요. 확인한 뒤 `skill-creator`로 정리해 드리겠습니다.
- **스킬이 많아지면 Claude가 처음에 읽는 내용이 늘어납니다.** 안 쓰는 것은 `claude plugin disable <이름>`으로 꺼 둡니다.
- **Remotion 렌더링은 무겁습니다.** 영상을 렌더링할 때 메모리와 CPU를 많이 씁니다. 메모리 감시(`setup-mem-guard.sh`)를 켜 두세요.
