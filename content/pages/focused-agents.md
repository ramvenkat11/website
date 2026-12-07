# Focused agents

A focused agent is an agent that performs one well‑defined task. A task is one outcome that a user would ask for in a single request, such as reporting the status of an invoice or filing the expenses of a trip.

A developer defines the steps of a focused agent, and the agent is compiled and validated before it is published. The systems that it can reach are fixed in its definition. It does not call other agents, and it does not generate arbitrary code and run it.

Every Tactet agent is a focused agent.


## Why focused agents

Focus makes an agent behave like a program: it is dependable and repeatable.

**Behavior is known before publication.** The steps of an agent are fixed in its definition, validated with a real run, and versioned. See [Agent development].

**Agents are dependable.** Every run follows the same definition, so an agent performs in production as it did in development.

**Thousands of agents work as a single application.** Each agent has one task, so descriptions overlap little, and an organization can publish thousands of agents. [Search] matches each request to the agent built to handle it, so users do not need to know which agents exist. To a user, the agents work as one application.

**Every run is bounded.** A single task has a predictable duration and cost, so every agent is published with a time limit and an LLM cost limit. See [Controlled runtime].

**Every run is observable.** Tactet records who ran which agent, which version ran, how long it took, the result and the LLM cost. See [Reports].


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
- End: When it judges the work complete, which can take hours or days.

[right panel, highlighted]

**Focused agent**
Performs one task

[drawing: "Invoice status" above four commands joined by arrows: api, llm, db, return. A solid line with two end marks runs under them.]

Runs the steps its developer defined

- Steps: A developer defines them before publishing.
- Reach: Only the APIs, databases and MCP servers in its definition.
- Code: It runs only compiled, validated steps.
- End: Typically ends in seconds.

[end of figure]

A focused agent can be thought of as a subagent in Claude Code, or as a skill that you write. The main difference is that an LLM does not generate the code of a Tactet agent at run time. The agent is compiled and validated before it is published. A focused agent does not call other agents, and it does not generate arbitrary code and run it.


## What counts as one task

A task is one outcome that a user would ask for in a single request. Three checks help to decide whether an agent is focused.

- A user can ask for it in one sentence.
- A developer can describe it in a few sentences, including what the agent leaves to other agents.
- It can be given a time limit and an LLM cost limit.

Focused does not mean small. A focused agent can have many steps, call several systems, make several LLM calls, repeat steps in a loop, and pause to ask the user a question. An agent is focused because it has a single outcome, not because it has few steps.

**Vacation request.** Takes the dates from the request, checks the leave balance, files the request and reports the result.

**Invoice status.** Takes an invoice number and reports where the invoice stands in accounts payable.

**Expense filing for a trip.** Retrieves the trip’s amounts, files the claim and asks the user before submitting.

**Part reorder.** Compares the stock of a part with its reorder point and raises a purchase order with an approved supplier.

A “finance assistant” names a department, not a task. It is published as separate agents, such as invoice status, expense filing and purchase order approval. Each of them can be described, limited and matched on its own. Agents are divided by task, not by subject: one invoice status agent serves every supplier, because it takes the invoice number from the request.


## Requests with several parts

A focused agent does not call another agent. Work that spans several tasks is coordinated outside the agents, in one of two ways.

**In a conversation.** A user makes one request after another. Each request is matched to its own agent, and each agent builds on what earlier agents left in the conversation. See [Conversation].

**With an orchestrator.** An agent harness with the Tactet skill splits a request into parts, runs an agent for each part, and combines the results. A custom orchestrator can be built on the [REST API].


## Where to read more

Why not just use skills? A skill, or a subagent in Claude Code, is also typically focused on a single task, and [Focused agents vs skills] compares them with Tactet agents. [Tactet agents] in the docs defines a focused agent, and [Why Tactet] covers when another tool fits better. To write a focused agent, try the [Build with AI demo].


> NOTE, NOT ON THE PAGE. Links: Focused agents vs skills -> harness.html; Search -> search.html; Controlled runtime -> runtime.html; Reports -> docs/reports/index.html; Agent development -> development.html; Conversation -> conversation.html; REST API -> docs/rest-api/overview.html; Tactet agents -> docs/introduction/tactet-agents.html; Why Tactet -> why.html; Build with AI demo -> demo-build.html.

> NOTE, NOT ON THE PAGE. Whose words. The sections "What counts as one task", "Why focused agents" and "Requests with several parts" follow the docs page Tactet agents. Claude's drafts, for Ram to rewrite: the two lead paragraphs, the figure (step names, the four facts, the captions).

> NOTE, NOT ON THE PAGE. Title tag: "Focused agents — Tactet". Meta description and og:description: "A focused agent is an agent that performs one well-defined task. A developer defines its steps, and the agent is compiled and validated before it is published. This makes an agent behave like a program: dependable, repeatable, bounded and observable."
