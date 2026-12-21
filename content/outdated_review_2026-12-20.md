# Outdated information review, 2026-12-20: open questions

Every web page and every docs page was compared with the code in search2o (agent server), s2oserver (cloud service), ui1 (UI) and search2o-skill. What the code plainly contradicted was fixed. This file lists what was not clear enough to fix. Answer by number.

Paths: docs are under `docsrc/`, web pages under `html/`. Code: A = `search2o/tactet/`, S = `s2oserver/`, U = `ui1/src/`.

## 1. Search

1. **"Search matches on the description alone."** (`search/describing-an-agent.html`, `getting-started/your-first-agent.html`.) In the code the title also takes part: it is indexed, it has a weight when candidates are ordered (`rankTitleWeight`, S `maintenance/update_offline.py:512`), and the final pick reads "title: description" (S `search.py:77`). Keep the sentence, drop it, or reword it?
2. **Indexing time.** Docs say "15 to 30 seconds" (`introduction/how-it-fits-together.html`, `search/describing-an-agent.html`). The code and API text say "about 15 seconds". The UI says "can take a minute or more". Which figure?
3. **"Search uses the first 1,000 characters to find the agent."** (`support-licensing/account-limits.html:76`.) The agent server sends the first 1,000 characters; the cloud matches on the first 200 and the final pick reads all 1,000. Keep "1,000", or say "the opening of the request"?

## 2. Skill and harness

4. **"Two calls."** The skill docs say "one skill and two calls", and that the cost on Claude's side is "fixed" (`skill-integration/overview.html`, `what-tactet-provides.html`). One request can now take up to six searches before the run. Change to "two kinds of call"? Qualify "fixed"?
5. **"The description must be adapted to your organization."** (`skill-integration/what-tactet-provides.html:85`, `installing-the-skill.html:48`, which also says "Edit its examples".) The shipped skill description has no examples and is written for any company; its README says to add words only if requests go elsewhere. Which is right?
6. **Parts of one request.** `html/conversation.html` says the harness sends each part "in the same conversation". The skill runs independent parts in parallel, each in a conversation of its own. Reword?
7. **"A conversation runs one agent at a time."** (`rest-api/running-agents.html:95`, `rest-api/writing-an-orchestrator.html:39`.) The agent server does not refuse a second run in the same conversation. Reword as a rule for the client?

## 3. The ask command and conversations

8. **"Without profile, the command makes no LLM call and always asks the user."** (`commands/ask.html:11`.) An ask whose inputs are all not required never pauses. Reword to "asks the user for every input, when at least one is required"?
9. **"An input that is not required and is left empty is not asked for again."** (`commands/ask.html:58`.) If a required input is still empty, the next pause shows the optional one again. Is the sentence meant in the narrow sense?
10. **The answering rule** (a non-empty request starts a new turn; otherwise the inputs are answers) is on the REST page only. Should `agent-execution/conversation-state.html` or `order-of-execution.html` state it too?
11. **"An agent can pause with ask, most often for approval before a critical action."** (`html/focused-agents.html:108`.) Now that ask also collects the values an agent needs, is "most often for approval" still the framing you want?
12. **Local variables at a pause.** I added to three docs pages that local variables must be JSON values when an agent pauses on ask (a set or tuple in a local fails the run; A `execution/savedstate.py`). Confirm this is intended behavior and not something to be fixed in the agent server.

## 4. Memory, output, errors

13. **Memory before an ask.** A `memory` store or delete that runs before an ask pause is never applied, even when the agent later completes (the lists are per run; the cloud applies them only on success). Intended? If so the docs should say it (`commands/memory.html:32`).
14. **"A memory is at most 2,000 characters."** A longer text is cut to 2,000 with a warning in the server log; the run does not fail. Say "cut to 2,000 characters"?
15. **Quoted user messages.** Many pages quote a default text ("Agent executed successfully without an output.", "This request took longer than this agent's time limit allows.", and others) as if fixed. They are now configurable. I added one general sentence to the REST overview. Add "by default" at each quote too?
16. **Result code `unexpected`.** `agent-execution/error-handling.html:77` says an unhandled error ends with `errorInAgent`. An unexpected Python exception inside a command ends with `unexpected`. Mention it?
17. **"A 404 or a 500 is a result for the next command to test."** (`error-handling.html:6`.) The agent sees the status code only when the response body is empty. Reword?
18. **The `end` line of a stream.** Docs list a last line `{"type": "end"}` (`rest-api/streaming.html:13,20`, `gui/building-a-ui-with-an-ai-assistant.html:125`). The agent server never writes it; the last line is the `agent` line (A `execution/streamiter.py:118`). Fix the docs, or is this a server bug?
19. **"runs as written".** `commands/index.html:8` says each page has an example that runs as written. Several examples read `result` or a local that the fragment never sets, which the compiler refuses. Soften the sentence, or make the examples complete?
20. **System text of a prompt.** `agent-definition/prompts.html:46` says it is evaluated "on every llm call". It is evaluated once per `llm` command, not on each model call in the tool loop. Change "call" to "command"?
21. **Variable names.** `commands/var.html:11` says a name is at least two characters. The schema accepts a one-letter `var` name (S `models/agentmodels.py:346`), while arguments and loop variables need two. Docs or code?
22. **convid null.** Two pages say `convid` "is not set to null". The code accepts null; only an empty string is rejected. Keep as advice?

## 5. Access, limits, security

23. **Single sign-on "is available to every account."** (`access-control/single-sign-on.html:3`, `authentication.html`.) The seed turns it off for both plans (`ssoAllowed` 0, S `maintenance/update_offline.py:377`); saving SSO settings is refused with "Single sign-on is not available on this account's plan. Contact us if you need it." What should the docs say?
24. **Email templates "can be edited."** (`access-control/authentication.html:13`.) A change is refused unless the account is marked trusted ("Email templates cannot be changed on this account yet, to avoid spam."). Say so?
25. **Conversation state allowance.** `account-limits.html:54` says saving and restoring both count, so the allowance is twice the run allowance. In code only the restore is counted. Which is right?
26. **Groups per account.** The code has a limit of 2,000 groups; the account limits page says it lists every limit and has no such row. Add it?
27. **"A change to a limit reaches every agent server within 15 minutes."** The 15 minutes is the cloud service's own refresh; agent servers do not hold the limits. Say "takes effect within 15 minutes"?
28. **Transient conversations** are kept 24 hours on every plan. `account-limits.html:38` and `security/data-privacy.html:12` give only 7 or 90 days. Mention it there?
29. **"Tactet keeps one key per account."** (`security/encryption.html:6`.) Each rotation issues a further key and all earlier keys stay usable. Is "one key per account" fine as a simplification?
30. **Secret in agent code message.** The docs quote "only a devlead or admin can use a secret directly in an agent." The code's message continues "Use a profile that is open to your group.", which contradicts "groups play no part" on the same docs page. Docs or code?
31. **Hooks changes.** `html/runtime.html:135` says every change "applies to every agent run that starts after it". A hooks change, and agent server settings such as `userMessage`, need a restart. Add the exception?
32. **"Development leads manage secrets, encryption and hooks."** (`html/runtime.html:131`.) Rotating the Tactet-managed key needs an administrator. Reword?
33. **OpenAI-compatible vendors.** Three docs pages say a vendor with an OpenAI-compatible API needs no code. The `openai` adapter speaks the Responses API only. Say "OpenAI Responses API"?
34. **PATCH.** Docs say only GET, POST, PUT and DELETE (matches the cloud schema). The agent server also implements PATCH, which the schema makes unreachable. Nothing to change unless PATCH is meant to be opened.

## 6. Build with AI, pricing, bots

35. **"The AI checks with sys.exists first."** (`development/build-with-ai.html:10`.) The authoring prompt in the seed tells the AI to use `hasattr`. Is the production prompt the same?
36. **Pricing.** `html/pricing.html` says "$40 per user per month". The billing code is built from a platform fee, a fee per developer seat (every role except user), storage and usage fees, all zero today. Per user, or per developer seat?
37. **Tokens for bots.** `html/conversation.html:118` says each user creates an integration token and gives it to the bot or the harness. The code also has a connect flow where the integration asks and the user approves in the UI. Mention it on the web page?
38. **Slack and Teams.** No bot code is in the four repositories, so the Slack and Teams instructions could not be checked.

## Small things left alone

- `development/publishing.html:67` says everything the Published page does is in the REST table; `/api/dev/updateAgentBudget` is not in that table.
- `access-control/users-and-roles.html`: `addUsers` has `sendEmail`; only an owner adds an owner; `updateRole` takes up to 25 users. Not stated.
- `support-licensing/support.html`: a help message must be 80 to 10,000 characters. Not stated.
- `support-licensing/billing.html`: `deleteAccount` needs `haveBackedUpData: true`, suspends at once and removes days later. Not stated.

## Found in other projects (not changed; they belong to those projects)

- **search2o:** `agent_executor.py:384` writes the literal "Agent executed successfully without an output." and does not read `userMessage.noOutput`, so replacing that text has no effect.
- **search2o:** `UserMessage` has 15 texts; the worklog says 16.
- **search2o README:** says "No email is sent at this step" and "Draft with AI"; the cloud sends a welcome email when one is configured, and the UI says "Build with AI".
- **search2o-skill:** SKILL.md, reference.md and README say a transient conversation is kept "about 7 days"; the cloud keeps it 24 hours.
- **s2oserver:** the seed `maintenance/data/configs/servers.json` still carries `searchBehavior` and `followupBehavior` under `uiConfig.search`; the UI reads only `tag`.
- **ui1:** the text `agent.tagLocked` says the tag is changed "from the Published agents list"; it is changed on the agent's page.

## Not checked by anyone

- Tables and figures that the docs generator builds from the models.
- Third-party claims (Anthropic, Claude Code, LangChain and others) and whether outside links resolve.
- Production values of cloud constants and prompts; only the seed files were read.
- "Search neither saves nor logs the unencrypted request", "search takes under a second", language coverage.
- Capacity and load figures (they come from the test file).
