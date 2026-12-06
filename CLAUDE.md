# agency-work

Client work for the Agency Crew. The crew (15 agents in .claude/agents, the architect skill,
/agency and /agency-brief commands) is copied in from zorrobem/agency-crew by
`scripts/sync-crew.sh` - edit agents in agency-crew, then re-sync.

- One folder per client: `clients/<client-slug>/.agency/` (brief.md, plan.md, outputs/, site/...).
- When running the crew for a client, treat `clients/<client-slug>/` as the working folder,
  so the crew's `.agency/...` paths land in that client's folder. Ask which client if unclear.
- Commit finished deliverables so they survive the session.
- Never invent client facts, results or testimonials.
