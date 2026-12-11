# Site review, 2026-12-11

A full pass over the 16 web pages (`html/*.html`) and the 154 docs pages (`docsrc/**`). Every page was read completely. Facts in doubt were checked by reading the code of the agent server, the cloud service and the skill (reading only).

Part 1 lists what was fixed. Part 2 lists what needs your input: each item has a number, the place, the problem and a proposed fix. Part 3 lists what belongs to other projects.

Nothing is deployed.

## What was checked and is clean

- 175 pages: no broken links or anchors, no comments, sitemap complete, API address correct.
- No "Search2o" in visible text. Jev and TypeSafe are named only on Data privacy. No agent server version is named. No all-caps headings.
- No misspelt or doubled words (dictionary check over every page).
- Every page's title, meta description and og:description agree with each other and with the page. Every figure's aria-label agrees with its figure.
- The md copies in `content/pages` match their web pages.
- Five roles on every page; groups described as available on every page; the Access control pages are linked from their new place everywhere.
- Every search figure agrees with the Search quality tables.
- Every "The API" table agrees with the role checks in the cloud service.
- The legal pages were checked only for names, dates and addresses. Their text was not reviewed.

## Part 1. Fixed

### Roles: a page gave a job to the wrong role

| Where | Was | Now |
|---|---|---|
| `html/development.html` (and md copy) | an allowlist "that developers create" | "that development leads maintain" |
| `docsrc/runtime/system-variables.html` | "when a developer enables them" | "when a development lead enables them" |
| `docsrc/agent-definition/namespaces.html`, `python-expressions.html` | the same | the same |
| `docsrc/agent-execution/conversation-state.html` | "An administrator can switch to keys held entirely in your organization." | "A development lead can turn on end-to-end encryption, which keeps the key in your organization." |
| `docsrc/introduction/how-it-fits-together.html` | "when an administrator changes the configuration" | "when a development lead changes the configuration" |
| `docsrc/runtime/overview.html` | "A development lead or an administrator changes a part or a profile" | "A development lead changes a part or a profile" |
| `docsrc/rest-api/clients.html`, `docsrc/gui/building-a-ui-with-an-ai-assistant.html` | "an administrator has narrowed the allowed CORS origins" | "a development lead has narrowed…" |
| `docsrc/hooks/adapters-and-validators.html`, `docsrc/hooks/overview.html` | a refused profile save is shown "to the developer" | "to the development lead" |
| `docsrc/security/data-privacy.html` | Configuration is read by "Developers or administrators, by part" | "Developers and above" |
| `docsrc/rest-api/overview.html` | `/api/dev/` was said to save profiles; `/api/admin/` read as if a development lead ranks above an administrator | The two rows now say who reads and who changes what, as the code does |
| `docsrc/getting-started/the-gui.html`, `docsrc/introduction/parts-of-the-system.html` | Two different lists of what administrators and owners see | One list: users, groups, authentication, the license and the User usage report; owners also get billing |
| `docsrc/gui/index.html` | Only the audit log was limited to developers and above | The audit log, asking the docs and messages are all for developers and above, as three other pages say |
| `docsrc/introduction/what-is-tactet.html` | "…which agents each user can find and run, with single sign-on and an audit log." (the tail attached to nothing) | "Administrators manage the account, its users and single sign-on, and decide with groups which agents each user can find and run. An audit log records every change." |

### Groups: leftovers of the time before groups

| Where | Was | Now |
|---|---|---|
| `docsrc/skill-integration/what-tactet-provides.html` | "A new agent is available to everyone as soon as it is published and described." | "…available to every user its groups allow…" |
| `docsrc/development/publishing.html` (two sentences) | The publish check listed the tag and left out the groups | Lists the title, the groups, the limits, the prompts and the const, as the cloud service compares them |

### Facts that were wrong

| Where | Was | Now | Checked against |
|---|---|---|---|
| `docsrc/skill-integration/installing-the-skill.html` | "The script waits up to 600 seconds… raise `TIMEOUT` in the script" | "waits up to 60 minutes… set the number of seconds in `TACTET_TIMEOUT` or in `~/.tactet/timeout`" | the skill's script and README |
| same page | `cp -R tactet …`, `python3 tactet/scripts/tactet.py` | `skills/tactet` in all three commands | the skill's repository |
| `docsrc/llm/vendors.html` | `url` example `https://api.openai.com` | `https://api.openai.com/v1/responses` (the agent server posts to the URL exactly as written) | the seeded profile in the cloud service |
| `docsrc/agent-execution/order-of-execution.html`, `docsrc/agent-definition/commands.html` | A pause saves "the loop iteration"; "A pause cannot be resumed mid-iteration" | "the iteration of a `while` loop"; "A `for` loop cannot resume after a pause. Use a `while` loop with an index variable." | the agent server |
| `docsrc/agent-execution/building-on-each-other.html`, `docsrc/introduction/how-it-fits-together.html` | State is saved "when an agent ends or pauses" | "ends successfully or pauses" (a failed run saves nothing) | Conversation state page |
| `docsrc/hooks/overview.html`, `docsrc/hooks/index.html` | Hooks run "before an LLM or API call" | "before and after an LLM call, before an API call" | LLM and API calls page |
| `docsrc/access-control/users-and-roles.html` | A freeze "stops every change to agents and configuration" | Added: "The sign-in settings can still be changed." | the cloud service |
| `docsrc/security/data-privacy.html` | "With the default setting the account's key is managed by Tactet" | "With built-in encryption, Tactet manages the account's key" | settled name of the mode |
| `docsrc/security/index.html` | The section lead did not mention Secrets in agent code or end-to-end encryption | Both are in the lead | |
| `docsrc/introduction/index.html` | "from the search interface to an answer"; How the platform scales missing | "from a client to an answer, and how the platform scales" | |
| `docsrc/agent-definition/commands.html` | The lead listed "progress" as an area | "instrumentation" (progress, trace, log) | |
| `docsrc/agent-definition/const.html` | A block of agent code titled "Definition" | "Agent code" | settled terminology |
| `docsrc/development/build-with-ai.html` | "Every request carries four things" (the settled list has five) | "Every request carries the following" | |

### Broken sentences, wrong link texts, layout

| Where | Fix |
|---|---|
| `html/pricing.html` | The link covered a whole sentence ("Tactet is in open beta. Create an account"). Only "Create an account" is the link now. |
| `html/runtime.html` (and md copy) | "Neither limit can be caught…" followed six items. Now "The time limit and the LLM cost limit cannot be caught or bypassed…" |
| `html/development.html` | The link "agent runtime" pointed at Controlled execution. It points at the Agent runtime section. |
| `html/demo-agents.html` | Heading "The 200 agents in the demo" now matches the title: "…in the live demo". |
| `docsrc/hooks/overview.html` | "hooks do not reach a running agent server before its next run" read as the opposite of what is meant. Now "a changed hook does not reach a running agent server; the page says so when it saves." |
| `docsrc/access-control/users-and-roles.html` | "…and read it, and the fields are disabled." Now "A developer can open and read every Profiles, Guardrails and Operations page; the fields are disabled." |
| `docsrc/profiles/overview.html` | "…or to everyone, which a new profile is." Now two plain sentences. |
| `docsrc/chat-integrations/finding-an-agent.html` | "Either works" had only one thing to refer to. The second choice is now named. |
| `docsrc/rest-api/writing-an-orchestrator.html` (and md copy) | "The search calls can run in parallel. It returns…" Now "Each call returns…" |
| `docsrc/comparisons/langchain.html` | "Agents do not call other agents. Its limits…" Now "An agent does not call other agents." |
| `docsrc/skill-integration/overview.html` | A list without "and": "the allowlist and their time and cost limits". |
| `docsrc/skill-integration/index.html` | The lead did not parse ("such as A, B and C, or any harness…"). Reworded. |
| `docsrc/runtime/runtime-limits.html` | "The table also holds…" with no table before it. Now "The settings table below…" |
| `docsrc/agent-execution/error-handling.html` | `ask` was said to "end a run". Now "Three commands stop a run on purpose". |
| `docsrc/system-management/audit-log.html` | Dropped "where access depends on the role" (developers read every configuration page). |
| `docsrc/development/trace-and-validation.html` | The paragraph on **Clear** sat under "Sensitive values are masked". It is back with the console's other controls. |
| `docsrc/gui/operations.html` | Link text "Secrets" is now the page's title, "Secret vault". |
| `docsrc/chat-integrations/integration-tokens.html` | Link text "Connecting a person" is now the page's title, "Connecting a user". |
| `docsrc/introduction/tactet-agents.html` | The first paragraph was the only one in the docs without the lead style. |
| `docsrc/search/search-quality.html` (and md copy) | "neighbouring" is now "neighboring" (the site uses American spelling). |

Earlier today, before this pass: the "encrypted" label and the short arrows on Parts of the system and Pricing, the wrong-way arrowheads in three docs figures, and the arrows that stopped short in three more.

## Part 2. Needs your input

### Home page (hand-written, so nothing was changed)

| # | Where | Problem | Proposed |
|---|---|---|---|
| 1 | `html/index.html:231`, aria-label | "the same dark colour": the only British spelling on the site | "color" |
| 2 | `html/index.html:212`, `:218` | "One skill connects your harness to every agent." and "…to every agent in the backbone", now that groups limit what a user can run | Keep as shorthand, or "to all the agents a user may run" |

### Web pages

| # | Where | Problem | Proposed |
|---|---|---|---|
| 3 | `html/harness.html:66, 87, 235, 269` and its meta description | "every published agent", "available to every user on the next request", on a page that also says groups decide who can run each agent | Keep as shorthand, or qualify line 235: "available on the next request to every user whose groups allow it" |
| 4 | `html/harness.html:254` against `:131, :185` | Table: "Every step runs on the harness model". Prose: Claude Code can give a skill or a subagent a different model, but only a Claude model. | Table cell: "Every step runs on the harness vendor's models" |
| 5 | `html/demo-agents.html:65` | "The agents themselves were written by AI, as the purpose is to demonstrate the capabilities of the platform." The reason does not follow, and it reads as an excuse. | "The agents were written by AI. They exist to demonstrate the platform, not to do real work." |
| 6 | `html/runtime.html:116` | "Every HTTP call goes through a connection pool"; the docs say LLM calls and `api` commands | "Every LLM call and every `api` command goes through a connection pool…" |
| 7 | `html/why.html` | The "Central control" line says "access rules", and the new "Access by group" line follows it | Drop "access rules" from the first line, or leave |
| 8 | Page source of every page | The old short name is still in names a visitor does not see but anyone reading the source does: `s2o-theme`, `data-s2o-demo`, `is-s2o`, `window.SEARCH2O_CONFIG` | Rename, together with the demo scripts that the UI project builds; or leave |

### Docs: a fact only you know

| # | Where | Problem | What to decide |
|---|---|---|---|
| 9 | `docsrc/security/encryption.html:13` | "Rotation does not protect data already written under a stolen key; it limits future exposure." and "If a key is known to be exposed, contact support." This is about the encryption key, but it follows "rotates the Tactet-managed key from the License page". | Keep, or cut both sentences |
| 10 | `docsrc/support-licensing/account-limits.html:76` | "A search request can be up to 1,000 characters, and all of it is kept." The cloud service allows 1,000; the agent server accepts up to 10,000 and passes on the first 500. "All of it is kept" also sits badly beside "Search neither saves nor logs the unencrypted request". | The number to state, and where the request is kept (for example "The conversation keeps the whole request, encrypted.") |
| 11 | `docsrc/system-management/agent-server-sizing.html:22, :28` against `:8` | 24 runs per second with no failures is given for 80 runs and again for 100 runs; a third figure is "400 runs in flight". The settled capacity figure is 80. | Restate line 22 with the 80-run test, or say what the 100 and 400 figures measure |
| 12 | `docsrc/introduction/how-the-platform-scales.html:9, :23` | "about 26 runs per second from 90 agents at once": the table has rows for 80 and 100, none for 90. And "run by 30 users" beside a table that goes to 100 at once. | Add the 90 row or quote the 100 row; say what the 30 is |
| 13 | `docsrc/gui/account.html:16` | "License: The account name and three administrator actions". The other pages make the account's name an owner matter, and no UI page says where the owner changes it. | Does the License page only show the name? Where does the owner change it? |
| 14 | `docsrc/gui/index.html:4`, `docsrc/gui/personal.html:1` | Do people with the user role see the docs icon (to read the documentation), or nothing? | One sentence, once known |
| 15 | `docsrc/runtime/overview.html:13` | The list of changes that drop a cached agent ("its code, title, tag, time and cost limits, prompts or const") leaves out groups | Add "groups" if a groups change also reaches running agent servers that way |
| 16 | `docsrc/skill-integration/finding-and-running-an-agent.html:20`, `what-tactet-provides.html:77` | The docs: for a password, "the harness gives the user the link to the conversation in the UI". The published skill: it tells the user the request cannot be completed in the chat, and gives no link. | Which is right; the docs or the skill then changes |
| 17 | `docsrc/skill-integration/finding-and-running-an-agent.html:1, :29` | The page says the harness sends each part "in turn" in one conversation. The skill and Writing an orchestrator say independent parts run in parallel, each in its own conversation. | Rewrite the section for both cases (your wording) |
| 18 | `docsrc/skill-integration/installing-the-skill.html` | The skill's README leads with two install routes the page barely mentions: the Claude Code plugin and `npx skills add` | Whether the page shows them |

### Docs: wording that is yours to choose

| # | Where | Problem | Proposed |
|---|---|---|---|
| 19 | `docsrc/commands/api.html:16, :31`, `docsrc/development/trace-and-validation.html:93` | The page advises `sys.secret[...]` in the agent, and its example uses it. That needs a development lead, and the page does not say so; the example fails validation for a developer. | Lead with "Put them in the API profile", add "A development lead may also read them with `sys.secret[...]`; see Secrets in agent code", and move the key in the example into the profile |
| 20 | `docsrc/agent-definition/const.html:93` | "Both prompts use the `agent` scope, so this agent remembers its own conversation with the customer". Each prompt keeps its own history, so a text follow-up does not see the photo exchange. | "each prompt keeps its own history of this agent's exchange with the customer", or use one prompt in the example |
| 21 | `docsrc/agent-definition/prompts.html:20` against `:106` | "A prompt needs a system text, a user text, or both", but an empty user text is an error except in one case. A reader writes a system-only prompt and it fails on first use. | Say on line 20 when a system-only prompt can be used |
| 22 | `docsrc/gui/building-a-ui-with-an-ai-assistant.html:28` | The first example imports from `./api/tactet`; the table just above puts those files in `src/orval/`. `src/api/` is introduced 40 lines later. | Import from `./orval/tactet` there, or move the example down |
| 23 | Two pages titled "Build with AI" | `development/build-with-ai.html` and `gui/building-a-ui-with-an-ai-assistant.html` have the same title, and links to them read the same | Rename the UI page, for example "Building a UI with an AI assistant" |
| 24 | `docsrc/comparisons/langchain.html:1, 16, 24, 58` | "everyone else runs them", "Everyone in the enterprise": the page never mentions groups | One sentence: "Groups decide which agents each user can find and run." |
| 25 | `docsrc/skill-integration/what-tactet-provides.html:69` | Heading "Publish once, for every user and harness" and "replaces the old version for everyone" | Keep, or qualify with groups |
| 26 | `docsrc/skill-integration/what-tactet-provides.html:63` | The link "Reports" points at the LLM cost page only, in a sentence about duration, failures and users | Point it at the Reports section |
| 27 | `docsrc/search/why-search.html:1`, `docsrc/search/search-quality.html:1` | "thousands of agents" is not qualified on these two pages | "thousands of focused, single-task agents" |

### Housekeeping that needs your word (deleting)

| # | What |
|---|---|
| 28 | `content/pages/development.txt`, `focused-agents.txt`, `runtime.txt`, `search.txt`: old copies that the md files replaced |
| 29 | `html/images/og13.png`, `og14.png`, `og15.png`: no page uses them |
| 30 | In the bucket, after the next deploy: the old addresses under `docs/system-management/` (users-and-roles, groups, service-accounts, authentication, single-sign-on) stay until removed |
| 31 | `html/styles/styles.css` keeps unused rules (`.why-fit`, `.why-try`, `.why-go`) |

## Part 3. Other projects (nothing was changed there)

- **Agent server:** the description of the `deleteGroup` route says the group "is removed from every user, agent and profile". The cloud service refuses the delete while the group is in use, which is what the docs say.
- **Agent server:** the description of the `freeze` route says developers can still create drafts. The cloud service blocks drafts too, which is what the docs say.
- **Agent server:** it accepts a search request of up to 10,000 characters and passes on the first 500; the cloud service allows 1,000 (see item 10).
- **Cloud service:** the docs summaries used by "ask the docs" are keyed by the old page addresses under `system-management/`.
