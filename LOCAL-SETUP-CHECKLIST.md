# Local setup verification checklist

- [ ] Node.js 20+ installed (`node -v`)
- [ ] Project opened at repository root in VS Code
- [ ] `npm start` starts server without errors
- [ ] Home page opens at `http://127.0.0.1:3000`
- [ ] `/api/health` returns `status: ok`
- [ ] `npm test` passes
- [ ] Seven Claude Code subagents are listed by Claude Code
- [ ] `.env` is ignored by Git (`git check-ignore .env`)
- [ ] `git status` contains no credentials or private files
- [ ] GitHub remote points to the intended repository

Passing this checklist validates only the local starter and agent file discovery, not the production GATEMAN system.
