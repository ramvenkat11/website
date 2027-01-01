# Site review, second pass (2026-12-31)

Everything answered is applied. One item is open. Nothing is deployed.

## 1. Open

Search page example: done ("Get me to Tuesday's meeting in New York", from your verified list).

Parked with you: the Get started page (the examples with Build with AI, the server URL, the
Windows copy step).

## 2. Applied from your answers

- Runtime page: "Agents share information only through the conversation and the user's long-term
  memory."; "The agent code shows which secrets an agent uses"; "Credentials to enterprise systems
  are never sent to the cloud service." (also on the docs page Controlled execution).
- Demo agent sources: refreshed from s2oserver `docs/demo` with `scripts/refresh-demo-agents.sh`.
  400 files updated, none removed. No file uses a dot label now; the shortest description is 102
  characters.
- Home figure: the Browser tile reads "Developers · Users"; its aria-label is updated.
- Development page: "the draft, the name, scope and documentation of each of the agent's prompts
  (not their text)".
- Docs: profile "documentation" in place of "notes" (Build with AI, Trace and validation).
- REST API Authentication: paragraph on `ssoStart` and `ssoFinish`.
- Data privacy: error reports, "to maintain and improve the product".
- Trace masking, `for`, `parallel`: as in your note.
- Trace demo page: "Secrets and typed passwords, masked".

## 3. Small things I settled

Done: skill integration lead ("Search finds the published agent for a request"); How matching
works caption (title and description); Account limits ("Normal use does not reach them."); License
page names the skill's MIT license; "macOS / Linux" titles on the shell blocks of Installing the
skill; `updateTag` row on Publishing; `loopVar` sentence on the for page; the stored dark theme is
now applied on every site page.

Left as they are: how a token reaches a bot (Conversation page); "even at temperature 0"; "run
your own tests"; info@tactet.com; "about ten minutes" and the indexing time; `chooseMany` default;
`conv.` variables in prompts; Build with AI prompts on Data privacy; memories after `onAgentEnd`
raises; the 401 event and the `lib` setting; report names in figures.

## 4. Fixed in this pass

Docs sources changed, then rebuilt. Checks after the last change: build 145 pages, 0 missing; 36
examples valid; link check 165 pages, 0 bad.

REST API, chat, UI, reports
- Build your own UI: the "Copy it" route now says to change the fetcher import (the copied file
  imports `../shared/orvalFetcher`); the sentence about a schema version in the file header is
  gone (the UI no longer writes it); the stream example now handles a response that is not a
  stream; an expired session is described as the `mustLogin` result code, not status 401.
- Bot contract (AI prompts): "ERRORS" now says a failed `execAgent` run is HTTP 200 with a
  `resultCode`; the two `unknownConversation` rules are one rule.
- Reports: `unknownConversation` row says it is never recorded. Errors figures show
  `errorInAgent` and the path `main.commands.api` for a failed API call (they showed `callFailed`
  and `main.api.orders`). The menu in every report figure now matches the UI: lower-case group
  names, Hooks and Groups added, Search and Prompt removed.
- Authentication: "Agent runs by a service account appear under the service account in the User
  usage report."
- Running agents: `convid` is null when the run failed; the trace of a validation run comes only
  with `stream` true.
- Conversations: the title is the first request "cut to at most 200 characters".
- Overview: sign-in settings need an administrator; other 4xx statuses (404, 409, 429) named.

Introduction, getting started, licensing, skill
- Registering and downloading: Windows PowerShell does not accept `&&`; the sentence now gives the
  three commands.
- Figures: aria-labels say "agent editor" (was "code editor") and "reports the run to the cloud
  service, learns the time of the latest change".
- License page: the sentence "The UI is also installed together with the agent server." removed
  (said twice).
- Account limits: "A search request is 8 to 10,000 characters."
- What is Tactet: "Administrators manage users and single sign-on" (the account belongs to the
  owner).
- Installing the skill: placeholders are `your-integration-token` (`<the integration token>` is a
  redirection in bash).

Agent language
- Error handling: a hook's refusal in a parallel branch takes precedence over everything and the
  other failures are not traced; the path example is `main.commands.var.total`; a hook refusal
  inside a tool function is handled by the `onError` of the `llm` command that offered the
  function.
- Prompts: example reads `sys.inputs.city`, not `sys.userEmail` (off by default).
- Namespaces: "written in the agent code".
- Syntax: "Comments are kept in the agent code and are removed only from the compiled form that
  runs." (it said validation strips them).
- ask page and the Development site page: the example profile is `openai_mini` (no account has a
  profile named `fast`). The figure's aria-label on the Development page was updated to match.

Hooks, runtime, LLM
- LLM and API call hooks: the tool-call exception corrected as above; `beforeLlmCall` is not
  called again for a retry; `afterLlmCall` is not called when the call fails.
- Lifecycle: the three run hooks are called for every run, validation runs included;
  `onAgentError` is called for a failure, a timeout or a stop.
- Adapters and validators: no "boxes"; the Hooks page has one field for each kind of profile.
- "Secrets vault" label; "Development leads enter the hooks and the adapters".
- Compile rules lead: rules applied "when a draft is validated" (it also said "or published").
- Runtime limits: "so that the agent's time limit can be checked".
- LLM adapters: "one each for …" (it read as three adapters per endpoint); "each is one file".
- Trace and validation: "the next run sends the saved validation request in a new conversation".

Search, security, access
- Data privacy: "its output, a conversation variable or a memory" (now the same as the Runtime
  page); execution records list "the user"; "Up to the first 200 characters".
- License rotation lead: "A new rotation cannot start while the old key of a previous rotation is
  still valid."
- Secret vault: example title says "An LLM profile header".
- Tags: "unless the UI is set to one tag; see Search settings".
- Audit log: "Administrators see these entries." on the sign-ins bullet.
- Users and roles figure: "Owner" (was "Account owner").
- `content/pages/runtime.md`: "See Users and roles." added to match the page.

Confirmed and left as they are
- Every figure on the Search tests page was recomputed from the test data: no difference. The zip
  is identical to the test folder. Every other page that quotes a search figure agrees.
- No public page mentions reranking, a search vendor, a score, a threshold, a cutoff, a strictness
  setting or a search timeout.
- Outside sources checked: 20 skills per API request; `/claude-api prompt-audit`; the post about
  Sonnet 3.7 and 4.5. The "1% of the context window" sentence was not found word for word.

## 5. For other projects (I did not change them)

Agent server (search2o)
- Three trace lines are not masked: the preview of a prompt's system and user text
  (`commands/llm.py:169`), the SQL text of a `db` command (`commands/db.py:36`), the URL of an MCP
  server (`mcpclient/mcp.py:43`). The docs promise that secret values are masked in traces.
- D13 and D14 above, if you treat them as bugs.

Shared models (field descriptions that feed the generated tables)
- `ask`: `inputs` and `required` say an input with no value "holds None"; it holds its default.
- `end` and `fail`: Default cells "Agent succeeded" / "Agent failed" can never apply.
- `output`: "An agent that answers a request must set its output." Nothing enforces it.
- `agentMaxLength`: "an agent definition" should be "the agent code".
- `poolKey`: example `{ sys.userEmail }` reads a variable that is off by default.
- `secretsUsed`: `sys.secret['NAME']` should be the dot form.
- Hooks settings: "it is an ordinary error that onError can handle" (see the hooks fix above).
- Result code comments: "Recorded by the cloud.", "max agent runtime setting", "(Not included in
  error report)".
- Type names: `profile` and `prompt` are "string" on the llm page and "profile name" / "name" on
  the ask page; `PromptText` is shown on the prompts page.

UI (ui1)
- The Orval header no longer names the schema version.
