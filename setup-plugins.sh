#!/usr/bin/env bash
# 추천 플러그인을 사용자 범위(user)로 설치해 모든 프로젝트에서 쓰게 한다.
# 이미 설치된 것은 그대로 두고, 실패한 항목은 끝에 모아 보여 준다.
# 사용법: ./setup-plugins.sh                       기본 설치
#         ./setup-plugins.sh --with-agent-browser  agent-browser(브라우저 조작 CLI)도 설치
set -uo pipefail

command -v claude >/dev/null || { echo "claude CLI가 없습니다. 먼저 Claude Code를 설치하세요."; exit 1; }

marketplaces=(
  anthropics/claude-plugins-official   # Anthropic 공식
  anthropics/knowledge-work-plugins    # 업무용 (design 등)
  anthropics/skills                    # Anthropic 문서 스킬 (엑셀·워드·PPT·PDF)
  coreyhaines31/marketingskills        # 마케팅 스킬 묶음 (MIT)
)

plugins=(
  frontend-design@claude-plugins-official   # 완성도 있는 UI 제작
  skill-creator@claude-plugins-official     # 스킬 만들기·테스트
  context7@claude-plugins-official          # 라이브러리 최신 문서
  playwright@claude-plugins-official        # 브라우저로 화면 확인
  figma@claude-plugins-official             # 피그마 시안 → 코드
  vercel@claude-plugins-official            # 사이트 배포
  design@knowledge-work-plugins             # 디자인 비평·UX 문구·접근성
  superpowers@claude-plugins-official       # 바로 만들지 않고 질문→계획→테스트→검토 순서로 개발
  firecrawl@claude-plugins-official         # 웹사이트 검색·수집 (경쟁사 분석). 처음 쓸 때 로그인
  marketing@knowledge-work-plugins          # Anthropic 마케팅 비서 (콘텐츠·캠페인·브랜드 보이스)
  marketing-skills@marketingskills          # 카피·가격·심리·SEO 스킬 묶음
  document-skills@anthropic-agent-skills    # 말 한 줄로 엑셀·워드·PPT·PDF 파일 만들기
  hyperframes@claude-plugins-official       # HTML로 만든 화면을 MP4 영상으로 (HeyGen, Node 22.19 이상)
)

failed=()

for m in "${marketplaces[@]}"; do
  claude plugin marketplace add "$m" >/dev/null 2>&1 || true   # 이미 있으면 무시
done

for p in "${plugins[@]}"; do
  if claude plugin install --scope user "$p" >/dev/null 2>&1; then
    echo "설치: $p"
  else
    echo "실패: $p"
    failed+=("$p")
  fi
done

# Remotion 스킬: 말로 설명하면 모션그래픽 영상을 코드로 만든다 (플러그인이 아니라 skills CLI로 설치, Node.js 필요)
if command -v npx >/dev/null; then
  if npx -y skills@latest add remotion-dev/skills -g -a claude-code -y >/dev/null 2>&1; then
    echo "설치: remotion-dev/skills (~/.claude/skills/remotion-*)"
  else
    echo "실패: remotion-dev/skills"; failed+=("remotion-dev/skills")
  fi
else
  echo "건너뜀: remotion-dev/skills (Node.js가 없음)"
fi

# agent-browser: Playwright와 역할이 겹치고 브라우저를 최대 1시간 띄워 두므로 원할 때만 설치
if [ "${1:-}" = "--with-agent-browser" ]; then
  if npm install -g agent-browser >/dev/null 2>&1 && agent-browser install >/dev/null 2>&1 \
     && npx -y skills@latest add vercel-labs/agent-browser -g -a claude-code -y >/dev/null 2>&1; then
    echo "설치: agent-browser (CLI + 스킬)"
  else
    echo "실패: agent-browser"; failed+=("agent-browser")
  fi
fi

echo
claude plugin list
if [ ${#failed[@]} -gt 0 ]; then
  echo
  echo "실패한 플러그인 (claude 실행 후 /plugin install <이름> 으로 다시 시도): ${failed[*]}"
  exit 1
fi
echo
echo "완료. Claude Code를 다시 시작하면 적용됩니다. figma, vercel은 처음 쓸 때 로그인 창이 뜹니다."
