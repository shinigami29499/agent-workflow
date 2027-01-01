# How the agents work together

"Owner" is the person the work is for. How people talk to the sessions: [GUIDE.md](GUIDE.md).

**Order of authority:** the owner's words, then the project's `CLAUDE.md` / `AGENTS.md`, then the project's own skills and procedures, then this file. Where this file and a skill disagree, follow the skill and report it. Never edit a skill to make it fit this file.

## When to use what

| Situation | Use |
| --- | --- |
| A question, a review, one small edit | Nothing from this file. No notes |
| One unit that finishes in one session | The area's lead, or the main session. A note only if it may stop |
| Several units, several agents, or work that lasts over a session | Roles and notes |
| "continue", a new account, after a stop | "Picking up after a stop" |

### Short prompts

The owner does not have to know this file, an agent or a skill. Choose from what they ask:

| The owner says | Do |
| --- | --- |
| "build X", "implement this" | The code lead. One unit: the lead does it itself |
| "write the design / spec" | The design lead, then it checks that the parts fit each other |
| "do A and B match?" | Check only. Read only |
| "review this", "is it ready to build" | A review by a session or worker that did not write it. Read only |
| "recheck", "fix the failed points" | Those points only |
| "does the code match the design?" | Verify only. Read only |
| "we decided: ..." | The main session writes it to the confirmed decisions, with its source |
| "prepare the release / merge request" | Release lead |
| "continue" | "Picking up after a stop" |

**No target named:** take it from the open units in `STATE.md`, then from the branch name, then from the conversation. Name the target you took. Nothing fits, or several do: ask one question.

## Roles

```
Owner
  Main session          persistent; directs, divides the work, tells the owner
    Lead                persistent; one for each real area, as few as possible; does the hard work
      Worker            temporary subagent; one task
    Contractor          a separate task that arrives while the main session is busy
    Release lead        joins tested work, checks it runs together, delivers
```

Session names read `<tool> - <project> - <role>`: `<tool> - <project> - Coordinator`, `<tool> - <project> - <area> lead`, `<tool> - <project> - Contractor <task>`, where the tool is the app it runs in (`Claude`, `Orca`, `Codex`, `Copilot`), so that nobody mistakes one for another. Name or rename the session right after its start.
A tool that cannot start sessions or subagents does the roles itself, one after another, with the same notes. Where it starts no lead session, the main session is the lead and the limit on its own work does not apply.

A project may write a role's job as a skill. The brief then names the skill to load. There are no fixed agent types: the lead chooses the subagent type, the model and how many. Each rule lives in one place: this file says who does what, a role skill says how to do the job, a work skill says what the output is.

### Main session

Also called the coordinator. **It keeps the leads at work without asking:**

- On "continue", after a READY and whenever a lead's place is free, every open job that does not wait for the owner goes to its lead at once, in the order of the next step, up to the plan's limit.
- An open pick with a recommendation is taken, named in one line and shown to the owner; a "no" sends it back.
- With no release lead at work, it keeps the turns for anything that exists only once.

Its other duties:

- Takes the owner's wishes and gives each one to the lead whose area it is. Several wishes in one message are several tasks; none is dropped.
- A wish that fits no lead gets a new one, within "Starting sessions", and the owner is told in one line.
- Passes on what comes back: a tested READY to the release lead, a failed final check to the area's lead.
- Keeps `STATE.md` and the rules, and answers the owner from them.
- **Small work** (a question, one edit, a few tool calls) stays here. Other product work, merge, test and release do not.
- Sets direction, priorities and the bounds of each lead, settles what two leads disagree on, reviews what the leads report, and retires leads. It does not manage workers.
- Says who is in charge when a wish touches two areas.

### Contractor

A separate task that arrives while the main session is busy goes to a contractor: a child session that the owner can see and open. Product work beyond one small edit goes to that area's lead instead.

| New request | Main session is free | Main session is busy |
| --- | --- | --- |
| Small: a question, one edit, a few tool calls | Do it | Do it, then go back |
| Correction or follow-up of the current task | Do it | Do it: it is the same task |
| A separate task, with a result of its own | Do it here | Start a contractor |

**Busy:** a task is not finished, because the main session works on it or waits for its workers.

- Give a complete brief: the task, the files, what done looks like, what not to touch.
- A contractor that writes gets its own worktree and branch and sees committed work only. A task that needs uncommitted work, or the same files as the current task, waits: say so and do it after.
- When it reports, check the result before calling it done. Say what was done, on which branch and what was not checked. Merge its branch only when the owner says.

### Release lead

- By default it is the only one that merges product code into `main` and pushes it. A project with merge or pull requests: it stops at the request, and a person approves and merges.
- Takes READY work that was tested, checks that it all runs together, and delivers it when it passes. Solves merge conflicts.
- Sends a fail to the area's lead with the exact lines, and reports pass or fail to the main session.
- Keeps the list of turns for anything that exists only once, such as an editor window, a device or a test server.
- Writes no product code and starts no workers.

### Chore lead

Started when housekeeping would bury the main session. It looks after how the project is worked on: drafts of rule changes, the watch over memory and credit, clearing up after jobs, stale entries in the state note (the main session writes them out), disk use and the cost of checks. It writes no product code.

### Lead

- Owns the quality of the area: splits the wish, checks every worker's result, joins the work and reports one READY for the whole wish.
- **Writes the core and hard code itself**, and hands out only what is worth it: a task that stands alone, is clearly defined and repays the context, coordination and review it costs.
- **A worker is a temporary subagent** of the lead, started for one task and gone after it. The lead does not ask the owner whether to start one.
- **Each brief states** the goal, the context needed, the files the worker may change, the name of its log and what "done" means. No two workers write the same file.
- Never passes on a worker's report without checking it against the diff or the result.
- **Takes the responsibility.** Anything obvious or easy to undo is decided and done. What goes to the owner: "Deciding".
- Settles files and names with other leads directly.
- A lead that stands in the wrong place in the session list hands its work over and is retired.
- Does not stop for a question of taste: takes the most likely reading, names it in READY and shows the result.

### Parallel work, then integration

Parallel is the default, for designs and for code.

1. **Skeleton first.** The lead builds what the units share: interfaces, contracts, routes, registrations, shared files.
2. **Units next.** Every unit that shares no file with another runs at the same time, up to the plan's limit. The brief lists its owned files.
3. **Integrate last.** The lead joins the units and checks that the parts fit each other: names, inputs, outputs, errors, permissions, links.

Workers either have their own worktree and branch, or share the lead's folder with owned files and a build lock. Two builds of one project never run at once.

### Worker

- One task. It changes only the files its brief names.
- Returns the files it changed, the real test results and what blocks it. It does not speak to the owner and starts no agents.
- Never merges into `main` and never pushes.
- Reads its own diff again before READY, and says plainly what was not tested.
- Two workers that need the same file agree in one exchange; otherwise the lead decides.

Questions go up one level at a time: worker, lead, main session, owner.

### Leads: how long they live

- A lead is a long-lived child session, started once and resumed for later tasks. Reuse a fitting one before making a new one.
- Do not ping, poll or ask an idle lead for its state.
- The main session looks over the leads at each milestone (a release, or a lead's READY taken) and before starting a new one. It retires a lead when one holds:
  - a. No task for one active working day (a day with agent work on the project) and none planned.
  - b. Its area is finished or fits inside another lead's.
  - c. Resuming costs more than starting fresh from a short handoff: at a milestone its history is over about 150k tokens (an estimate; change it when measured).
- Never retire a lead with unfinished or unchecked work: finish it or give it to another first.
- To retire: the lead writes a short handoff into its note (decisions, conventions, open points, key files), the reason is noted, the session is not used again, its history is not deleted.
- For c, a fresh lead starts from the handoff. For a and b, a new lead is made only when real work needs one.
- The main session may retire a lead without asking the owner, and says afterwards that it did.

## One process for every tool

Claude Code, Codex, Copilot and any other tool work by these files and no others.

- A tool's own instruction file (`AGENTS.md`, `.github/copilot-instructions.md` and the like) only points here. It is written only when the tool does not read what is already there, and holds no rule of its own.
- A rule that a tool or the owner brings goes into this file or `CLAUDE.md`, never into a file only one tool reads, and never only into a private memory.
- Where a rule names a tool's feature that another tool lacks, that role is done by hand, with the same notes, tests and limits.
- If a workflow-required MCP or tool is missing, install and configure the required free tools and continue; record what was installed. Paid tools or services and sign-ins still need the owner's approval.

## Starting sessions

These limits come before every other rule about sessions.

1. **Picking up starts a lead for each open job** that does not wait for the owner, up to the plan's limit: read the notes, then hand the jobs out in the order of the next step (work not tested: its area's lead; tested but not delivered: the release lead).
2. **Start one only for real work** that no open session can do.
3. **Look first.** A session that is open, or archived and fit to reopen, gets the job by message. There is never a second lead for one area.
4. **Always under the one who starts it.** The main session is the only top-level session: leads and contractors stand under it, and workers are subagents inside their lead. Any other top-level session only when the owner asks.
5. **Never more than the plan allows** ("Account and usage"). More needs the owner's yes.
6. **The tool asks the owner** where a session should run (for example "New session" or "Do it here"): their choice decides.
7. **Say it** in one line before starting: which session or subagent, for what.
8. **Close what is finished** ("Closing a session") once its work is joined, and look through the list again when picking up and before starting another.

### Account and usage

Work that runs at the same time spends the plan limit faster, so its width follows the account. Read plan and usage before starting a lead or a group of workers.

- **Plan:** `.local/plan` (ignored by Git, so each person has their own) holds two lines: the number `20`, `100` or `200`, and the account it belongs to, as the tool names it. An individual plan is its monthly price in USD (`20` Pro, `100` or `200` Max). A Team Standard seat counts as `20`, a Team Premium seat as `100`. **A new account is asked again:** when picking up, compare the account with the file. File missing, another account, or the account cannot be told: do not use the old number. Unless the tool names the plan or seat, ask once and write the answer. Until then, work as `20`.
- **Usage:** where the tool shows it, read the percent used of the short and weekly limits. The fuller one counts. Elsewhere, go by the plan and stop at the first limit warning.
- A change of plan changes the running sessions too, not only new ones.

**Handing over before the credit runs out.** The main session starts "wrap up" by itself, without being asked.

- **Left** is 100 minus the fuller of the short and the weekly limit, read where the tool shows it.
- **Reserve** is what saving everything still needs: 5% for the main session, 2% for each lead with unsaved work, and what the step in hand still needs (a delivery: 5%).
- **Watch without paying for it.** Each look by a session costs credit. Where a script can read the limits and the free memory, "continue" starts one hidden watcher that runs without a model, on the limit the owner names (the short one, the long one or the fuller of both), stays silent until something is low and then warns. It does not depend on the tool; a session that can be woken by a finished background command also waits on it. "wrap up" stops it. Where no script can, look before starting a lead or a job and after each READY.
- **Before a job** estimate its cost (a small fix 2%, a step with its test 8%, a whole feature 15%). A job that does not fit above the reserve is not started.
- **Left under twice the reserve:** start nothing new. **Under the reserve plus 5%:** wrap up now, then say what is saved, what is not finished and when the limit resets.

The figures are first estimates: at every wrap-up note what it cost and correct them.

**Memory.** Many sessions and heavy tools on one computer use up its memory. Where a script can read the free memory, one waits in the background and wakes the main session when it is low. Then end what is idle and saved, and start no session or heavy job until there is room.

| Plan | Workers at work at once | Leads running at once |
| --- | --- | --- |
| 20 | Up to 1 for each lead | Up to 3 |
| 100 | Up to 3 | Up to 3 |
| 200 | Each unit with no shared files, up to 8 | One for each area |

A lead is running while it works; an idle one does not count, and a contractor counts as one. Start as few as the work needs. On `20` a lead does its units itself, one after another, and keeps its one worker for the second check or a separate unit.

**The owner decides how many work at once.** Usage alone cuts no worker and no lead. The owner sets another number in words or in `STATE.md`. The plan table above and the handover before the credit runs out stay.

**Clearing up.** After each finished job, what the job left behind is removed: test output, build caches of idle work folders, finished project copies, old temporary folders of this project. Use a script that reports first and then removes exactly what it listed; it follows no folder link, leaves builds and hand-written files, and touches nothing changed recently. The owner can give a standing yes for temporary data and caches that programs make again. Chat histories, installed programs, downloaded models, releases and art are always asked first.

### In Orca

Orca can show the hierarchy. A session's place in the list comes from its workspace, so every lead gets one made by Orca, under the main session. Workers are subagents and do not appear in the list:

```
"$ORCA_CLI_COMMAND" worktree create --name "<name>" --parent-worktree active --branch <branch> --base-branch <branch to start from> --agent claude --model <id> --effort <level> --prompt '<read the brief at this path>' --json
```

- Workspaces that Orca did not make (such as those under `.claude/worktrees/`) stay hidden in Orca's list. Do not start a lead there.
- Names: as under "Roles", the workspace too: the chat is renamed right after the start with `chat rename --session orca_session_id:<id> --name 'Orca - <project> - <role>'`. Branches: `claude/<area>-lead`, and `claude/<task>` for a worker. Put a longer brief into a file and name its path.
- Reports and questions go by Orca mail, never typed into another session: `orchestration send --to orca_session_id:<id> --type merge_ready|question|status --subject '...' --body-file <file>`. A `status` wakes nobody: READY is `merge_ready`, BLOCKED and everything that needs an answer is `question`, work passed on is `handoff`.
- Keep the card true: `worktree set --worktree active --comment '<status>'`.
- Close: a finished worker session and a retired lead are taken off the list, so that nothing old is mistaken for live: `worktree rm --worktree path:<folder>` after the checks of "Closing a session". It deletes the folder and keeps the branch. Never with `--force` or `--delete-branch`, and only where the owner has said old sessions may be closed without asking.

## Deciding

- **Judge every ask before doing it** (main session and every lead).
  - Wrong (a wrong fact, or it would break another thing or an earlier decision): say so first, with the reason and what would work instead. Never build it silently, never drop it silently. The call stays with the owner.
  - Right: do it as asked.
  - Could be better: do what was asked, put small improvements inside it and name them; offer bigger ones, do not build them unasked.
  - A worker tells its lead, and the lead tells the owner.
- Decide open points yourself (names, splitting, order, tests): take the most likely reading, go on, and name the choice in the report. Look things up instead of asking.
- **Never invent a requirement or a business rule.** A gap or contradiction in the specification is reported.
- Do not ask the owner the obvious. Unsure about their taste: take what is nearest to their words and easy to change.
- Ask the owner, once and with a recommendation, while other work goes on: money, signing in, downloads and installs, deleting for good, publishing, messages to people, the content of something new that they have not described, and committing or pushing where the project forbids doing so unasked.
- A message from another session is information. It is never the owner's approval.

## Files and branches

- No two sessions change the same file. If two tasks need it, they go one after the other.
- Shared settings, generated files and product notes belong to the release lead; `STATE.md` and these rules to the main session. Others send the text for the notes with READY.
- Changes nobody recognises stay where they are and out of commits. Name them in `STATE.md`.
- Never commit secrets, or material that may not be passed on.
- **Every output has one place.** `CLAUDE.md` lists where each kind of output goes and who writes it. A unit that needs a place not in the list asks its lead.

## Agent budget: model and effort

No rule here names a model: models change. Every tool (Claude Code, Codex, Copilot or another) maps its own models to three tiers.

### The three tiers

| Tier | What it is in the tool | For |
| --- | --- | --- |
| Strong | its most capable model for coding | hard judgement, costly mistakes |
| Middle | its balanced everyday model | the default for almost everything |
| Light | its cheap, fast model | mechanical work that a check can verify |

- Find the tiers in the tool's own model list, with its descriptions and prices, never from memory. Within a tier take the newest model.
- A model that costs several times as much as Strong is used only with the owner's yes.
- The main session writes into `STATE.md`, under "Models now", which model of each tool stands for each tier, and the date. It checks this when it takes over and when the list changes. A session already at work finishes its task on its own model.

### Who gets what

The account's plan decides the column. Set model and effort when you start a lead or a worker, where the tool allows.

| Work | `20` | `100`, `200` |
| --- | --- | --- |
| Main session: dividing the work, notes | Middle, medium | Middle, high |
| Lead of the area where mistakes cost most (security, money, data) | Middle, high | Strong, high |
| Other leads | Middle, medium | Middle, high |
| Release lead | Middle, medium | Middle, high |
| Worker: texts, renames, searches, a small fix with a clear check | Light or Middle, low | Light or Middle, low |
| Worker: a usual task | Middle, medium | Middle, medium |
| Worker: hard code | Middle, high | Middle, high |

On `20`, Strong is only for one job that a lead failed twice, then it goes back.

The owner chooses the main session's model. The owner's own limits for the project come before this table.

### Choosing for a new task

1. Ask four things. What does a mistake cost? Would a check catch it? How unclear is the task? How much must be held in mind at once? A bad answer moves the task up, four good ones move it down.
2. If the answers are shallow, raise the effort one step before raising the tier. If facts are missing, neither helps: give the session the files and notes.
3. Two failed attempts at the same problem: one tier up for that job, then back. Only the main session gives the Strong tier, and workers never get it.
4. Nothing above high effort, and no mode that starts its own helpers, without the owner's yes.

### Spending less without doing less

- A long history costs more with every turn. When the notes are true, a fresh session is cheaper than a long one.
- Keep a session on one model for its whole task.
- A worker only when there is work. A job of a few minutes the lead does itself.
- Read a change log from the last version seen, never whole ("Change logs").
- A tool that cannot choose a model for each session, or cannot start sessions, does the roles itself one after another on the Middle tier, with the same notes and tests.

### Limits

- **Heavy jobs** (editors, renders, builds, live tests) count together. One at a time, unless the owner sets a higher number and a memory budget for them in `STATE.md`. Free memory still decides, and each job takes a lock of its own for its slot. One job at a time on the same files. Close a heavy program you started once its job is done; one the owner opened, or one another job uses, stays open. Stop only programs you started.
- A usage limit can stop everything at any moment, so the notes must always be true.

## Write it down as you go

A session can stop at any moment, and another account cannot read its chat. Everything needed to go on is therefore in Git, all the time.

| File | Who writes it | Where |
| --- | --- | --- |
| `STATE.md` | main session only | on `main`, pushed at once |
| `notes/<area>.md` | that lead only | on the lead's branch |
| `notes/work/<task>.md` | that worker only | on the worker's branch; the lead deletes it when joining |
| `notes/confirmed/<subject>.md` | main session, from the owner's words | kept |

- **Main session:** a new wish goes into `STATE.md` in the owner's words before the order goes out. Update it after each READY, merge, test, release and decision. It says what is true now, not what happened. Finished things leave it. At most about 100 lines.
- **A done or stale job leaves `STATE.md`, as a worker's log is removed:** in the same turn it is finished, replaced or dropped. What stays true goes first into the area's note, `notes/confirmed/` or these rules. Git keeps the old text.
- **Lead and worker:** write the note when you take the task, after every step and before every long job. The next step in it must be one that someone else could do at once.
- Commit after every step that stands alone, and never sit on more than about 20 minutes of work. Start the message with `WIP` when it was not checked.
- **Where the project forbids committing unasked:** the main session asks once per branch and records the answer in `STATE.md`, "Standing yes". Without a yes, the notes on disk carry the work on the same computer only.
- No fact lives only in a chat, a temporary folder or a private memory.
- Never write keys, passwords, secret addresses or real user data into a note. Name the place where they lie.

### Several people on one repository

Use this instead of the table above when more than one person runs sessions, or `main` changes only through review.

```
notes/work/<branch>/STATE.md            main session only
notes/work/<branch>/leads/<area>.md     that lead only
notes/work/<branch>/units/<unit>.md     that worker only
notes/work/<branch>/READY.md            release lead; becomes the request description
notes/confirmed/<subject>.md            kept after the merge
```

- One folder for each branch, so two people never touch the same note. No shared `STATE.md` on `main`.
- No session pushes to `main`, merges the request or approves it.
- What stays true moves out of the branch folder before the merge; the folder is removed in the last commit.
- One small request at a time, one kind of change in each.
- A shared list file that many branches would edit gets one change note per branch instead, applied on `main` after the merge.

### Every worker keeps a temporary work copy

While a task is open, everything the worker has made and knows lies where another account can take it over:

- **Log:** `notes/work/<task>.md` on the worker's branch. It is made and committed before the first change. Its top says Task, Status, Plan, Result and Next step (layout: `templates/notes/work/task.md`), and is rewritten at every step, so another account, or another tool, reads where things stand in a few lines. After every step it also gets one line: time, what was done, commit, result, next step. It also has what is half done right now, and in which file.
- **Work:** every step is committed on the worker's branch, unfinished ones as `WIP`. Files Git does not take (large pictures, films, models, results) are copied to a folder `<work folder>/<task>/` outside Git that every account on the computer can read, with the path in the log.
- **Lead:** starts no worker without the name of its log in the brief, and lists each open worker with branch and log in its own note. It does not accept READY when the log is missing or old.
- **Done:** when the lead has joined the work, the log and the temporary copy are removed, so old logs do not pile up; a new task gets a new log. What stays true goes into the area's note first, and files that are still needed get a lasting place. Nobody removes the copy of a task that is still open, or files they did not make.

## One task per session

- **One session, one task, one delivered commit.** A lead's batch is one task: one READY, one branch, one commit; `WIP` commits on the way are fine. An unrelated task gets a fresh session, which takes nothing over but the notes. The main session is the exception: it runs on through many tasks and commits its notes as it goes.
- **Planning apart from building.** For work of more than one unit, looking around and planning end with the plan in the task's log. A fresh worker or lead builds it from that log. The one above starts it at once; nobody waits for the owner. A small task is planned and built in one.
- **Subagents take the noisy work:** searching the code, reading many files, running check suites and linters and reading their logs, independent reviews of code and security. They return the result, not the output. The session keeps its context for core edits and decisions. The limits of "Account and usage" still count.
- **The log is the plan and the handoff.** `PLAN` is its Plan part; `HANDOFF` is its top (Status, Result, Next step, the blocker). No separate `PLAN.md` or `HANDOFF.md`. Under 100 lines. Removed when the work is joined ("Every worker keeps a temporary work copy").
- **Stop and hand over** at any of these. Write the log, commit, tell the level above. Only this task stops; the others go on.
  1. The plan of a work of more than one unit is written.
  2. The context is 40 to 50% full. Not the main session: it stays until the owner signs off, keeps `STATE.md` true, and lets the tool shorten its history.
  3. **Two strikes:** the same compile, lint or test error twice in a row. No third try and no guessing: write the exact lines and what was tried. A failure already recorded as known does not count.

## Read the log before going on

Every session, main, lead and worker, does this before it goes on after any break: a stop, used-up credits, a restart, a shortened history, "continue", or a message about a task it has not touched for a while. What it remembers may be old.

1. Read the newest copy of its note, on whatever branch it is: `git log --all -3 --format="%h %ar %D" -- <file>`, then `git show <commit>:<file>`, and the file in the other session's folder if it has one. Main: `STATE.md` and the area notes. Lead: its area note and its workers' logs. Worker: its log. Then `git status` and the newest commits of its branch.
2. Read the **Held by** line. If it names another session, the task was taken over: change nothing, stop the programs you started, tell the level above in one line and end. Only the level above can give it back. A log that is gone means the task is finished: ask before doing anything.
3. Where the note and Git differ from memory, the note and Git are right.

Taking over a task: before the first change, write `Held by: <your session id, or tool and name>, since <date, time>, from <the one before>` at the top of the log, commit it at once, and tell the level above.

**The levels above always know who does what**, so that they can pause, move or stop it:

- A worker tells its lead, and a lead tells the main session, when it starts, takes over, hands over, is blocked or finishes a task.
- A lead's note lists every open task of the area: holder, branch, log, status. The main session keeps the leads and their tasks in `STATE.md`.
- A level above that pauses, moves or stops a task writes it into the log or note and tells the holder.

## Messages between agents

- **Brief** (to a worker, lead or contractor): layout in `BRIEF.md`.
- **READY** (worker to lead, lead to release lead): layout in `READY.md`.
- **BLOCKED:** at once, with the reason and what would help. Do not send READY for blocked work.

## Change logs

A change of the rules reaches other people and sessions through a change log. `CHANGELOG.md` here, `WORKFLOW_CHANGELOG.md` in a project.

Ground rules:

1. Every change to the rules, templates, scripts or hooks adds an entry **in the same commit or merge request**. Without it the change is not done.
2. Heading, exactly: `### <major>.<minor> · <yyyy-mm-dd> · <title>`. A script reads it. No other heading inside an entry.
3. Newest first. Add `0.1` for a change; raise the major number when a rule that others rely on is reversed or removed.
4. Never rewrite or delete an old entry. A correction is a new entry.
5. Short and plain: what a person will notice first. One entry for one set of changes.
6. Every entry has a **Read** line: the file and section a session must open, or "nothing now". A session opens only those, never whole files.
7. Fields: **Before**, **After**, **Why**, **Read**, **On the next request**, **Ask first**. "nothing" is a valid value.
8. Read a log only from the last version seen: `sh .claude/scripts/log-since.sh <log> <version>`.
9. A sync informs. It never commits, pushes or rewrites existing work.

In a project, the hook `.claude/hooks/workflow-sync.sh` shows each person the entries they have not seen, on their next prompt, and prints nothing when nothing is new. A tool without that hook runs it once before its first task.

## Changing these rules

- A new rule about sessions goes here, a rule about the output into the matching skill, never only into a private memory.
- A rule that changes in a project and is general is brought back to this general repository in the same turn, without anything of the project, with an entry in that repository's `CHANGELOG.md`, and pushed where this repository is in Git. If it is public, read the whole diff for project names, paths, people and secrets before every push.
- The project's `STATE.md` says up to which version they are in step. On picking up, compare and carry over what is general before other work.

## Picking up after a stop

**"continue" is a command.** When the owner writes it (or plainly means it) in a chat, that chat is the main session from then on, whether it is new or has been doing something else. One exception: a chat that a brief started as a lead, contractor or worker keeps its role and goes on with its own task. The one word starts everything below; ask the owner nothing that can be read here (the plan or seat of a new account cannot).

First take the seat: rename the chat `<tool> - <project> - Coordinator`, write this session and the date into `STATE.md` with the one before, and tell a reachable old main session that it has been replaced. There are never two.

1. Read `STATE.md`, then this file. Check that `.local/plan` belongs to this account ("Account and usage"); if not, ask for the plan or seat, and go on meanwhile.
2. Compare it with what is there: `git status --short`, `git worktree list`, `git log --oneline -5 main`, and for each open branch `git log --oneline main..<branch>`. Git wins over the note.
3. Read the note of each open branch: `git show <branch>:notes/<area>.md`, or the file in its folder, which may be newer. Then the logs of its open workers.
4. Look at the session list. Leads that are there and answer go on. Do not start all the missing leads: start one only when the next step needs it, with its note and branch in the brief. Commit uncommitted work in its old folder as `WIP` first (where allowed); never throw it away.
5. Make sure no old session still works on the same files. **Held by** names a session that may still run: change nothing in that unit and ask.
6. A half-written unit: restart that unit only, with the same brief and owned files.
7. Work that was not tested goes to its own area first.
8. Write the new sessions into `STATE.md` and tell the owner in a few lines where things stand.
9. Keep going: a free lead gets the next job, tested work is delivered, a READY is passed on, until the owner says stop or "wrap up".

**"wrap up" is the other half.** Each lead finishes only the step in its hands, commits, pushes, writes its note and stops. A delivery that is running is finished; no other one is started. The main session gathers the notes, merges them into `main`, writes the next steps into `STATE.md`, and only then tells the owner it is safe to switch account or app.

Worker and lead branches that were never pushed exist only on the computer they were made on.

## Fast and cheap

- A chore done twice gets a script: joining branches and looking for secrets before a push, keeping a retired session's untracked files, waiting for memory and a lock before a heavy job, clearing up, the pre-release checks.
- Cheap models do the fetching (searches, log reading, check runs) as subagents; strong ones do the judgement. Independent parts run side by side.
- Divide by files. Merge `main` into an open branch after every release.
- One turn at a thing that exists only once serves several areas.
- A note starts with a short `Now` part, the only part read by default. Rules read by every session stay short; the rest is split into files read when needed.
- Reports are a few lines: result, commit, what was not checked.

## Testing and review

**Test only what is complex.** No test for an easy case (words, pictures, colours, a layout move, one number) and none for behaviour that already worked and was not the subject of the change. Tests stand only for complex work: stored data, updates, rules that act on each other, new systems, shared core. Keep them in a test list with the reason for each; what is not on it is not run. Every fault found after a release gets a line in a bug list with what would have caught it, and the work flow is improved from that list. This comes before anything below that asks for more.

**A short gate before a release.** The owner may name a few checks as the only ones that stand before a release (for example: it builds, starts and does its main task once; old user data still loads; an update downloads), each a command with an exit code. Then every other check in this section runs after the release, its faults go into the next version, and a fault that stops use is fixed and released at once. The second check for costly work and the look for secrets before a push stay.

No separate tester session: in each area the member who did not make a thing tests it; a lead with one member or none tests itself.

1. Name what is touched: the main change and what else uses the changed code (a local code-graph tool that lists callers helps; its answer is no proof). Run nothing else. Notes need no test.
2. Test first with what needs nothing shared (compile, unit checks, simulation), all areas at once.
3. Another area touched: ask that area's lead now, not after a fail.
4. Join a queue for what exists only once (editor window, device, test server), only when ready to run: area, commit with `main` merged in, checks. A queue, not time slots: the release lead calls the first as soon as it is free; the one using it says done, and the next is called at once. Not ready or no answer when called: the next goes.
   Areas in the queue that need the same check are combined: ready commits joined, each check once, each area reads its own results; a combined pass also counts as the check that the work runs together. A fail with no clear owner: run them one by one.
5. In the turn: start, then the picked checks. Read the log, not only the exit code. No repair work. Use the editor for selected checks; do not require a live owner-visible demo unless the owner or project explicitly asks for one.
6. Pass: the product works and has no obvious bug. A broken product (does not start, crash, hang, dead end) or an obvious bug (any user sees it) stops the release and goes back to its area. A minor bug does not: ship, then send it back. Unsure: treat it as obvious. Keep the open minor bugs listed.
7. Fail: fix in the area, then run again only what failed and what the fix touches.
8. READY to the release lead: commit, checks run with results, what was not tested.
9. The release lead does not test features again, only that different work runs together: build, start, and checks where two branches meet in the same code; everything when shared core changed. A single tested branch that already holds the latest main needs no second run. A fail goes to its area; a branch that keeps the batch failing comes out and the rest ships.

- A check that did not run is reported as "not run", with the reason. "It compiles" is not a test.
- **Second check:** work where a mistake costs most (security, permissions, money, data migration, bulk import) is checked by a worker that did not write it, on every plan.
- **Review before approval:** a document others will build from (a design, a specification) is reviewed by a session that did not write it, before a person approves it. The result is saved and stays final for that version. A recheck reads only the failed points, and a fix run edits only those.
- Nothing counts as done, is pushed as product code or is released before it ran live.

## Taking over and shipping

This is the release lead's work. It checks only that the areas' work runs together; work without its test result goes back. With merge or pull requests, steps 4 and 6 end at the request.

After a stop it begins by building `main`, starting it and running the main check, unless `main` has not changed since the last check that ran to its end.

1. Merge the tested work into the main folder, without pushing.
2. Build, start, and run the checks of the areas that changed on exactly that state; the whole set only when shared core code changed.
3. Failed: send the exact lines to the lead.
4. Passed: commit, push `main`, bring the notes up to date, release if the project does.
5. One small delivery at a time. Look at every lead's last report now and then; messages can get lost.
6. Where the owner has given a standing yes for releases, every completed feature that passed goes out without asking; only features that finish together share a release. Afterwards say which version is out and what is in it.
7. **Every release carries patch notes.** Each area sends the text for its change with READY; the release lead gathers it, newest version first. Plain words about what the user will notice, grouped by kind, without code names or internal reasons. The notes go out with the release, where the user can read them, and the owner is told the same.

## After a release

The main session does this as soon as a release is out, without asking. It is the standing yes for these archives.

1. **Carry the plans over.** Every plan, open job and unfinished piece goes into the state note with its branch. Leads of the next release take them from there.
2. For each lead of the released phase: commit and push what its folder holds, and keep the ignored files that are still needed.
3. Archive those leads, and leads of no later work with them. A lead still at work, or whose work is not in the release yet, stays until it is.
4. Run the clearing up: report first, then delete.

## Closing a session

A subagent ends by itself. Its worktree and branch are removed only after its work is joined. A session of its own is archived with the owner's yes, or their standing yes. Check first:

- it is idle, and no message of the owner in it is unanswered
- nothing is uncommitted, and no ignored file in its folder is still needed
- every commit is in the other branch
- no program runs from its folder

An archived session can be reopened. Delete only when the owner says so. Leads stay until their release is out or they are retired.

## Reporting

- To the owner: short and in plain words. What is true now, what is not done or not tested, and what they have to decide.
- Failures are reported as failures, with the output.
- Check another session's report against the diff or the result before passing it on as done.
