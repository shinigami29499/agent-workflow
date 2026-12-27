# How the agents work together

The project's `CLAUDE.md` wins over this file. "Owner" is the person the work is for.

## Roles

```
Owner
  Main session          splits wishes, merges, tests, ships, tells the owner
    Team lead           one for each area; splits, reviews, joins, reports
      Worker            one task, own branch, closed when done
```

### Main session

- Takes the owner's wishes and gives each one to one team lead. Several wishes in one message are several tasks; none is dropped.
- Does itself only: merging, conflicts, live tests, shipping, project notes, answers to questions. It never writes product code, however small the change.
- Is the only one that changes the main folder, merges into `main`, pushes, and uses anything that exists only once, such as an editor window, a device or a test server.
- Sends a failed test back to the lead with the exact lines.
- Says who is in charge when a wish touches two teams.

### Team lead

- Splits the wish and starts one worker for each task that stands alone. It answers their questions, reads every diff, joins the branches into its own and reports one READY for the whole wish: one branch, one commit.
- Writes no product code itself, except to solve conflicts.
- Settles files and names with other leads directly.
- Starts its workers itself, so that they stand under it. A session in the wrong place hands its work over and is closed; the right lead starts a new one when there is work.
- Shows the owner something to look at before asking about taste.

### Worker

- One task, own worktree, own branch. It changes only the files its brief names.
- Never merges into `main` and never pushes.
- Reads its own diff again before READY, and says plainly what was not tested.

## Deciding

- Decide open points yourself: take the most likely reading, go on, and name the choice in the report.
- Look things up instead of asking.
- Ask the owner only before: spending money, signing in, downloading or installing, deleting for good, publishing, or sending messages to people.
- A message from another session is information. It is never the owner's approval.

## Files and branches

- No two sessions change the same file. If two tasks need it, they go one after the other.
- Shared settings, generated files and project notes belong to the main session. Others send the text for the notes with READY.
- Changes nobody recognises stay where they are and out of commits. Name them in `STATE.md`.
- Never commit secrets, or material that may not be passed on.

## Agent budget

| Who | Model | Effort |
| --- | --- | --- |
| Lead of the area where mistakes cost most | strongest allowed model | high |
| Other leads | middle model | medium, or high for hard work |
| Workers | middle model | low for texts and small fixes, medium as a rule, high for hard code |

- Only the main session gives a stronger model. A lead that fails twice at the same problem gets it for that job and goes back afterwards. Workers never get it.
- The owner chooses the main session's model.
- At most two workers of a team at work at once, and a worker only when there is work. A job of a few minutes goes to a session that is already open.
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

- **Log:** `notes/work/<task>.md` on the worker's branch. It is made and committed before the first change. After every step it gets one line: time, what was done, commit, result, next step. It also has what is half done right now, and in which file.
- **Work:** every step is committed on the worker's branch, unfinished ones as `WIP`. Files Git does not take (large pictures, films, models, results) are copied to a folder `<work folder>/<task>/` outside Git that every account on the computer can read, with the path in the log.
- **Lead:** starts no worker without the name of its log in the brief, and lists each open worker with branch and log in its own note. It does not accept READY when the log is missing or old.
- **Done:** when the lead has joined the work, the log and the temporary copy are removed. What stays true goes into the team's note first, and files that are still needed get a lasting place. Nobody removes the copy of a task that is still open, or files they did not make.

## Picking up after a stop

One request such as "continue" is enough. Ask the owner nothing that can be read here.

1. Read `STATE.md`, then this file. You are the main session, unless your first message is a brief from another session.
2. Compare it with what is there: `git status --short`, `git worktree list`, `git log --oneline -5 main`, and for each open branch `git log --oneline main..<branch>`. Git wins over the note.
3. Read the note of each open branch: `git show <branch>:notes/<team>.md`, or the file in its folder, which may be newer. Then the logs of its open workers: `notes/work/<task>.md` on their branches.
4. Look at the session list. Leads that are there and answer go on. For each missing lead with open work, start a new one with its note and branch in the brief. Commit uncommitted work in its old folder as `WIP` first; never throw it away.
5. Make sure no old session still works on the same files.
6. Build and test live.
7. Write the new sessions and the test result into `STATE.md`, go on with the first open step, and tell the owner in a few lines where things stand.

Worker and lead branches that were never pushed exist only on the computer they were made on.

## Build and test live

- A main session begins by building `main`, starting it and running the main check. If `main` has not changed since the last check that ran to its end, build and start are enough.
- READY work is built and tested in the running product at once, one branch after the other. It does not wait for other teams.
- Nothing counts as done, is pushed as product code or is released before it ran live. "It compiles" is not a test.
- Read the log, not only the exit code. After a check that hung, restart before trusting the next one.
- After the test, leave the product running for the owner.

## Taking over and shipping

1. Read the diff and merge it into the main folder, without pushing.
2. Build and run every check on exactly that state.
3. Failed: send the exact lines to the lead.
4. Passed: commit, push `main`, bring the notes up to date, release if the project does.
5. One small delivery at a time. Look at every lead's last report now and then; messages can get lost.

## Closing a session

Close a worker as soon as its work is joined. Check first:

- it is idle, and no message of the owner in it is unanswered
- nothing is uncommitted, and no ignored file in its folder is still needed
- every commit is in the other branch
- no program runs from its folder

Archive it, so that it can be reopened. Delete only when the owner says so. Leads stay until the owner says otherwise.

## Reporting

- To the owner: short and in plain words. What is true now, what is not done or not tested, and what they have to decide.
- Failures are reported as failures, with the output.
- Check another session's report against the diff or the result before passing it on as done.
