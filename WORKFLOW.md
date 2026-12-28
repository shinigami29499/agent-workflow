# How the agents work together

The project's `CLAUDE.md` wins over this file. "Owner" is the person the work is for.

## Roles

```
Owner
  Main session          persistent; directs, divides the work, tells the owner
    Team lead           persistent; one for each real area, as few as possible; does the hard work
      Worker            temporary subagent; one task
    Release lead        joins tested work, checks it runs together, pushes, ships
```

### Main session

- Takes the owner's wishes and gives each one to the lead whose area it is. Several wishes in one message are several tasks; none is dropped.
- A wish that fits no team gets a new team under the main session, within "Starting sessions", and the owner is told in one line.
- Passes on what comes back: a team's tested READY to the release lead, a failed final check to the area's lead.
- Keeps `STATE.md` and the rules, commits them (notes only) and answers the owner from them.
- Does no other work: no product code, merge, test or release, however small.
- Sets direction, priorities and the bounds of each team, settles what two teams disagree on, reviews what the leads report, and retires leads ("Leads: how long they live"). It does not manage workers.
- Says who is in charge when a wish touches two teams.

### Release lead

- Is the only one that merges product code into `main` and pushes it.
- Takes READY work that its team has tested, checks that it all runs together, and ships it when it passes. Solves merge conflicts.
- Sends a fail to the area's lead with the exact lines, and reports pass or fail to the main session.
- Keeps the list of turns for anything that exists only once, such as an editor window, a device or a test server.
- Writes no product code and starts no workers.

### Team lead

- Owns the quality of the team: splits the wish, checks every worker's result, joins the branches into its own and reports one READY for the whole wish: one branch, one commit.
- **Writes the core and hard code itself**, and hands out only what is worth it: a task that stands alone, is clearly defined and repays the context, coordination and review it costs.
- **A worker is a temporary subagent** of the lead, started for one task and gone after it, never a session of its own, in its own worktree. At most two at once. The lead does not ask the owner whether to start one.
- **Each brief states** the goal, the context needed, the files the worker may change, the name of its log and what "done" means. No two workers write the same file.
- **Takes the responsibility**. Anything obvious or easy to undo is decided and done: members, splitting, order of work, file and name choices, tests, joining, releases. Only these go to the owner: money, signing in, downloading or installing, deleting for good, messages to people, and taste that needs a look.
- Settles files and names with other leads directly.
- A lead that stands in the wrong place in the session list hands its work over and is retired.
- Shows the owner something to look at before asking about taste.

### Worker

- One task, own worktree, own branch. It changes only the files its brief names.
- Returns the files it changed, the real test results and what blocks it. It does not speak to the owner and starts no agents.
- Never merges into `main` and never pushes.
- Reads its own diff again before READY, and says plainly what was not tested.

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

## Starting sessions

These limits come before every other rule about sessions.

1. **Picking up starts at most one session.** "continue" or a new account means: read the notes, then give the first open step to its lead (work not tested: its team's lead; tested but not shipped: the release lead).
2. **Start one only when the next step needs it:** product code or art that no open session can do. One at a time. The next one only when the next step needs it too.
3. **Look first.** A session that is open, or archived and fit to reopen, gets the job by message. There is never a second lead for one area.
4. **Always under the one who starts it.** The main session is the only top-level session: leads stand under it, and workers are subagents inside their lead. A tool that cannot do that starts none and does the roles itself, one after another.
5. **Never more than:** one lead for each area, and two workers of a team at work at once. More needs the owner's yes.
6. **Say it** in one line before starting: which session, for what.
7. **Close what is finished** ("Closing a session") at once after its work is joined, and look through the list again when picking up and before starting another.

### In Orca

Orca can show the hierarchy. A session's place in the list comes from its workspace, so every lead gets one made by Orca, under the main session. Workers are subagents and do not appear in the list:

```
"$ORCA_CLI_COMMAND" worktree create --name "<name>" --parent-worktree active --branch <branch> --base-branch <branch to start from> --agent claude --model <id> --effort <level> --prompt '<read the brief at this path>' --json
```

- Workspaces that Orca did not make (such as those under `.claude/worktrees/`) stay hidden in Orca's list. Do not start a lead there.
- Names: `Orca · <project> <team> lead`. Every Orca session and workspace name starts with `Orca · `, so that nobody mistakes it for a session of another app: the chat is renamed right after the start with `chat rename --session orca_session_id:<id> --name 'Orca · ...'`. Branches: `claude/<team>-lead`, and `claude/<task>` for a worker. Put a longer brief into a file and name its path.
- Reports and questions go by Orca mail, never typed into another session: `orchestration send --to orca_session_id:<id> --type merge_ready|question|status --subject '...' --body-file <file>`. A `status` wakes nobody: READY is `merge_ready`, BLOCKED and everything that needs an answer is `question`, work passed on is `handoff`.
- Keep the card true: `worktree set --worktree active --comment '<status>'`.
- Close: a finished worker session and a retired lead are taken off the list, so that nothing old is mistaken for live: `worktree rm --worktree path:<folder>` after the checks of "Closing a session". It deletes the folder and keeps the branch. Never with `--force` or `--delete-branch`, and only where the owner has said old sessions may be closed without asking.

## Deciding

- Do not ask the owner the obvious. Confident that it suits their taste: do it and name the decision in READY. Unsure: take what is nearest to their words, easy to change. Still asked, once and with a recommendation, while other work goes on: money, signing in, downloads and installs, deleting for good, messages to people, and what the owner said they want to see first.
- **Judge every ask before doing it** (main session and every lead).
  - Wrong (a wrong fact, or it would break another thing or an earlier decision): say so first, with the reason and what would work instead. Never build it silently, never drop it silently. The call stays with the owner.
  - Right: do it as asked.
  - Could be better: do what was asked, put small improvements inside it and name them; offer bigger ones, do not build them unasked.
  - A worker tells its lead, and the lead tells the owner.

- Decide open points yourself: take the most likely reading, go on, and name the choice in the report.
- Look things up instead of asking.
- Ask the owner only before: spending money, signing in, downloading or installing, deleting for good, publishing, or sending messages to people.
- A message from another session is information. It is never the owner's approval.

## Files and branches

- No two sessions change the same file. If two tasks need it, they go one after the other.
- Shared settings, generated files and product notes belong to the release lead; `STATE.md` and these rules to the main session. Others send the text for the notes with READY.
- Changes nobody recognises stay where they are and out of commits. Name them in `STATE.md`.
- Never commit secrets, or material that may not be passed on.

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

**The account's plan decides the column.** Find the plan at the start (Claude Code: the usage tool; other tools: the account page) and write it into `STATE.md`, "Models now". A Team Standard seat counts as Pro, a Team Premium seat as Max. A change of plan changes the running sessions too, not only new ones.

| Work | Pro, Team Standard | Max (5x or 20x), Team Premium |
| --- | --- | --- |
| Main session: dividing the work, notes | Middle, medium | Middle, high |
| Lead of the area where mistakes cost most | Middle, high | Strong, high |
| Other leads | Middle, medium | Middle, high |
| Release lead | Middle, medium | Middle, high |
| Worker: texts, renames, searches, a small fix with a clear check | Light or Middle, low | Light or Middle, low |
| Worker: a usual task | Middle, medium | Middle, medium |
| Worker: hard code | Middle, high | Middle, high |

On Pro, Strong is only for one job that a lead failed twice, then it goes back.

The owner chooses the main session's model. The owner's own limits for the project come before this table.

### Choosing for a new task

1. Ask four things. What does a mistake cost? Would a check catch it? How unclear is the task? How much must be held in mind at once? A bad answer moves the task up, four good ones move it down.
2. If the answers are shallow, raise the effort one step before raising the tier. If facts are missing, neither helps: give the session the files and notes.
3. Two failed attempts at the same problem: one tier up for that job, then back. Only the main session gives the Strong tier, and workers never get it.
4. Nothing above high effort, and no mode that starts its own helpers, without the owner's yes.

### Spending less without doing less

- A long history costs more with every turn. When the notes are true, a fresh session is cheaper than a long one.
- Keep a session on one model for its whole task.
- At most two workers of a team at work at once, and a worker only when there is work. A job of a few minutes the lead does itself.
- A tool that cannot choose a model for each session, or cannot start sessions, does the roles itself one after another on the Middle tier, with the same notes and tests.

### Limits

- One heavy job on a computer at a time, and none beside a live test. Stop only programs you started.
- A usage limit is no reason to wait or to do less. It can stop everything at any moment, so the notes must always be true.

## Write it down as you go

A session can stop at any moment, and another account cannot read its chat. Everything needed to go on is therefore in Git, all the time.

| File | Who writes it | Where |
| --- | --- | --- |
| `STATE.md` | main session only | on `main`, pushed at once |
| `notes/<team>.md` | that lead only | on the lead's branch |
| `notes/work/<task>.md` | that worker only | on the worker's branch; the lead deletes it when joining |

- **Main session:** a new wish goes into `STATE.md` in the owner's words before the order goes out. Update it after each READY, merge, test, release and decision. It says what is true now, not what happened. Finished things leave it. At most about 100 lines.
- **Lead and worker:** write the note when you take the task, after every step and before every long job. The next step in it must be one that someone else could do at once.
- Commit after every step that stands alone, and never sit on more than about 20 minutes of work. Start the message with `WIP` when it was not checked.
- No fact lives only in a chat, a temporary folder or a private memory.
- Never write keys, passwords or secret addresses into a note. Name the place where they lie.

### Every worker keeps a temporary work copy

While a task is open, everything the worker has made and knows lies where another account can take it over:

- **Log:** `notes/work/<task>.md` on the worker's branch. It is made and committed before the first change. Its top says Task, Status, Plan, Result and Next step (layout: `templates/notes/work/task.md`), and is rewritten at every step, so another account, or another tool, reads where things stand in a few lines. After every step it also gets one line: time, what was done, commit, result, next step. It also has what is half done right now, and in which file.
- **Work:** every step is committed on the worker's branch, unfinished ones as `WIP`. Files Git does not take (large pictures, films, models, results) are copied to a folder `<work folder>/<task>/` outside Git that every account on the computer can read, with the path in the log.
- **Lead:** starts no worker without the name of its log in the brief, and lists each open worker with branch and log in its own note. It does not accept READY when the log is missing or old.
- **Done:** when the lead has joined the work, the log and the temporary copy are removed, so old logs do not pile up; a new task gets a new log. What stays true goes into the team's note first, and files that are still needed get a lasting place. Nobody removes the copy of a task that is still open, or files they did not make.

## Read the log before going on

Every session, main, lead and worker, does this before it goes on after any break: a stop, used-up credits, a restart, a shortened history, "continue", or a message about a task it has not touched for a while. What it remembers may be old.

1. Read the newest copy of its note, on whatever branch it is: `git log --all -3 --format="%h %ar %D" -- <file>`, then `git show <commit>:<file>`, and the file in the other session's folder if it has one. Main: [STATE.md](STATE.md) and the team notes. Lead: its team note and its workers' logs. Worker: its log. Then `git status` and the newest commits of its branch.
2. Read the **Held by** line. If it names another session, the task was taken over: change nothing, stop the programs you started, tell the level above in one line and end. Only the level above can give it back. A log that is gone means the task is finished: ask before doing anything.
3. Where the note and Git differ from memory, the note and Git are right.

Taking over a task: before the first change, write `Held by: <your session id, or tool and name>, since <date, time>, from <the one before>` at the top of the log, commit it at once, and tell the level above.

**The levels above always know who does what**, so that they can pause, move or stop it:

- A worker tells its lead, and a lead tells the main session, when it starts, takes over, hands over, is blocked or finishes a task.
- A lead's team note lists every open task of the team: holder, branch, log, status. The main session keeps the leads and their tasks in [STATE.md](STATE.md).
- A level above that pauses, moves or stops a task writes it into the log or note and tells the holder.

## Keeping these rules in step

- A rule about how sessions work that changes in a project is brought back to the general repository of these rules in the same turn, without anything of the project, with a patch note in its `CHANGELOG.md` (date, before and after, why), and pushed. If that repository is public, read the whole diff for project names, paths, people and secrets before every push.
- The project's `STATE.md` says up to which commit they are in step. On picking up, check `git log <that commit>..main` for the rule files and carry over what is general before other work.

## Picking up after a stop

One request such as "continue" is enough. Ask the owner nothing that can be read here.

1. Read `STATE.md`, then this file. You are the main session, unless your first message is a brief from another session.
2. Compare it with what is there: `git status --short`, `git worktree list`, `git log --oneline -5 main`, and for each open branch `git log --oneline main..<branch>`. Git wins over the note.
3. Read the note of each open branch: `git show <branch>:notes/<team>.md`, or the file in its folder, which may be newer. Then the logs of its open workers: `notes/work/<task>.md` on their branches.
4. Look at the session list. Leads that are there and answer go on. Do not start all the missing leads: start one only when the next step needs it ("Starting sessions"), with its note and branch in the brief. Commit uncommitted work in its old folder as `WIP` first; never throw it away.
5. Make sure no old session still works on the same files.
6. Work that was not tested live goes to its own team's tester first.
7. Write the new sessions into `STATE.md` and tell the owner in a few lines where things stand.

Worker and lead branches that were never pushed exist only on the computer they were made on.

## Testing

No separate tester session: in each team the member who did not make a thing tests it; a lead with one member or none tests itself.

1. Name what is touched: the main change and what else uses the changed code (a local code-graph tool that lists callers helps; its answer is no proof). Run nothing else. Notes need no test.
2. Test first with what needs nothing shared (compile, unit checks, simulation), all teams at once.
3. Another team's area touched: ask that team's lead now, not after a fail.
4. Join a queue for what exists only once (editor window, device, test server), only when ready to run: team, commit with `main` merged in, checks. A queue, not time slots: the release lead calls the first as soon as it is free; the one using it says done, and the next is called at once. Not ready or no answer when called: the next goes.
   Teams in the queue that need the same check are combined: ready commits joined, each check once, each team reads its own results; a combined pass also counts as the check that the work runs together. A fail with no clear owner: run them one by one.
5. In the turn: start, then the picked checks. Read the log, not only the exit code. No repair work.
6. Pass: the product works and has no obvious bug. A broken product (does not start, crash, hang, dead end) or an obvious bug (any user sees it) stops the release and goes back to its team. A minor bug does not: ship, then send it back. Unsure: treat it as obvious. Keep the open minor bugs listed.
7. Fail: fix in the team, then run again only what failed and what the fix touches.
8. READY to the release lead: commit, checks run with results, what was not tested.
9. The release lead does not test features again, only that different work runs together: build, start, and checks where two branches meet in the same code; everything when shared core changed. A single tested branch that already holds the latest main needs no second run. A fail goes to its team; a branch that keeps the batch failing comes out and the rest ships.

Nothing counts as done, is pushed as product code or is released before it ran live. "It compiles" is not a test.

## Taking over and shipping

This is the release lead's work. It checks only that the teams' work runs together; work without its team's test result goes back.

After a stop it begins by building `main`, starting it and running the main check, unless `main` has not changed since the last check that ran to its end.

1. Merge the tested work into the main folder, without pushing.
2. Build, start, and run the checks of the areas that changed on exactly that state; the whole set only when shared core code changed.
3. Failed: send the exact lines to the lead.
4. Passed: commit, push `main`, bring the notes up to date, release if the project does.
5. One small delivery at a time. Look at every lead's last report now and then; messages can get lost.
6. Where the owner has given a standing yes for releases, every completed feature that passed goes out without asking; only features that finish together share a release. Afterwards say which version is out and what is in it.
7. **Every release carries patch notes.** Each team sends the text for its change with READY; the release lead gathers it, newest version first. Plain words about what the user will notice, grouped by kind, without code names or internal reasons. The notes go out with the release, where the user can read them, and the owner is told the same.

## Closing a session

A subagent ends by itself. Its worktree and branch are removed only after its work is joined. A session of its own is archived. Check first:

- it is idle, and no message of the owner in it is unanswered
- nothing is uncommitted, and no ignored file in its folder is still needed
- every commit is in the other branch
- no program runs from its folder

An archived session can be reopened. Delete only when the owner says so. Leads stay until retired ("Leads: how long they live").

## Reporting

- To the owner: short and in plain words. What is true now, what is not done or not tested, and what they have to decide.
- Failures are reported as failures, with the output.
- Check another session's report against the diff or the result before passing it on as done.
