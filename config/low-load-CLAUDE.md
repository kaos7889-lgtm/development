<!-- low-load:start -->
## 작업 방식 (Mac 과부하 방지)

- 작업은 **한 번에 하나씩** 순서대로 처리한다. 앞 작업이 끝난 것을 확인한 뒤 다음 작업을 시작한다.
- 서브에이전트(Agent)는 한 번에 하나만 띄우고, 여러 개를 동시에 띄우지 않는다.
- 빌드, 테스트, 설치, 개발 서버처럼 무거운 명령은 동시에 실행하지 않는다.
- 개발 서버나 브라우저(Playwright)를 띄웠다면 확인이 끝난 뒤 바로 종료한다.
- 여러 파일을 고칠 때도 한 파일씩 수정하고 확인한다.
- Superpowers 플러그인을 쓸 때는 계획 실행에 `executing-plans`(현재 세션에서 순서대로 진행)를 쓴다. `subagent-driven-development`, `dispatching-parallel-agents`는 쓰지 않는다. `using-git-worktrees`로 작업 폴더를 새로 만들어야 하면 먼저 사용자에게 묻는다.
<!-- low-load:end -->
