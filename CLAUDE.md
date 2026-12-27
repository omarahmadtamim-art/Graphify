# Graphify

`README.md` lists what is in this repo. It is public, so keep private details, footage and keys out of commits.

Before the first code you write or change in a session, load the `ponytail` skill with the Skill tool, even for a
small change. Skip this if "PONYTAIL MODE ACTIVE" is already in your context, the user turned it off, or you
don't have the skill.

## Who does the work

The main chat plans, decides and checks. Cheaper workers do the rest:

- `builder` (Sonnet): building from a settled plan, when it spans several files or more than a few dozen lines.
- `quick-task` (Haiku): small mechanical jobs whose output would clutter the main chat.

Do the job directly when describing it would take about as long as doing it. A worker starts with no memory of
the chat and uses its own tokens, so small handoffs cost more than they save.

Give each worker the goal, the files, the limits and the check to run. Never give two workers the same file at
once. Read the changes and rerun the check yourself before calling the work done.
