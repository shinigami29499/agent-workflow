# Agent workflow

How several AI coding sessions work on one project without getting in each other's way, and how a new session or account goes on after a sudden stop. It holds only agent behaviour, nothing about a particular project.

## Set up a project

1. Copy `WORKFLOW.md` into the root of the project.
2. Copy the files in `templates/` there too: `CLAUDE.md`, `AGENTS.md`, `STATE.md` and the folder `notes/`. If the project already has a `CLAUDE.md` or `AGENTS.md`, add the text to it.
3. Fill in the places in `<angle brackets>`: the teams, the live test and the limits.
4. Commit and push.

From then on, one request such as "continue" is enough to start or resume work.

## Files

| File | For |
| --- | --- |
| [WORKFLOW.md](WORKFLOW.md) | the rules |
| [CHANGELOG.md](CHANGELOG.md) | patch notes of these rules |
| [templates/CLAUDE.md](templates/CLAUDE.md) | entry point every session reads by itself |
| [templates/AGENTS.md](templates/AGENTS.md) | the same for tools that read `AGENTS.md` |
| [templates/STATE.md](templates/STATE.md) | what is going on now and the next step |
| [templates/notes/team.md](templates/notes/team.md) | note of one team lead |
| [templates/notes/work/task.md](templates/notes/work/task.md) | note of one worker |
| [templates/BRIEF.md](templates/BRIEF.md) | how an order to a session looks |
| [templates/READY.md](templates/READY.md) | how a finished piece of work is reported |

`BRIEF.md` and `READY.md` are patterns for messages. They need not be copied into the project.
