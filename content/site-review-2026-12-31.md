# Site and docs review, 2026-12-31

Scope: the 15 site pages, the 4 legal pages (names, dates and contradictions only, not the legal
substance), and all 145 docs pages. Every statement that I call wrong was checked against the
code of the agent server (`search2o`), the cloud service (`s2oserver`), the UI (`ui1`) or the
skill (`search2o-skill`). Nothing is deployed.

The document has four parts:

1. Fixed: what I changed, because the code or another page proved it.
2. Questions: what needs your decision, most serious first, each with a suggested answer.
3. For other projects: text that the docs build copies from the code, which I cannot change.
4. Checked and found correct.

---

## 1. Fixed (about 60 edits)

### Wrong against the code

| Page | Was | Now |
|---|---|---|
| Skill: Installing the skill | "The script waits up to 60 minutes… set `TACTET_TIMEOUT` or `~/.tactet/timeout`" | "The script waits until the agent finishes." The script has had no timeout since skill commit 847bf87 (2026-12-26). |
| Code editor | a repeated command is inserted as `var.1`, `var.2` | `var_1`, `var_2` |
| Trace and validation | "a prompt cannot read `result`" | a prompt can read `result.api` when that command runs before every `llm` command that uses the prompt |
| Trace and validation | stage 2 said the agent server checks that every secret exists; a bullet described a "Secret" error kind | The cloud service checks that each secret is declared in the Secrets settings (stage 1). The UI has no "Secret" kind, so the bullet is removed. |
| Python expressions | quoted `Secret 'NAME' was not found.` as the validation message | The two real messages: `Secret 'NAME' is not declared in the secrets settings.` (cloud service) and `Secret 'NAME' not found` (validation run, when this agent server does not hold a declared secret) |
| Python expressions | "one of the seven names above" | six |
| Prompts | my half-converted example from yesterday: two versions of the same line, and the table read `{order}`, which nothing sets | one lead-in line; the table reads `{result.api}` |
| Error handling | `Could not evaluate the Python expression at main.commands.var: 'phone'` | `Could not evaluate the Python expression: 'phone'`, with the path given separately, as the code does |
| Structure, Commands index | "A label holds letters, digits and underscores." | adds "and starts and ends with a letter or a digit" (`api_` and `api_x_` are refused) |
| Functions, func | a function cannot call itself "while it is running" | validation refuses an agent whose functions call each other in a loop |
| Describing an agent | "fails with `descriptionTooShort` (HTTP 422)" | that error code no longer exists; now "refused with HTTP 422 and a message that states the minimum" |
| Secret vault; Hooks: Secrets and encryption | the vault hook is called "once for each secret the agent reads", before a run | once for each declared secret: at startup, when the Secrets settings change, and when the cache period has passed |
| Secret vault | never said that a secret must be declared | "An agent or a profile can read only a secret whose name is declared in `names`." |
| Secret vault | "Values read by an agent are never written to traces, logs or reports" | Traces are masked; the `log` command and the output are not. The sentence now says what is masked and that a secret reaches the agent's own log messages and output. |
| Secret vault (my text from yesterday) | "every developer can open every draft and every agent" | "every developer can open every published agent and make a draft of it". A draft is private to its developer in the code, and two other docs pages say so. |
| End-to-end encryption | the list of what needs an old key left out the const and conversation titles | both added. A reader who retired a key by the old list would lose every agent's const. |
| Compile rules | the length limit "is checked when the draft is validated" | "the agent server checks it when the draft is saved" |
| Hooks: Adapters and validators; Hooks overview | "the development lead sees the message" when a profile save is refused | developers save profiles, so "the developer who is saving the profile" |
| Hooks: Lifecycle | `onAgentEnd` and `onAgentError` receive "the same keys" as `onAgentStart` | the seven shared keys are listed; `isNewConversation` and `startFromAsk` go only to `onAgentStart` |
| Allowlist | scope of an expression listed `sys`, `const`, `command` | adds `result` |
| Audit log | "lists the names of the fields that changed, never their values" | adds that a change to the Secrets settings lists the secret names added and removed; removes "or the names of secrets" from the reason given lower down |
| Controlled execution | "Every run… is recorded in the reports" | "Every run of a published agent" (validation runs are not) |
| REST: Conversations | "the response also carries the question as `askInput`" | `askInput` is on the turn, not inside `response` |
| REST: Overview | `/api/auth/`: "Anyone" | "Anyone, except `logout`, which needs a browser session" |
| Single sign-on | "the *Create user* setting" (no such setting) | "when `provisioning` is `createUser`" |
| LLM adapters | offers the adapter "under *Adapters*" (no such label) | label removed |
| Getting started: The UI | developers' pages left out the reports | added |
| Six pages | "Operations > Secrets & encryption" | the UI has two pages, "Secrets" and "Encryption"; each mention now names the right one |
| Search settings | listed only `search.tag` | adds `search.confirmRun` (default true), as on the Agent servers page |
| Docs figure "One agent, or none" | "runs at once" | "the client runs it" |

### Wrong against today's decisions or the standing rules

| Page | Was | Now |
|---|---|---|
| LangChain comparison | "A Tactet agent is short-running" | "performs a single task, in steps that its developer defined" |
| Your first agent | heading "2. Draft it with AI" | "2. Build it with AI" |
| Conversations page (site) | "the UI ran it automatically. The UI can also be set to confirm…" | The default flipped on 2026-12-30: "The UI named the agent and ran it when the user confirmed. The UI can also be set to run a matched agent at once." |
| Chat with agents demo page (site) | "The agent that search finds runs at once." | "Search names the agent it finds, and the agent runs when you confirm." The demo's code has confirm on. |
| Get started (site) | "Profiles > API profiles", "Its doc", "Profile doc" | "Profiles > API" (the menu item), "Its documentation", "Documentation" (the field's label in the UI) |
| Docs figures | group labels in capitals: "YOUR ORGANIZATION", "CLAUDE CODE", "BUILT-IN (DEFAULT)", "END-TO-END" | sentence case |

### Language

- Runtime limits: "only the first that many items" → "only that many items, starting from the first".
- Agent servers: "agent servers that share a configuration can serve any request any of them can" → "any agent server that shares the configuration can serve any request".
- Build with AI: "the used profiles" → "the profiles".
- Data privacy: "Finds the matching agents" → "agent".
- Search tests: "The three result columns of a row add up to 100%" → adds "apart from rounding" (three printed rows sum to 99.9 or 100.1).

After the fixes: docs rebuilt (145 pages); all 36 docs examples pass the model check and the
compiler (the same seven context-only messages as before). I looked at the Get started example
cards at 1280 and 320, and at the two rebuilt docs figures at 1280. The group labels of the
figures were hidden behind the page header in my crops, so I did not see them.

---

## 2. Questions

### A. Security and privacy wording (a security reviewer will compare these pages)

**A1. Home page, Data privacy card:** "Requests, conversations and memories are encrypted by
default." The request and the text of each memory reach the cloud service in plain form; only
the stored copy is encrypted (Data privacy docs page, Controlled runtime page).
The docs Security index has the same slip: "protects the requests, conversations and memories
that leave your organization".
*Suggested:* home: "Conversations and memories are stored encrypted by default."
Security index: "protects the conversations, memories and const that the cloud service stores".

**A2. Controlled runtime page (site) and Controlled execution (docs):** "What an agent handles
during a run (API responses, database rows, credentials, variables) is not sent to the cloud
service." Conversation and agent variables are sent, encrypted, with the conversation state. So
are the message history, the error message of a failed run (unencrypted, for the reports) and
memory text.
*Suggested:* "…(API responses, database rows, credentials, local variables) stays on the agent
server, unless the agent writes it into its output, a conversation variable or a memory."

**A3. End-to-end encryption page:** it opens "Nobody outside your organization, Tactet included,
can read the conversations, memories and const that the cloud service stores", and its limits
section does not say that requests and memory text still pass through the cloud service in
plain form. Only the Data privacy page says it.
*Suggested:* add a fourth limit: "A request and the text of a long-term memory reach the cloud
service in plain form, for search and for indexing. The cloud service stores neither in plain
form."

**A4. Hooks: LLM and API calls:** "They cannot change a call." True for the LLM hooks (they get
a copy). `beforeApiCall` receives the real headers, query parameters and body, so a hook that
changes them in place changes the request (`tactet/commands/api.py:143-149`).
*Question:* is that intended? If not, it is a fix for the agent server; if yes, the sentence
should say "What they return is ignored."

**A5. Agent servers page, generated table:** `allowCrossOrigin` defaults to `['*']`, and the
server allows credentials. A reviewer will quote this.
*Suggested:* one sentence telling operators to set it to the UI's origin in production.

**A6. Compile rules:** "The rules are applied to a draft, at validation and at publishing."
Publishing does not compile again; it publishes what the last validation stored. A rule changed
between the two is not applied.
*Suggested:* "The rules are applied when a draft is validated. Publishing publishes what
validation checked." (Also on Runtime overview: "when it is next validated or published".)

**A7. Introduction: "An audit log records every change."** The Data privacy page scopes it to
agents, configuration, profiles and users. "Every" is a strong word.
*Suggested:* name the set.

### B. Claims that the product or the tests may not support

**B1. Single sign-on is described as available** (What is Tactet, Parts of the system, the whole
Single sign-on page), but the seed file in the cloud project turns it off on both service
levels: `ssoAllowed=cls._flat(0, 0)`, with the comment "Neither level offers single sign-on
(Ram, 2026-09-21)". I read only the seed file, not the live database.
*Question:* is SSO on? If it is offered on request, the pages should say so.

**B2. Home page drawing: "Tactet cloud service: shared or dedicated"** (visible, and in the
aria-label). The pricing page says "Shared; dedicated planned", and the Conversation state docs
page says "will be offered in the future".
*Suggested:* home: "shared" only, or "shared; dedicated planned".

**B3. Pricing page: "Always free" / "The agent server is always free".** The terms say free
access may be modified or ended at any time, and the license says each future version is
governed by its own agreement. A buyer's lawyer will put these side by side.
*Suggested:* "Free" and "No license fee", as the page's meta description already says.

**B4. Search tests page, speed table (0.35 s / 0.5 s; also "under a second" on the home page).**
The table is the one measured before the change to agent-or-none on 2026-12-26; the worklog
lists "speed table not rerun" as open. Two catalogs are missing from it without a reason given.
*Question:* rerun before customers see it?

**B5. Search tests page: four test catalogs break the product's own rule.** Descriptions must be
at least 100 characters, and the page says each test agent has a description "like a real
published agent". In the published zip, all 100 Supply chain descriptions are under 100
characters (the longest is 90), 92 of 100 in Large corporation, 150 of 1,000 in Retailer 1,000,
and 3 of 500 in Retailer 500. These are also the catalogs where search returned an agent least
often, which supports the page's own argument.
*Suggested:* say so on the page: "Four catalogs were written before the 100-character minimum,
and some of their descriptions are shorter."

**B6. Search tests page: "you can reproduce all the numbers on this page".** `tables.py` in the
zip prints the summary tables and, by catalog, only part of the By catalog table (not the GPT
and Gemini "Agents" and "None answers" columns). The speed and other-language figures are not
in the zip at all. The data for the missing columns is in the zip.
*Suggested:* "every number in the results tables", or extend the script.

**B7. Search tests page, two unsupported sentences:** "LLMs are trained to match less strictly"
and "In practice, when descriptions cover every action of an agent, there will be far fewer
misses than the numbers above show." Neither has a figure behind it, and the second is a
promise. They sit beside the one table where the models beat search.
*Suggested:* "We expect fewer misses when…", and drop "are trained to".

**B8. Search tests page: "thinking set to low, which makes its cost comparable to that of GPT
6.2 Sol".** No cost figure is on the page or in the source note.

**B9. Home page: "95.7% precision", "94.2% precision".** The Search tests page never uses the
word; it says "right or acceptable". "Precision" of a None answer is not a standard term.
*Question:* keep, or use the docs' words?

**B10. Home page: "It also costs more, takes longer…"** The Search tests page has no cost or
latency figure for the models. Your call.

**B11. Agent server sizing page.** Its figures (Intel i9, model medians for
`claude-haiku-4-5` / `gemini-3.6-flash` / `gpt-6-luna`, "widening the pool from 20 to 200
gained nothing", `/health` passing 0.01 s when saturated) are not in
`content/agent_server_capacity_test.md`, which is the only source for load figures. That file
says `/health` stayed at 3 to 4 ms at every level, which contradicts the 0.01 s threshold.
*Question:* is there a second test file to add to content/, or should the page keep only the
figures in the test file?

**B12. How the platform scales:** "probably hundreds of users" is not in the test file (the test
had 30 users). The page also omits that the test raised the API connection pool above its
default of 20; a customer who repeats the test with defaults will not reach the figures.
*Suggested:* use the file's own line, "Plan for about 24 agent runs per second on each agent
server", and add the pool sentence.

**B13. Tactet agents page:** "one can be confident that an agent will perform the same way in
production as it did in development." An agent with an `llm` command does not give the same
output twice. Related, LangChain page: "an agent takes the same path through its commands on
every run, except where an `llm` step chooses…" (the path also depends on `if`, `for`, `while`).
*Suggested:* "The steps an agent takes in production are the steps that were validated in
development." / "the paths an agent can take are fixed in its code".

**B14. Tactet agents page:** "The main difference is that the code of a Tactet agent is not
generated by an LLM at run time." A hand-written skill is not generated at run time either.
*Suggested:* "…the steps of a Tactet agent are not decided by an LLM at run time."

**B15. Billing page:** "Tactet will bill through Stripe… invoices in the first week of each
month." Promises about a paid service that does not exist yet. Keep?

**B16. Languages:** "Descriptions and requests may be in most major languages, and they do not
need to be in the same one." The published test covers requests in five languages against an
English catalog only, with the same agent returned 84.0% of the time.

### C. Behavior where the docs and the code disagree, and I cannot tell which is intended

**C1. `ask`: "A `default` only fills the form."** In the code, an input that has no value when
the command finishes gets its default in the result, not `None` (`tactet/commands/ask.py:166`).
Your language note of 2026-12-30 agrees with the docs.
*Question:* docs fix, or agent server bug?

**C2. `parallel`, Error handling page:** "A stop, an LLM cost limit or an `ask` in any branch
takes precedence over the failures of the others." In the code, when one branch asks and
another fails, the command fails and nothing is asked (`tactet/commands/parallel.py:84-87`).
*Question:* same.

**C3. `for` without `loopVar`** passes validation and then fails at run time as an unexpected
error (`tactet/commands/forv.py:73`). The generated table shows `loopVar` as optional.
*Suggested:* the model should require it; until then the page could say "Give at least one loop
variable."

**C4. End-to-end encryption with an empty `keys` list** saves, and then every encryption fails
with "No encryption key defined". A product gap, not a docs error.

**C5. Account limits: "A search request can be up to 10,000 characters, and all of it is
kept."** The agent server accepts 10,000 characters and sends only the first 1,000 to search.
*Suggested:* "A search request can be up to 10,000 characters. Search uses the first 200
characters to find the agent."

**C6. Account limits lists seven monthly allowances; the seed file has an eighth, `state`.**
*Question:* is it enforced? The page says it lists every limit.

**C7. Error handling page, "Functions. A function called again while it is still running"**
is listed among run-time errors. Validation now refuses every such agent, so the bullet
describes an error that cannot happen. I changed the two sentences that state the rule and left
this bullet. *Suggested:* remove it.

**C8. Describing an agent:** names two refusals when a description is submitted; the cloud
service has a third ("This agent description is too broad"). The page also says "the audit log
keeps the record" of a failed indexing; the two content refusals write no audit entry.

**C9. Indexing time:** Describing an agent says "can take a minute or more"; the REST API text
says "usually in about 15 seconds".

### D. Get started and first run (the first thing a new user does)

**D1. Agent development page: two figures use `sys.userEmail`**, one of them labeled "A complete
agent". `sys.userEmail` is off until a development lead enables it, so both fail validation on a
new account.
*Suggested:* one sentence under the figure, or use `sys.request` only.

**D2. Docs "Your first agent":** one of its three example prompts is "A tool-calling agent that
fetches a customer's orders from our orders API", with no step that creates an API profile. A
new account has none. The site's Get started page has the step.
*Suggested:* drop that example, or add the step.

**D3. GitHub links.** The site links to `github.com/tactet-ai/agent-server` and
`github.com/tactet-ai/ui` (and the UI's LICENSE on `main`). All three answered 200 today. The
local clones still point to other remotes (`ramvenkat11/s2oclient`, `ramvenkat11/ui1`), which
is fine, but please confirm that `git clone` works without signing in.

**D4. License text: two effective dates for Version 1.0.** `search2o/LICENSE.md` says November
22, 2026; the site's license page says December 5, 2026. The docs say the license text is the
LICENSE.md file in the repository.

**D5. The sign-up checkbox** says "I accept the Terms of Service and the Privacy Policy". The
license says it "is presented for your acceptance when you request or are issued a License
Key", and the form issues the key. The checkbox does not name the license. Intended?

**D6. `support@tactet.com`** appears once, in the sign-up script, for a lost license key. No
other page uses that address (info@, billing@ and yours are used). Is it a working mailbox?

**D7. Windows:** the docs "Running the server" page gives only the macOS/Linux form of the run
command; the site page gives PowerShell too.

**D8. Node.js:** "22.18 or newer" on two pages. The UI package excludes Node 23
(`^22.18.0 || >=24.0.0`). Minor.

**D9. Build your own UI page:** the streamed-run example uses `BASE`, which the snippet neither
defines nor imports, and the first example imports from `./orval/tactet` while the page tells
the reader to generate into `src/api/`. A reader who copies them gets compile errors.
*Suggested:* export `BASE` from the fetcher example and import it; use `./api/tactet` in both.
I did not change code examples without being able to compile them.

**D10. Skill page:** the test commands work only from a checkout of the repository, not after
the copy step above them. The page also omits the two install routes in the skill's README
(`/plugin marketplace add tactet-ai/tactet-skill`, and `npx skills add`).

**D11. Build with AI demo:** your note of 2026-12-30 says the order-status example is refused
until the demo passes every kind of profile. The demo's source now does; I could not tell
whether that build is deployed. Please click the example once on the live page.

### E. Other products (I did not check these on the web)

**E1. LangChain comparison:** "checked against LangChain's own pages on October 3, 2026". Three
months old. Statements at risk: Fleet "a user chooses the agent by name"; "Agents sharing a
conversation is not something its documentation describes"; "LangSmith's Agent Server exposes
each deployed agent as an MCP tool"; Deep Agents in TypeScript.

**E2. Skill pages:** "Its API allows 20 skills per request", "As of October 2026, Anthropic
recommends…", "Claude Code's bundled `/claude-api prompt-audit`", "Pages opened on October 3
and 4, 2026". Why search page: "Claude Code cuts each description at 1,536 characters", "a
search returns five tools".
*Suggested:* reopen the linked pages and move the dates before a customer review. All the links
still respond.

**E3. Single sign-on, Microsoft Entra ID note.** With the default "require a verified email",
a sign-in is refused unless the token carries `email_verified: true`. As far as I know, Entra
does not send that claim by default. *Question:* has SSO been tested against Entra with the
defaults?

**E4. LLM vendors:** "Any endpoint that speaks the OpenAI… protocol needs only a profile." The
`openai` adapter speaks the Responses API only; many "OpenAI-compatible" endpoints offer only
Chat Completions. The LLM adapters page says "Responses API"; the other two pages should too.
Also "The prices on a vendor profile are the list prices when the account was created": they
are the prices in the seed file on the day it was last edited.

**E5. `orval.dev`** refuses automated checks (403). Open it once in a browser.

### F. Consistency and wording

**F1. The same example is worded two ways.** Home page: "Book my trip to Tuesday's meeting…";
Conversations page and the home page's md copy: "Book my trip for Tuesday's meeting…". Home and
Focused agents: "Now get me reimbursed"; Conversations: "Now get it paid back."
*Question:* which wording?

**F2. Agent development page, profile card:** "Pool: 8 connections, 10 s timeout". A profile
only names a pool; the size and timeout belong to the pool, which development leads set.
*Suggested:* "Pool: default".

**F3. Agent development page:** "`memory` indexes long-term memories in a vector database".
"Vector database" names a cloud internal. The memory docs also say "the cutoff is fixed" for
memory search. The rule against cutoffs was about agent search; does it cover memory?

**F4. Search page (site), two hard sentences.** "To avoid that cost, an agent harness chooses
from a subset that it finds by keyword search. Tactet solves this problem with search." and "It
is important to distinguish the prompts written to Build with AI to write an agent from the
description written for search."
*Suggested for the second:* "The prompts you give Build with AI and the description you write
for search are different things."

**F5. Controlled runtime page:** "Each arithmetic operator can be allowed, refused, or
replaced". The ten operators include `<<`, `>>` and `@`. *Suggested:* "Each binary operator".

**F6. Why search docs page:** heading "Why keyword search does not work"; the body says "can
miss". *Suggested:* "Where keyword search falls short". How matching works: "A wrong agent does
not run." *Suggested:* "Nothing runs."

**F7. `sys.secret.NAME` and `sys.secret['NAME']`** are both used. Both work. Pick one, or say
once that both do.

**F8. "Agent code" and "definition"** are both used for the same thing on the Trace and
validation, Controlled execution and System variables pages.

**F9. Skill overview page** says "Claude" throughout ("What stays with Claude"), while the rest
of the section says "any agent harness". The What Tactet provides page scopes this in its first
line; the overview does not.

**F10. Chat integrations:** the bot contract in the AI prompts page lists `agentName` but not
`agentTitle`, which the REST page says to show to the user. Integration tokens: "A password
reset no longer applies" is true only when password sign-in is off. Three pages link to the
support page for problems; the overview gives `info@tactet.com` and the UI's message icon,
which needs a developer.

**F11. REST pages:** an integration token is refused on five calls (password change, sign-out,
and creating, listing, revoking or approving tokens); no REST page says so. The "failed call"
example on the overview uses a message that `execAgent` returns with status 200. The streaming
page says `progress` lines come from `progress` commands; the server also sends one when a run
fails or times out.

**F12. Docs tables show internal class names** as types: `AskInputDefinitionModel`,
`FunctionArgDefinitionModel`, `PromptText`, `OperatorMappingModel`, `ConnectionPoolModel`,
`UserMessage`, `SafeJsonValue`. *Suggested:* print plain words; that is a change to
`gen/build.py` in this project. The Compile rules page also never shows the ten operator keys
that the API takes.

**F13. Mock-up figures of the UI** (reports and admin pages) draw a menu with "Secrets &
encryption", which the UI no longer has. I fixed the text mentions and left the drawings.

**F14. Two pairs of docs pages share a browser title:** "Search — Tactet docs" (the Search
section and the REST search page) and "Authentication — Tactet docs".

**F15. Legal pages.** Meta descriptions read "Tactet Terms of Service for Tactet." and similar.
The privacy page's section 4 opens "Do not submit sensitive personal information through
documentation questions", which reads like the remainder of a deleted paragraph. The
Intellectual Property page names the patent number; I assume that page is the intended
exception to the rule.

**F16. Home page meta description** is about 800 characters (search engines show about 160) and
says twice that search finds the right agent among thousands.

**F17. The old name in page source,** not in visible text: the `s2o-theme` storage key, the
`data-s2o-demo` attributes, the `is-s2o` class on the Why page, and `window.SEARCH2O_CONFIG`.
Leave as identifiers, or rename?

**F18. Search tests page:** the catalogs are listed in three different orders in its three
tables. The zip's file names (`retail.json` is Supply chain, `heir.json` is Software company)
do not match the catalog names, and the mapping is only inside `tables.py`.

**F19. Docs examples that cannot be pasted and validated:** the "Dynamic strings in a var
command" block reads five variables that nothing sets, and the Commands index promises "an
example that runs as written". *Suggested:* "an example".

**F20. Chat integrations: "an agent that calls a model usually answers in about five
seconds".** You saw this line earlier today and left it. It is the only run-time figure left.

---

## 3. For other projects (the docs build copies this text from the code)

Agent server (`search2o`):
- `tactet/models/systemconfig.py:516`, vault hook description: "Called before an agent runs, for
  each secret the agent reads…". Wrong; see the hook fix above. It prints on the Hooks overview.
- `systemconfig.py:166`, database drivers: the list omits `mssql+aioodbc`, which the page's own
  prose and `pyproject.toml` include.
- `systemconfig.py:101,113`: "Whether command can add path to the base URL"; a missing period.
- `systemconfig.py:427`: "must not block it - asyncio.run, for example" reads as if
  `asyncio.run` were an example of not blocking.
- System variables enum text: "This needs to be used carefully."

Cloud service (`s2oserver`):
- `models/schemaobjects.py:259,266`, result codes: "Agent ended in a ask command"; "User
  cancelled the agent execution" (British spelling, and a closed connection also stops a run).
- `models/agentmodels.py:406`, `ask.profile`: "Without it, the user is always asked." Not true
  when no input is required.
- `models/agentmodels.py:302`, `llm.mcp`: gives only the `server.tool` form; `server` alone
  also works.

UI (`ui1`):
- `shared/uiTextDefaults.ts:347` still says "Secrets & encryption".
- The generated client says "OpenAPI spec version: 0.21.3"; the agent server is 0.22.0.

---

## 4. Checked and found correct

- Every internal link and anchor on all 165 pages. Every external link responds (one refuses
  automated checks). The sitemap lists exactly the pages that exist.
- Every search figure on the Search tests page, recomputed from the published zip: all three
  result tables and all 33 by-catalog rows. Every search figure on the home page and the Why
  search page matches it.
- No page mentions reranking, a vendor, a score, a threshold, a strictness setting or an
  internal timeout for search.
- No "Search2o", "premier", "Draft with AI", "coming soon" or old agent syntax in visible text.
  No British spelling outside a proper name. No notes-to-self in any page.
- Get started: package name, command, Python 3.12, port 9020, default host, flags, license
  variable, `/ui`, `/docs`, `/redoc`, `/openapi.json`.
- The 20 commands; the six namespaces and their members; reserved names; every row of the
  "what the cloud service refuses" table; `result.exc` scope; command defaults and limits.
- Every REST endpoint, method, field name, stream line type and result code; the role needed
  for every call; every default user message, character for character; session and token
  defaults; account limits against the seed file.
- Encryption: AES-GCM, key sizes, key rotation, license grace period, masking.
- Pricing page against the licensing docs. Roles on the Controlled runtime page against the
  docs. The eight seeded LLM profiles and the six adapters.
- The md copies of the site pages match the pages.

Not checked: the legal pages clause by clause; the Slack and Teams setup steps (there is no bot
code to check them against); anything on other vendors' websites; the live database; the demo
as deployed.
