# Focused agents

A Tactet agent is focused: it is built for one well‑defined task, the kind a user asks for in one sentence. Reporting the status of an invoice is a task. So is filing the expenses of a trip.

A developer defines the steps of the agent, and the agent is validated before it is published. A general‑purpose agent works differently: it works out its steps as it runs.


## Focused and general‑purpose agents

A general‑purpose agent accepts any request. An LLM plans the steps at run time, chooses among many tools, and repeats until it judges the work complete. An agent harness, such as Claude Code, is a general‑purpose agent. A focused agent performs one task. Where it uses an LLM, the LLM works within the steps the developer defined.

[figure: two panels side by side; on phones they stack]

[left panel]

**General‑purpose agent**
Accepts any request

[drawing: "Any request" above four steps joined by arrows: Plan, Pick a tool, Run it, Judge. A dashed arrow loops from the last step back to the first.]

Repeats until the LLM judges the work complete

- Steps: An LLM decides them at run time.
- Reach: Any tool it is given.
- Code: It may generate code and run it.
- End: When it judges the work complete.

[right panel, highlighted]

**Focused agent**
Performs one task

[drawing: "Invoice status" above four commands joined by arrows: api, llm, db, return. A solid line with two end marks runs under them.]

Runs the steps its developer defined

- Steps: A developer defines them before publishing.
- Reach: Only the APIs, databases and MCP servers in its definition.
- Code: It runs only compiled, validated steps.
- End: Within a time limit and an LLM cost limit.

[end of figure]

A focused agent can be thought of as a subagent in Claude Code, or as a skill that you write. The main difference is that an LLM does not generate the code of a Tactet agent at run time. The agent is compiled and validated before it is published. A focused agent does not call other agents, and it does not generate arbitrary code and run it.


## Focused agents and a harness

A harness suits open‑ended work, where nobody can write the steps in advance. A business workflow is different: it reads or changes enterprise systems, and it has to run the same way every time. The usual way to give a harness a workflow is to write a skill for it. With Tactet, each workflow is a focused agent on your agent server, and one skill, the Tactet skill, connects the harness to all of them.

| | Without Tactet | With Tactet |
|---|---|---|
| Selection | The model picks from a list that grows with every tool | Search finds the agent, with no model call |
| Tokens | Workflow generated again on every run | No tokens spent generating the workflow |
| Context | Context fills with steps and results | Context holds only the result |
| Model upgrades | Each workflow needs a retest when the model changes | Workflows do not change when the harness model changes |
| LLM choice | Every step runs on the harness model | Each step uses the cheapest model that fits, even one you host |
| Control | The model decides what runs on your enterprise systems | Agents do only what their authors fixed, within time and cost limits |
| Credentials | Credentials and scripts on every laptop | Credentials stay on the server |
| Versions | A copy on every machine, at whatever version | Validated agents, one version for everyone |
| Run record | A record only if you collect session telemetry | Every run recorded, with its cost |

The harness still orchestrates. It splits a request into parts, runs an agent for each part, and combines the results. Tactet agents also combine with local skills in one request. [Focused agents vs skills] has the full comparison.


## What counts as one task

A task is one outcome that a user would ask for in a single request. Three checks help to decide whether an agent is focused.

- A user can ask for it in one sentence.
- A developer can describe it in two to five sentences, including what the agent leaves to other agents.
- It can be given a time limit and an LLM cost limit.

Focused does not mean small. A focused agent can have many steps, call several systems, make several LLM calls, repeat steps in a loop, and pause to ask the user a question. An agent is focused because it has a single outcome, not because it has few steps.

**Vacation request.** Takes the dates from the request, checks the leave balance, files the request and reports the result.

**Invoice status.** Takes an invoice number and reports where the invoice stands in accounts payable.

**Expense filing for a trip.** Retrieves the trip’s amounts, files the claim and asks the user before submitting.

**Part reorder.** Compares the stock of a part with its reorder point and raises a purchase order with an approved supplier.

A “finance assistant” names a department, not a task. It is published as separate agents, such as invoice status, expense filing and purchase order approval. Each of them can be described, limited and matched on its own. Agents are divided by task, not by subject: one invoice status agent serves every supplier, because it takes the invoice number from the request.


## What focus provides

**Search can tell agents apart.** Each agent has one task, so descriptions overlap little, and an organization can publish thousands of agents. [Search] matches each request to the agent built to handle it.

**Every run is bounded.** A single task has a predictable duration and cost, so every agent is published with a time limit and an LLM cost limit. See [Controlled runtime].

**Behavior is known before publication.** The steps of an agent are fixed in its definition, validated with a real run, and versioned. An agent performs in production as it did in development. See [Agent development].


## Requests with several parts

A focused agent does not call another agent. Work that spans several tasks is coordinated outside the agents, in one of two ways.

**In a conversation.** A user makes one request after another. Each request is matched to its own agent, and each agent builds on what earlier agents left in the conversation. See [Conversation].

**With an orchestrator.** An agent harness with the Tactet skill splits a request into parts, runs an agent for each part, and combines the results. A custom orchestrator can be built on the [REST API].


## Where to read more

[Tactet agents] in the docs defines a focused agent. [Focused agents vs skills] compares the two ways to open a workflow to a harness, and [Why Tactet] covers when another tool fits better. To write a focused agent, try the [Build with AI demo].


> NOTE, NOT ON THE PAGE. Links: Focused agents vs skills -> harness.html; Search -> search.html; Controlled runtime -> runtime.html; Agent development -> development.html; Conversation -> conversation.html; REST API -> docs/rest-api/overview.html; Tactet agents -> docs/introduction/tactet-agents.html; Why Tactet -> why.html; Build with AI demo -> demo-build.html.

> NOTE, NOT ON THE PAGE. Whose words. The table rows are Ram's, from the home page of 2026-11-20. The sections "What counts as one task", "What focus provides" and "Requests with several parts" follow the docs page Tactet agents. Claude's drafts, for Ram to rewrite: the two lead paragraphs, the figure (step names, the four facts, the captions), and the opening paragraph of "Focused agents and a harness".

> NOTE, NOT ON THE PAGE. Title tag: "Focused agents — Tactet". Meta description and og:description: "A Tactet agent is focused: it is built for one well-defined task. A developer defines its steps, and the agent is validated before it is published. A general-purpose agent, such as an agent harness, works out its steps as it runs."
