# Working with the sessions: what to type, what to expect

For people. The rules behind it: [WORKFLOW.md](WORKFLOW.md). The chats below are **illustrations**: names, numbers and results are made up.

Talk as to a colleague: the task and its target. No need to know a skill or agent name, and any language works. With no target named, the session takes it from the notes, the branch name or the conversation and says which it took. Unsure, it asks one question.

## What to type

| You want | Type | What happens |
| --- | --- | --- |
| A design written | `Write the design for the export report` | Draft written, open points listed |
| To record decisions | `We decided: ...` | Written down with its source |
| Two things compared | `Do the screen spec and the API spec match?` | Read only, mismatches listed |
| A review before approval | `Review it, is it ready to build?` | Ready / not ready, with the gaps |
| Code written | `Build the export report` | Checks what exists, splits, builds, integrates, tests |
| A check of the code | `Does the code match the design?` | Read only, status table |
| To go on after a break, or from another chat | `continue` | This chat becomes the main session, reads the notes and starts the work |
| To switch account or app | `wrap up` | Saves and pushes everything, then says when it is safe |
| Delivery | `Prepare the merge request` | Checks the branch, writes the text |

## What you will see

- **A plan before big work:** what exists and how it is split, then it goes on. To see it first, add `let me approve the plan first`.
- **More sessions in the list** (where the tool shows them): `Lead · <area>`, `Contractor · <task>`. You need not talk to them; the main session reports back. Workers are temporary and do not show.
- **A question from the app** about where to run something: your choice decides.
- **A second task while it is busy:** a small one is done at once; a separate one goes to a contractor.
- **After you pull:** the first prompt may show one or two lines about changed rules. Nothing is shown when nothing changed.
- **Limits:** parallel work is faster and spends your plan faster. How much runs follows your plan and usage.
- **The final report:** what was done, which checks ran and their results, what did **not** run, what is open.

## When it asks you

| It asks | You answer |
| --- | --- |
| Which plan or seat (once for each account, again after a switch) | 20, 100 or 200. No answer counts as 20 |
| To commit or push | Yes or no, once per branch |
| Which target | One short answer |
| Money, sign-in, install, delete for good, publish, message a person | Yes or no |
| To archive a finished session | Yes or no |

## What it does not do

- Invent a requirement or a business rule. A gap is reported.
- Approve its own work, or merge and push where the project uses review.
- Call a check passed that did not run.
- Change the rules or skills during other work.

## Words that steer it

| Type | Effect |
| --- | --- |
| `check only, change nothing` | Read and report |
| `let me approve the plan first` | Stops after the plan |
| `do it here` | No new session |
| `one worker at most` | Less parallel work, less spend |
| `you may commit and push on this branch` | One yes for the whole branch |
| `stop` | Stops the work |

## Example chats

**Design, then decisions**

```text
You:    Write the design for the export report.
Claude: Done: one screen, one endpoint. 2 open points: file format, row limit. Not committed.
You:    We decided: CSV only, 10000 rows (product owner, today).
Claude: Recorded with its source. 0 open points.
```

**Review before approval** (a new session, not the writer)

```text
You:    Review the export report design, is it ready to build?
Claude: Not ready. 1 critical: no error for more than 10000 rows. Saved.
You:    Fix the failed points.
Claude: Fixed those only. Rechecked: ready. A person approves it now.
```

**Code**

```text
You:    Build the export report.
Claude: Exists: the table. Missing: endpoint, screen. Shared contract first, then both in parallel.
Claude: Done. Unit tests pass. End-to-end not run (no environment). Commit?
You:    You may commit and push on this branch.
```

**A second task while it works**

```text
You:    (while it codes) Check the links in the README.
Claude: Separate task: "Contractor · check README links" started. I go on coding.
Claude: (later) Contractor done: 2 broken links, not fixed.
```

**Next day, then delivery**

```text
You:    continue
Claude: Branch feature/export: endpoint done, screen half done. Going on with the screen.
You:    Prepare the merge request.
Claude: Up to date with main, checks pass. Title and text below. Push and open it?
You:    Yes.
Claude: Pushed: <link>. A person merges; I do not.
```
