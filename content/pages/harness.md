# Focused agents vs skills

> NOTE. Ram, 2026-12-21: the page html/harness.html was taken out of the menus and every link to it was removed. Ram, 2026-12-27: the file itself is deleted. This file keeps its text, and the last section, "How to recreate the page", lists everything else that the page had.

A business workflow reads or changes one or more enterprise systems and takes an action that a user understands: check an order, open a ticket, approve an expense. An agent harness, such as Claude Code, can carry out these workflows for a user. The usual way to give a harness a workflow is to write a skill or a subagent for it.

Tactet uses focused agents instead. Each workflow is an agent that runs on the organization’s agent server, and one skill, the Tactet skill, connects the harness to every published agent. It works in any harness that supports the Agent Skills standard. This page compares the two ways.

For an independent answer, ask Google AI Mode to read tactet.com and compare Tactet agents with skills.


## Two ways to give a harness a workflow

A skill for each workflow. The skill holds instructions that the model follows, or a script that the harness runs. Either way, the work reaches enterprise systems from each user’s machine, through MCP servers, command-line tools or direct API calls.

An agent for each workflow. A developer publishes the workflow once as a Tactet agent. Every harness reaches every agent through a single skill. The work reaches enterprise systems from the agent server.

[figure: two drawings side by side. Without Tactet: the harness on a user’s machine holds many skills and calls MCP servers, APIs and databases directly. With Tactet: the harness holds one skill and calls the agent server, which runs the agents and calls the APIs, databases and MCP servers.]


## Skill instructions, skill scripts and Tactet agents

A skill made of instructions is carried out by the model. The model writes each step, on every run, and each step and its result stay in the context.

Anthropic recommends a script for work that must be the same every time, because a script is more reliable and costs fewer tokens than code the model writes during the task. But a script in a skill is copied to every machine, and it runs there with that user’s access.

A Tactet agent is that script, kept in one place. It is validated before it is published, it is versioned, and it runs on the agent server.


## Subagents and Tactet agents

A subagent is the closest thing in a harness to a Tactet agent. In Claude Code, a [subagent] is a specialized assistant for one type of task. It runs in its own context window, with its own system prompt and its own set of tools, and it returns only a summary to the main conversation.

**What a subagent solves.** The steps and the intermediate results of the work stay out of the main context. A skill does not do this: its steps run in the main conversation.

**What stays the same as a skill.** A subagent is still a model that follows instructions, so the model decides the steps on every run. The harness model chooses a subagent by reading the descriptions of all of them, and those descriptions take up context. A subagent is a file that is installed with the harness: in a project, for a user, or through a plugin. It works with the tools and the permission rules of the user’s session, and it can be given a different model, but only a Claude model.

**A Tactet agent.** It also runs outside the harness context and returns only its result. Its steps are fixed and validated before it is published. Search finds it, and the harness runs it. It runs on the agent server, with credentials that stay there, and each of its LLM steps names its own model, from any vendor.

The sections below compare Tactet agents with skills. Each point applies to subagents as well, except where it concerns what fills the main context.

> NOTE, NOT ON THE PAGE. Link: subagent -> https://code.claude.com/docs/en/sub-agents (new tab). The facts about subagents are from that page, read 2026-12-07: own context window, own system prompt and tools, returns only a summary, chosen by description, descriptions take up context, stored in a project, for a user or in a plugin, inherits the session's permission rules, model can be a Claude alias or model ID.


## Accuracy at scale

High-quality search. There can be thousands of workflows, and a harness has two ways to choose among them. The model can read every description, but then it reads the whole list for every request, and the tokens and the seconds that this takes grow with the list. Or the harness can search the list first with keyword matching, such as regex or BM25, which matches words and not meaning. Tactet does neither. Its semantic search matches a request to an agent’s description by meaning. This is what lets a single Tactet skill replace a skill for each workflow. Tactet tests the search and publishes the results. The tests check search against frontier LLMs that receive all the descriptions every time.

## Cost

A small context. With a skill for each workflow, the harness context holds the skills, the tool definitions, the steps the model writes and every intermediate result. With Tactet, it holds the Tactet skill and each agent’s result.

Tokens only where the task needs them. In an agent, API calls, database calls and flow control use no LLM. Only an llm command spends tokens.

A model for each step. In a harness, a skill runs on the harness’s model. Claude Code can give a subagent a different model, but only a Claude model, and other harnesses may not have subagents. In an agent, each llm command names the best or the cheapest model for its task, from any vendor or one that the organization hosts.


## Security

Access is managed on the server. Not every user can have access to every enterprise system. With a skill for each workflow, each user’s machine needs a route and a credential for every system that the skills reach. Agent gateways were created to solve this: a gateway sits between the harnesses and the enterprise systems, handles the credentials, decides which user may call which tool, and records every call. Tactet takes the same place and also runs the agents. A user’s machine holds one revocable token for the agent server, and credentials for enterprise systems stay in a secret vault. Groups decide which agents each user can find and run.

Which systems are called is decided when an agent is published. In a harness, the model decides at run time what to call, within that user’s access. A harness with the Tactet skill can only run a published agent.

Every run is recorded. Tactet records who ran which agent, which version ran, how long it took, the result and the LLM cost. Session telemetry from a harness has to be collected separately.

## Stability

One skill to retest. A skill is a set of instructions for a model, and Anthropic advises retesting skills when the model changes. With Tactet, a single skill is due for a retest when the harness model changes. An agent’s own LLM steps stay on the models that its profiles name.

Publish once. A new or corrected agent is available to every user on the next request. Nothing is installed on a user’s machine.


## In summary

| What differs | A skill for each workflow | An agent for each workflow |
|---|---|---|
| Selection | The model picks from a list that grows with every skill | Search finds the agent |
| Tokens | Workflow generated again on every run | No tokens spent generating the workflow |
| Context | Context fills with steps and results | Context holds only the result |
| Model upgrades | Each workflow needs a retest when the model changes | Workflows do not change when the harness model changes |
| LLM choice | Every step runs on the harness model | Each step uses the cheapest model that fits, even one you host |
| Control | The model decides what runs on your enterprise systems | Agents do only what their authors fixed, within time and cost limits |
| Credentials | Credentials and scripts on every laptop | Credentials stay on the server |
| Access | Anyone with the skill can run it | Groups decide who can run each agent |
| Versions | A copy on every machine, at whatever version | Validated agents, one version for everyone |
| Run record | A record only if you collect session telemetry | Every run recorded, with its cost |

## Using Tactet from an agent harness

With the Tactet skill installed, a harness reaches every published agent. The harness keeps doing what it does well: it splits a request into parts, runs Tactet agents alongside its local skills, and combines the results.

For example: a Tactet agent returns inventory data as a CSV, and a local skill loads it into Excel and analyzes it, in one request.


## How the Tactet skill works

The Tactet skill makes two calls on the organization’s agent server. search takes the user’s request and returns the matching agent. execAgent runs that agent and returns its output. When no agent comes back, the harness rephrases the request and searches again, up to three searches for one request. If there is still no match, the harness says so and answers as it normally would.

Each user signs in with their own integration token, so every run appears under that user’s name.


## Where to read more

The Tactet skill is on GitHub. See Skill integration in the documentation for installing it and adapting it to your organization.


## How to recreate the page

> NOT PAGE TEXT. Written 2026-12-27, before html/harness.html was deleted.

**The exact page.** A full copy of the page as it was on 2026-12-27 is at `content/harness_before_removal_2026-12-27.html`. Copy it to `html/harness.html` to bring the page back. The same file is in git: `git show 4b44a929:html/harness.html`.

**Styles.** The page has no style block of its own. Its figures use the `.hn-` and `.hx-` rules and `.fa-cmp` and `.fa-sr` in `html/styles/styles.css`. No other page uses the `.hn-` and `.hx-` rules. If they are removed from the stylesheet, take them from git at the same commit.

**What to add when the page comes back.** A menu entry, the links to it from other pages, and a line in the sitemap. On 2026-12-27 no page linked to it. The home page once linked to the anchors `harness.html#accuracy`, `#cost`, `#security` and `#stability`.

**Head.**
- Title and og:title: "Focused agents vs skills — Tactet"
- Meta description and og:description: "Tactet agents compared with skills and subagents in an agent harness such as Claude Code. One skill, the Tactet skill, connects the harness to every published agent, and the work runs on the organization’s agent server."
- Canonical and og:url: https://tactet.com/harness.html
- og:image: https://tactet.com/images/og17.png
- Body class: `fw-page`

**Section anchors, in order.** two-ways, script, subagents, accuracy, cost, security, stability, summary, orchestrates, how.

**Links in the text.**
- the Tactet skill (introduction and "Where to read more") -> https://github.com/tactet-ai/tactet-skill
- Agent Skills -> https://agentskills.io
- Anthropic recommends -> https://platform.claude.com/docs/en/agents-and-tools/agent-skills/best-practices
- subagent -> https://code.claude.com/docs/en/sub-agents
- semantic search -> search.html
- publishes the results -> docs/search/search-quality.html
- llm -> docs/commands/llm.html
- any vendor -> docs/llm/vendors.html
- secret vault -> docs/security/secret-vault.html
- Groups -> docs/access-control/groups.html
- records -> docs/reports/index.html
- profiles -> docs/profiles/llm-profiles.html
- integration token -> docs/chat-integrations/integration-tokens.html
- Skill integration -> docs/skill-integration/index.html

**Figures.** There are eight, all drawn in HTML and inline SVG. Each is described here by its aria-label, with the labels that appear in it.
1. Two ways (section two-ways). "Two ways to give an agent harness a workflow. With a skill for each workflow, the agent harness on each user’s machine calls MCP servers, APIs and databases directly, and the machine holds a skill for each workflow, scripts and a credential for each system. With an agent for each workflow, the agent harness calls the agent server, which runs the agents and calls the APIs, databases and MCP servers, and the machine holds the Tactet skill and one token." Labels: User’s machine, Agent harness, Server machines, Agent server, APIs, Databases, MCP servers; "On each user’s machine" with "A skill for each workflow, Scripts, A credential for each system" on one side and "Tactet skill, One token" on the other.
2. Three ways to hold a workflow (section script). "Three ways to hold a workflow. Instructions in a skill: the model on each machine writes its own steps on every run. A script in a skill: the same script and a credential are copied to every machine. A Tactet agent: one validated script on the agent server, which every machine calls." The three paragraphs of that section sit under the headings "Instructions in a skill", "A script in a skill" and "A Tactet agent".
3. Choosing among thousands (section accuracy). "Three ways to choose among thousands of workflows. The model reads every description: cost and time grow with the list. Keyword search with regex or BM25: matches words, not meaning. Tactet semantic search: matches meaning. A search takes less than 1 second."
4. Context (section cost). "What the harness context holds. With a skill for each workflow: skills, tool definitions, the steps the model writes, intermediate results and the result. With Tactet: the Tactet skill and the result."
5. One request (section cost). "One request through Tactet, step by step. An api command, a db command and an if command use no LLM. One llm command uses a small model and another uses a self-hosted model." Rows: api, No LLM; db, No LLM; if, No LLM; llm, A small model; llm, A self-hosted model.
6. Where Tactet sits (section security). "Where Tactet sits. Users’ machines hold an agent harness, the Tactet skill and one revocable token. They call the agent server, which checks each user’s token, runs the published agents, holds the secret vault and records every run. The agent server calls the enterprise systems: APIs, databases and MCP servers."
7. Four steps (section orchestrates). "One request in four steps. The agent harness splits the request. A Tactet agent on the agent server returns inventory data as a CSV. A local skill on the user’s machine loads it into Excel and analyzes it. The agent harness combines the results into one answer."
8. The two calls (section how). "The two calls. The agent harness, with the Tactet skill, sends the user’s request to search on the agent server and receives the matching agent. It then sends that agent to execAgent and receives the agent’s output." Rows: search, the user’s request; The matching agent; execAgent, that agent; The agent’s output.
