# Agent workflow

How several AI coding sessions work on one project without getting in each other's way, and how a new session or account goes on after a sudden stop. It holds only agent behaviour, nothing about a particular project.

## Set up a project

1. Copy `WORKFLOW.md` and `GUIDE.md` into the root of the project.
2. Copy everything in `templates/` there too, including the hidden `.claude/` folder and `.gitattributes`. If the project already has `CLAUDE.md`, `AGENTS.md`, `.gitattributes` or `.claude/settings.json`, add the text to them instead of replacing them.
3. Fill in the places in `<angle brackets>`: the teams, the live test, the output folders, the limits and the date in `WORKFLOW_CHANGELOG.md`.
4. Add `.local/` to `.gitignore`.
5. Optional: to let one person control the rules, write their handle into `.claude/OWNER`.
6. Commit and push.

From then on, one request such as "continue" is enough to start or resume work.

## Files

| File | For |
| --- | --- |
| [WORKFLOW.md](WORKFLOW.md) | the rules |
| [GUIDE.md](GUIDE.md) | for people: what to type and what to expect |
| [CHANGELOG.md](CHANGELOG.md) | change log of these rules |
| [templates/CLAUDE.md](templates/CLAUDE.md) | entry point every session reads by itself |
| [templates/AGENTS.md](templates/AGENTS.md) | the same for tools that read `AGENTS.md` |
| [templates/STATE.md](templates/STATE.md) | what is going on now and the next step |
| [templates/WORKFLOW_CHANGELOG.md](templates/WORKFLOW_CHANGELOG.md) | change log of one project |
| [templates/notes/team.md](templates/notes/team.md) | note of one lead |
| [templates/notes/work/task.md](templates/notes/work/task.md) | note of one worker |
| [templates/notes/confirmed/_TEMPLATE.md](templates/notes/confirmed/_TEMPLATE.md) | decisions the owner confirmed |
| [templates/BRIEF.md](templates/BRIEF.md) | how an order to a session looks |
| [templates/READY.md](templates/READY.md) | how a finished piece of work is reported |
| [templates/.claude/SKILL_RULES.md](templates/.claude/SKILL_RULES.md) | owner of the rules, compatibility of scripts |
| [templates/.claude/hooks/workflow-sync.sh](templates/.claude/hooks/workflow-sync.sh) | shows unseen log entries on the next prompt |
| [templates/.claude/hooks/skill-guard.sh](templates/.claude/hooks/skill-guard.sh) | blocks edits of the rules by others than the owner |
| [templates/.claude/scripts/log-since.sh](templates/.claude/scripts/log-since.sh) | reads a change log from a given version |
| [templates/.claude/settings.json](templates/.claude/settings.json) | wires the two hooks in Claude Code |

`BRIEF.md` and `READY.md` are patterns for messages.
