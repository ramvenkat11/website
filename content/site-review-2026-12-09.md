# Site review, 2026-12-09

A full pass over the 16 web pages (`html/*.html`) and the 150 docs pages (`docsrc/**`). Nothing was changed.

**Status, 2026-12-09:** the 27 items marked "Yes" are fixed (A1, A3, A4, A5, A6, A7, A9, A10, A11, B4, B5, B6, B8, B12, B14, B17, B18, B19, C1, C2, C3, C4, C6, D5, D6, D7, D10). A10 was done differently, on Ram's instruction: Jev and TypeSafe are now named only on Data privacy, as "our current reranking service"; every other page says "reranking". The eight items marked "Yes, after a check" were then checked against the code: B9, B10, B11, B13, B15 and B16 are fixed; B7 and D3 needed no change, because the pages are right (the agent server encrypts the state in both key modes, and search does use the first 200 characters). Ram then answered the "Needs Ram" items: B2 stays (home is right); B3 became a terminology rule (agent code is the versioned part; agent meta, that is title, limits, prompts and const, is kept outside the code and is still part of the agent's definition), applied to Structure, Prompts, Const, Drafts, Publishing, How it fits together and the Agent development web page; D11 count dropped; D1 single sign-on is available to every account (fixed on Single sign-on and Account limits); D2 Agent server sizing now uses the 80 runs figure; D4 both statements removed; D8 and D9 are right (model names match the product code); A8 stays; C5 links to Reports; D12 and D13: the Search web page was rewritten with a reranking section. Still open: A2 (home figure "shared or dedicated"), B1 (Google Chat), and the home line "Profiles and prompts live outside the agent".

Each item says whether Claude can fix it alone:

- **Yes**: the right answer is already settled; the fix is given.
- **Yes, after a check**: Claude can find the right answer by reading the code of the agent server, the cloud service or the UI (reading only), then fix the docs.
- **Needs Ram**: a decision, a fact only Ram knows, or a line on the hand-written home page.

Line numbers are those of the files on 2026-12-09.

## Clean

- 171 pages; no broken links or anchors; no comments; sitemap complete; API address correct.
- No "Search2o" and no "Why search?" in visible text.
- Every search figure on every page matches the Search quality tables.
- Reranking is described the same way wherever it appears: an option, off by default.
- No page says descriptions are encrypted. No agent server version is named.
- The md copies in `content/pages` match their web pages.

## A. Outdated after this week's decisions

| # | Where | What it says | Fix | Claude alone? |
|---|---|---|---|---|
| A1 | `html/pricing.html:88` and aria-label `:64` | Figure label "Shared or dedicated" | "Shared. Dedicated: planned", to agree with "will be offered in the future" on the same page | Yes |
| A2 | `html/index.html:262` and aria-label `:231` | Architecture figure: "shared or dedicated" | Same as A1 | Needs Ram (home page) |
| A3 | `docsrc/introduction/parts-of-the-system.html:4, 42, 56` | "The cloud service is shared or dedicated." | "The cloud service is shared. A dedicated cloud service will be offered in the future." | Yes |
| A4 | `docsrc/introduction/what-is-tactet.html:17` | "can be shared or dedicated" | Same as A3 | Yes |
| A5 | `docsrc/agent-execution/conversation-state.html:17` | "An organization that must keep conversation data in its own environment uses a dedicated cloud service." | "…will be able to use a dedicated cloud service, which will be offered in the future." | Yes |
| A6 | `html/runtime.html:143`, `docsrc/runtime/controlled-execution.html:29` | "search neither saves nor logs it" | "search neither saves nor logs the unencrypted request" | Yes |
| A7 | `docsrc/skill-integration/what-tactet-provides.html:21, 73` | "with no model call", "search chooses the agent with no model call" | Keep, and add once on the page: "Reranking, an option that is off by default, calls a separate model; see Search settings." | Yes |
| A8 | `docsrc/skill-integration/overview.html:12` | "search and other commands cost none" | Unchanged in substance (reranking is not billed as LLM cost to the user, as far as the docs say); add nothing unless Ram says reranking has a cost | Needs Ram |
| A9 | `docsrc/skill-integration/what-tactet-provides.html:84` | "The request text is sent in plain form to be matched, then stored encrypted." | Add: "With reranking on, it is also sent to the reranking model; see Data privacy." | Yes |
| A10 | `docsrc/search/search-quality.html:49` (also `content/pages/docs/search-quality.md`) | "a small decision model, Jev from typesafe.ai" | "a reranking model, Jev from TypeSafe", as on Search settings and Data privacy | Yes |
| A11 | `docsrc/rest-api/search.html:5`, `docsrc/search/how-matching-works.html:16` | Reranking "sends the request to another company" | "sends the request, and the titles and descriptions of the agents found, to another company" | Yes |

## B. Two pages contradict each other

### Web pages

| # | Where | The two statements | Fix | Claude alone? |
|---|---|---|---|---|
| B1 | `html/index.html:195, 231, 237` against `html/conversation.html:74` and `docsrc/chat-integrations/chat-applications.html:18` | Home: Slack and Microsoft Teams. Conversation and docs: Slack, Microsoft Teams and Google Chat. | Name Google Chat on the home page, or drop it from the others | Needs Ram (which is true; home page) |
| B2 | `html/index.html:106` against `html/development.html:78`, `html/demo-build.html:92` | Home: the AI writes an agent "based on your enterprise systems and allowlist". Development: "It never sees the organization's APIs and databases". | Home: "based on your profiles and allowlist" | Needs Ram (home page) |
| B3 | `html/index.html:297` against `html/development.html:257` | Home: "Profiles and prompts live outside the agent". Development: prompts are "kept with the agent, outside its definition". | Home: "outside the agent's definition" | Needs Ram (home page) |
| B4 | `html/harness.html:132, 250` against `html/harness.html:286` | "Search chooses it, without a model call" and "Search finds the agent, with no model call", against "The harness reads the titles and chooses the agent that fits". | `:132`: "Search finds it, without a model call, and the harness picks among at most three by title." Leave the table cell at `:250`. | Yes |
| B5 | `html/demo-agents.html:7` against `:9` | The meta description and the og:description differ. | Use the longer text for both | Yes |
| B6 | `html/404.html:66` | Link text "Getting started"; the menu and the page say "Get started". | "Get started" | Yes |
| B7 | `html/runtime.html:143` | "The conversation state is encrypted before it leaves the agent server" reads as end-to-end by default. | Check against `docsrc/security/encryption.html`, then word it as that page does | Yes, after a check |
| B8 | `html/conversation.html:171` | "running agents covers the call above"; no call is shown above. | "covers the execAgent call" | Yes |

### Docs

| # | Where | The two statements | Fix | Claude alone? |
|---|---|---|---|---|
| B9 | `docsrc/agent-definition/functions.html:16` against `docsrc/agent-execution/error-handling.html:56` | An `onError` block sees "any variables the function set before the error", against "only the function's arguments, what the block itself sets, exc and result". | Make the wrong page match the product | Yes, after a check (agent server code) |
| B10 | `docsrc/system-management/audit-log.html:1` against `:14`, `docsrc/gui/account.html:1`, `docsrc/gui/index.html:4` | "Administrators read it in the UI", against "shown to developers and above". | Lead: "Developers and above read it in the UI or through the API." | Yes, after a check (UI code) |
| B11 | `docsrc/support-licensing/account-limits.html:13` against `docsrc/chat-integrations/integration-tokens.html:7` | "These tokens do not expire", against a default of 365 days. | Account limits: "The integration tokens that each user can create." (drop the reason) | Yes, after a check (cloud service code) |
| B12 | `docsrc/chat-integrations/ai-prompts.html:133`, `docsrc/chat-integrations/running-an-agent.html:27` against `docsrc/chat-integrations/chat-applications.html:8` | The prompt maps "password to plain text" in Slack; Chat applications says never collect a password in a Slack form. | Prompt: for a password input in Slack, send the user to the UI | Yes |
| B13 | `docsrc/runtime/allowlist.html:4`, `docsrc/gui/guardrails.html:13` against `docsrc/runtime/runtime-limits.html:16`, `docsrc/runtime/compile-rules.html:20` | Definition length listed under runtime limits, against "is a compile rule". | Remove it from the two runtime-limit sentences; name it under Compile rules in `gui/guardrails.html` | Yes, after a check (UI code) |
| B14 | `docsrc/hooks/overview.html:5` against `docsrc/runtime/overview.html:26`, `docsrc/system-management/agent-servers.html:29` | "Every other configuration part reaches a running agent server before its next run; this one does not", though agent server settings also need a restart. | "Like the agent server settings, hooks need a restart." | Yes |
| B15 | `docsrc/agent-definition/structure.html:23` against `docsrc/development/publishing.html:4`, `docsrc/development/drafts.html:5-7` | Agent meta with the tag, and without it. | One list on all three pages | Yes, after a check (cloud service code) |
| B16 | `docsrc/hooks/index.html:1` against `docsrc/hooks/overview.html:1, 8` | "a secret, an encryption key or the state of a conversation"; no page documents a conversation-state hook. | Remove "or the state of a conversation", or document the hook | Yes, after a check (agent server code) |
| B17 | `docsrc/rest-api/conversations.html:13` against `docsrc/security/data-privacy.html:19` | "The title is the first request until renamed", against "The first 200 characters become the conversation title". | "The title is the first 200 characters of the first request, until renamed." | Yes |
| B18 | `docsrc/search/search-settings.html:28` against `docsrc/introduction/how-it-fits-together.html:27`, `docsrc/getting-started/running-the-server.html:32` | A `uiConfig` change takes effect on restart and reload, against "A change is live on the next run on every agent server". | Add the exception to the two general sentences | Yes |
| B19 | `docsrc/agent-execution/building-on-each-other.html:15` against `docsrc/gui/search.html:7` | One fixed follow-up behavior, against "the follow-up behavior setting decides". | Building on each other: say this is the default and link to Search settings | Yes |

## C. Link texts and references that are out of date

| # | Where | What it says | Fix | Claude alone? |
|---|---|---|---|---|
| C1 | `docsrc/rest-api/writing-an-orchestrator.html:5`, `docsrc/agent-execution/building-on-each-other.html:16` | Link text "Finding and running an agent" | "What the skill does" (the page's title) | Yes |
| C2 | `docsrc/getting-started/license-key.html:14` | "See License rotation" | "License key rotation" | Yes |
| C3 | `docsrc/introduction/how-it-fits-together.html:27` | "See Agent runtime" for a page titled "Runtime sync" | "Runtime sync" | Yes |
| C4 | `docsrc/search/search-quality.html:89` (and md) | "as the last column of the previous table shows"; the previous table is now a different one | "as the last column of the Test results table shows" | Yes |
| C5 | `docsrc/skill-integration/what-tactet-provides.html:63` | "Tactet records every run" links to Tactet agents, which does not cover run records | Link to the Reports section | Needs Ram (which page) |
| C6 | `docsrc/support-licensing/index.html:1` | The section lead does not mention Account limits | Add it | Yes |

## D. Doubtful: a fact has to be confirmed

| # | Where | The doubt | Claude alone? |
|---|---|---|---|
| D1 | `docsrc/system-management/single-sign-on.html:3` against `docsrc/system-management/authentication.html:3, 16` | Single sign-on is "available on the paid service" (expected in early 2027), yet the other page reads as available to every account now. | Needs Ram |
| D2 | `html/index.html:228`, `docsrc/introduction/how-the-platform-scales.html` against `docsrc/system-management/agent-server-sizing.html:13-14` | "Up to 80 simultaneous agent runs" against "about 25 at the same time" for computing agents and "100 to 150" for agents that call a remote LLM. Both may be right, but no page relates them. | Needs Ram |
| D3 | `docsrc/support-licensing/account-limits.html:76` | "Search uses the first 200 characters to find the agent." The only other 200-character rule is the conversation title. | Yes, after a check (cloud service code) |
| D4 | `docsrc/search/search-quality.html:169, 191` | "refuses 68% to 90% of unrelated requests, against 98% in English", and "refuses almost none of the requests about something else entirely": no table on the page shows a test of unrelated requests. | Needs Ram (the data is in the search tests) |
| D5 | `docsrc/comparisons/langchain.html:1, 13, 35, 58` | "many small agents", "one verb, one or two systems", against Tactet agents: "Focused does not mean small." | Yes: replace "small" with "focused" and drop "one or two systems" |
| D6 | `docsrc/comparisons/langchain.html:29` | "Every published agent carries a plain-language description"; a description is a separate step. | Yes: "Every described agent…" |
| D7 | `docsrc/security/index.html:1` | "encryption protects what leaves your organization", though definitions, titles and descriptions leave in plain form. | Yes: "protects the requests, conversations and memories that leave your organization" |
| D8 | `docsrc/support-licensing/billing.html:7` | billing@tactet.com: does the address exist? | Needs Ram |
| D9 | `html/development.html:300`, `docsrc/system-management/agent-server-sizing.html:20-21` | Model names `gpt-6-luna` and `gemini-3.6-flash` are not verified. | Needs Ram |
| D10 | `docsrc/chat-integrations/ai-prompts.html:45` | The prompt lists only `request` for search and tells the assistant not to invent fields; `tag`, `rerank` and `maxResults` are missing. | Yes |
| D11 | `html/index.html:162` | aria-label says "a field of fifty agent names"; the figure lists 51 with Payslips. | Needs Ram (home page) |
| D12 | `html/index.html:170` and `html/search.html` | The home figure shows "Top-1 with reranking"; the Search web page never mentions reranking. | Needs Ram (whether the Search page gets a line) |
| D13 | `html/search.html` | "a developer writes each title to tell the agent apart from similar agents": no mention that reranking makes the title matter less. | Needs Ram (same decision as D12) |

## Counts

- **Claude can fix alone:** A1, A3, A4, A5, A6, A7, A9, A10, A11, B4, B5, B6, B8, B12, B14, B17, B18, B19, C1, C2, C3, C4, C6, D5, D6, D7, D10 (27 items).
- **Claude can fix after reading the code of another project (no edits there):** B7, B9, B10, B11, B13, B15, B16, D3 (8 items).
- **Needs Ram:** A2, A8, B1, B2, B3, C5, D1, D2, D4, D8, D9, D11, D12, D13 (14 items). Of these, A2, B1, B2, B3 and D11 are home page lines with a ready fix.

## Not on the site, noticed on the way

- The agent server's search model defaults `rerank` to true (`search2o/tactet/api/exec.py`), while the docs say reranking is off by default. This belongs to the agent server project.
- `html/images/og13.png` and `og14.png` are no longer referenced by any page.
- `content/pages` still holds four `.txt` copies (development, focused-agents, runtime, search) that the md files replaced.
- `html/styles/styles.css` keeps the unused rules `.why-fit`, `.why-try`, `.why-go` and `.why-not` (the last is still used once on Why Tactet).
