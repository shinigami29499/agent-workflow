# Change log of these rules

Newest first. What the rules said before the first entry is in Git history. How to write an entry: `WORKFLOW.md`, "Change logs".

### 7.1 · 2027-01-02 · Editor checks do not require a live owner demo

- **Before:** an editor turn could be treated as requiring an owner-visible live demo.
- **After:** run selected editor checks; require a live owner-visible demo only when the owner or project asks for one.
- **Why:** tests should not wait on a live presentation.
- **Read:** `WORKFLOW.md`, "Testing and review".
- **On the next request:** use the editor for selected checks without requiring an owner-visible demo.
- **Ask first:** nothing.

### 7.0 · 2027-01-02 · Install missing free tools and continue

A major change: required tooling no longer blocks a task when it can be installed for free.

- **Before:** a task stopped when the required MCP or tool was unavailable.
- **After:** install and configure missing free tooling, then continue; record the installation. Paid tools or services and sign-ins still need the owner's approval.
- **Why:** missing tooling should not prevent completion when the required tools are free and available to install.
- **Read:** `WORKFLOW.md`, "One process for every tool".
- **On the next request:** install required free tools that are missing, then proceed.
- **Ask first:** paid tools or services and sign-ins.

### 6.2 · 2027-01-02 · 3D modeling requires Claude or Blender MCP

- **Before:** no shared gate checked whether the session could carry out modeling work.
- **After:** modeling proceeds only with a Claude model or working Blender MCP access; otherwise the session stops modeling and records the blocker.
- **Why:** modeling requires a suitable model or direct Blender access.
- **Read:** `WORKFLOW.md`, "One process for every tool".
- **On the next request:** check the model or Blender MCP access before modeling.
- **Ask first:** nothing.

### 6.1 · 2026-12-31 · Test only what is complex; a test list and a bug list

- **Before:** checks were picked by what a change touched.
- **After:** no test for easy cases or for what already worked; a test list for complex work and a bug list for faults found after a release.
- **Why:** testing everything cost time and credit.
- **Read:** `WORKFLOW.md` "Testing and review".
- **On the next request:** a release lead reads it before testing.
- **Ask first:** nothing.

### 6.0 · 2026-12-30 · A release ends its leads

A major number: leads are no longer kept into the next release.

- **Before:** leads stayed until retired, and archiving needed a yes.
- **After:** after every release the next release's plans are written down, the leads of that phase are archived without asking, and temporary files are cleared. New leads take the next work.
- **Why:** finished leads piled up and their long histories cost credit to resume.
- **Read:** `WORKFLOW.md` "After a release".
- **On the next request:** if a release went out since the last clearing, do the steps.
- **Ask first:** nothing.

### 5.2 · 2026-12-30 · One worker for each lead on the small plan

- **Before:** on the smallest plan, one worker at a time over all teams.
- **After:** up to one worker for each lead at work.
- **Why:** one shared worker made leads wait for each other.
- **Read:** `WORKFLOW.md`, the table of workers and leads.
- **On the next request:** nothing.
- **Ask first:** nothing.

### 5.1 · 2026-12-30 · The owner names the watched limit

- **Before:** the watch went by the fuller of the short and long limits.
- **After:** the owner may name one of them.
- **Why:** the two limits run out at very different speeds.
- **Read:** `WORKFLOW.md` "Account and usage".
- **On the next request:** nothing.
- **Ask first:** nothing.

### 5.0 · 2026-12-30 · A short gate before a release; fast and cheap work

A major number: testing before a release may now be cut to a few named checks.

- **Before:** all picked checks stood before a release; no rule on speed and cost.
- **After:** the owner may name a short gate, with everything else checked after the release; new part "Fast and cheap".
- **Why:** waiting for checks and reading long notes cost time and credit.
- **Read:** `WORKFLOW.md` "Fast and cheap", "Testing and review".
- **On the next request:** give your note a short `Now` part.
- **Ask first:** naming the gate is the owner's.

### 4.1 · 2026-12-30 · Close the heavy program you started

- **Before:** nothing said whether an editor or other heavy tool stays open after a job.
- **After:** whoever started it closes it when the job is done; one the owner opened, or one another job uses, stays open.
- **Why:** idle heavy programs hold the memory the next job needs.
- **Read:** `WORKFLOW.md`, the heavy job rules.
- **On the next request:** close such a program of yours that no job needs.
- **Ask first:** closing what the owner opened.

### 4.0 · 2026-12-30 · The owner decides how many work at once

A major number: the table that cut workers and leads by usage is removed.

- **Before:** over 60% of a limit half the workers and leads, over 85% nothing new; the main session handed over at a half-full context; no role and no rule for housekeeping.
- **After:** usage alone cuts nothing, the owner decides; the main session stays until the owner signs off; an optional Chore lead; what a finished job leaves behind is cleared up by a script that reports first.
- **Why:** the owner of a project wants to set the width of the work, and housekeeping buried the main session while the drives filled.
- **Read:** `WORKFLOW.md` "Chore lead", "Account and usage", "One task per session".
- **On the next request:** nothing.
- **Ask first:** removing anything that cannot be made again.

### 3.12 · 2026-12-30 · The owner can allow several heavy jobs

- **Before:** one heavy job on a computer at a time, and none beside a live test.
- **After:** one by default; the owner can set a higher number and a memory budget. All heavy jobs count together, free memory still decides, and each takes a lock for its slot.
- **Why:** a computer with enough memory can run more than one job safely.
- **Read:** `WORKFLOW.md`, the list of heavy job rules.
- **On the next request:** nothing.
- **Ask first:** nothing.

### 3.11 · 2026-12-30 · One task per session, then hand over

- **Before:** a session could plan, build and go on into the next task; an error could be tried again and again.
- **After:** one task and one delivered commit per session; big work is planned first and built by a fresh one; noisy work goes to subagents; stop and hand over at a finished plan, a context 40 to 50% full, or the same error twice. The task's log is the plan and the handoff. The main session is not held to one task, and known failures are no strike.
- **Why:** a long, mixed context loses quality and costs more, and repeated guessing wastes the plan.
- **Read:** `WORKFLOW.md` "One task per session".
- **On the next request:** nothing.
- **Ask first:** nothing.

### 3.10 · 2026-12-30 · Done and stale jobs leave STATE.md

- **Before:** "finished things leave it" was one clause, easy to pass over, and the state page grew far past its limit.
- **After:** a done or stale job is removed in the same turn, like a worker's log. What stays true is moved first.
- **Why:** an old page costs reading at every pick-up and hides what is true now.
- **Read:** `WORKFLOW.md` "Write it down as you go".
- **On the next request:** nothing.
- **Ask first:** nothing.

### 3.9 · 2026-12-29 · No owner lock on the rules

- **Before:** a hook ran before every file edit and the rules could be locked to one person. The hook command failed under Copilot on Windows, so every edit there was denied.
- **After:** no edit hook and no owner lock.
- **Why:** the owner: "remove the blocking logic as well as the block hook".
- **Read:** `templates/.claude/SKILL_RULES.md`.
- **On the next request:** nothing.
- **Ask first:** nothing.

### 3.6 · 2026-12-29 · One silent watcher for any tool

- **Before:** watching was tied to one session and one tool.
- **After:** "continue" starts one hidden watcher for credit and memory that outlives the chat's command and warns silently; "wrap up" stops it.
- **Why:** the watch has to work the same whichever tool is in use.
- **Read:** `WORKFLOW.md` "Account and usage".
- **On the next request:** nothing.
- **Ask first:** nothing.

### 3.5 · 2026-12-29 · Free memory is watched

- **Before:** nothing watched the computer's memory while several sessions worked.
- **After:** where a script can read it, it wakes the main session when memory is low; idle saved sessions are ended first.
- **Why:** too many sessions and tools at once can stop a build or crash an editor.
- **Read:** `WORKFLOW.md` "Account and usage".
- **On the next request:** nothing.
- **Ask first:** nothing.

### 3.4 · 2026-12-29 · The limits are watched without cost

- **Before:** the main session was to look at the limits every half hour, which itself cost credit.
- **After:** where a script can read the limits, it waits in the background and wakes the session only at the floor.
- **Why:** watching should not use up what it protects.
- **Read:** `WORKFLOW.md` "Account and usage".
- **On the next request:** nothing.
- **Ask first:** nothing.

### 3.3 · 2026-12-29 · Hand over before the credit runs out

- **Before:** near the limit, nothing new was started; nothing made sure the work was saved in time.
- **After:** the main session keeps a reserve for saving everything, estimated from the open work, and starts "wrap up" by itself when what is left gets close to it.
- **Why:** saving and handing over costs credit too, and has to begin while there is some.
- **Read:** `WORKFLOW.md` "Account and usage".
- **On the next request:** nothing.
- **Ask first:** nothing.

### 3.2 · 2026-12-29 · "continue" and "wrap up"; names are tool, project, role

- **Before:** "continue" made a session the main one only as its first message; session names ended with the tool.
- **After:** "continue" in any chat that was not briefed as a lead or worker makes it the main session and starts the whole circuit; "wrap up" saves all work so another account or app can go on. Names read `<tool> - <project> - <role>`.
- **Why:** the owner should not have to say each time what to start.
- **Read:** `WORKFLOW.md`.
- **On the next request:** rename your session.
- **Ask first:** nothing.

### 3.1 · 2026-12-28 · Session names end with the tool

- **Before:** Orca sessions and workspaces started with `Orca · `; other tools had no mark.
- **After:** every session name ends with the tool it runs in: `<project> · <role> · <tool>`.
- **Why:** sessions of different apps sit side by side and get mistaken for each other.
- **Read:** `WORKFLOW.md` "Roles", "In Orca".
- **On the next request:** end your session's name with your tool.
- **Ask first:** nothing.

### 3.0 · 2026-12-28 · The main session hands out the work without asking

A major number, because rules are reversed: picking up may start more than one session, and a question of taste no longer stops the work.

- **Before:** picking up started at most one session; the owner was shown something before a choice of taste was made.
- **After:** the main session gives every open job that does not wait for the owner to its lead, up to the plan's limit; a choice with a recommendation is taken and shown; money, sign-in, downloads, deletion, publishing, messages and undescribed new things still wait.
- **Why:** the owner wants the team at work, not to be asked about each step.
- **Read:** `WORKFLOW.md` "Main session", "Starting sessions", "Deciding".
- **On the next request:** hand out the open jobs; name the picks taken.
- **Ask first:** only what "Deciding" names.

### 2.1 · 2026-12-28 · A new account is asked for its plan again

- **Before:** the plan or seat was asked once on a computer, so another account worked with the old number.
- **After:** `.local/plan` also names the account. Another account, or one that cannot be told, is asked again and works as `20` until it answers.
- **Why:** the owner switches accounts, and each has its own limits.
- **Read:** `WORKFLOW.md` "Account and usage".
- **On the next request:** compare the account with `.local/plan`; ask when they differ.
- **Ask first:** nothing.

### 2.0 · 2026-12-28 · Short prompts, contractor, parallel work, sizing by plan, change logs

A major number, because rules are reversed: the main session now does small work, the two-worker limit is gone, and near the usage limit no new work starts.

- **Before:** the main session did no work however small; at most two workers and one session started at a time; a usage limit was no reason to do less; model and effort depended on the plan, the number of sessions did not; a project had no way to show others what changed; no guide for people.
- **After:**
  - Short prompts: the owner types the task, the session picks the role. Order of authority written down.
  - Small work stays in the main session. A separate task that arrives while it is busy goes to a contractor.
  - Shared skeleton first, then units that share no file in parallel, then the lead integrates.
  - Number of workers and running leads follows plan and usage: 1 and 3 workers on 20 and 100, up to 8 on 200; at most 3 running leads on 20 and 100.
  - Never invent a business rule. Second check for costly work. A design is reviewed by a non-writer before approval.
  - Variants: a project that forbids committing unasked, several people on one repository, delivery by merge request.
  - Every output has one place. Confirmed decisions are recorded with their source.
  - Archiving a session needs a yes or a standing yes.
  - Ground rules for change logs, a log reader and a sync hook. Optional single owner of the rules with a guard hook. Scripts run on Windows, macOS and Linux and say what they are for.
  - New `GUIDE.md`: what to type and what to expect.
- **Why:** carried back from use in a project.
- **Read:** `WORKFLOW.md` "Short prompts", "Starting sessions", "Change logs". People: `GUIDE.md`.
- **On the next request:** in a project set up before this entry, offer to copy the new `templates/` files.
- **Ask first:** copying them.

### 1.0 · 2026-12-28 · Three levels

**Three levels**
- Before: the main session, leads that wrote no code, and workers as long-lived sessions of their own.
- After: a main session that only directs; long-lived leads, one for each real area, that do the core and hard work themselves; workers as temporary subagents, one task each.
- Why: fewer sessions to look after and less history to re-read.

**Retiring leads**
- A lead is retired when it has had no task for an active working day, when its area is finished, or when resuming it costs more than a fresh start (at a milestone, over about 150k tokens of history; an estimate).

**Old sessions**
- Finished worker sessions and retired leads are taken off the list. Branches are kept.

**Patch notes**
- Every release carries patch notes, and every change of these rules gets an entry here.
