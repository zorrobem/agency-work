# agency-work

Client work for the Agency Crew. The crew (15 agents in .claude/agents, the architect skill,
/agency and /agency-brief commands) is copied in from zorrobem/agency-crew by
`scripts/sync-crew.sh` - edit agents in agency-crew, then re-sync.

- One folder per client: `clients/<client-slug>/.agency/` (brief.md, plan.md, outputs/, site/...).
- When running the crew for a client, treat `clients/<client-slug>/` as the working folder,
  so the crew's `.agency/...` paths land in that client's folder. Ask which client if unclear.
- Commit finished deliverables so they survive the session.
- Never invent client facts, results or testimonials.

## Time zone

Bem works in **Bangkok time (Asia/Bangkok, UTC+7)**. Use it for every schedule, reminder, cron job (`CRON_TZ=Asia/Bangkok`), report date and time shown to Bem. A time given without a zone means Bangkok time. When quoting UTC times from logs, CI or APIs, convert them and keep the UTC value in brackets, e.g. `09:00 ICT (02:00 UTC)`.
This is about scheduling and communication only: do not change how the code stores or processes timestamps (keep UTC or timezone-aware values where the project already uses them).
