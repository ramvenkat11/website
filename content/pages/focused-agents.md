# Focused agents

A Tactet agent does a single task from a single request, written in plain language.


## One request, in plain language

A sentence is the agent’s only input. It has no parameters and no schema.

[figure: two panels side by side; on phones they stack]

[left panel]

**A tool**
Called with arguments

[drawing: a code box: get_invoice_status(supplier: string, month: string)]

An LLM picks the tool and fills in the arguments

- Input: A name and a schema of arguments.
- Chosen: By an LLM, from a list of tools.
- Scale: The choice becomes unreliable as the tools grow.

[right panel, highlighted]

**A focused agent**
Asked in a sentence

[drawing: a request bubble "Has Acme been paid for March?", an arrow labeled "search", and an agent box "Invoice status: Reports where a supplier’s invoice stands in accounts payable."]

Search matches the request to the description

- Input: One request, in plain language.
- Chosen: By search, from the agent’s description.
- Scale: Works among thousands of agents.

[end of figure]

[three small cards]

**The agent reads the request.** It finds the supplier and the month itself, with an `llm` step or a popular language‑processing library on the [allowlist].

**Search finds the agent.** The request and the description are both plain language, so [search] can match them.

**Questions come during the run.** An agent can pause with `ask`, most often for approval before a critical action.


## Why focused agents

A focused agent behaves like a program: dependable and repeatable.

[five small cards, each with an icon]

**Known before publication.** Steps are fixed in code, validated with a real run, and versioned. See [Agent development].

**Dependable.** Every run follows the same definition, in production as in development.

**Thousands work as one application.** [Search] matches each request to its agent. Users do not need to know which agents exist.

**Bounded.** Every agent has a time limit and an LLM cost limit. See [Controlled runtime].

**Observable.** Every run records the user, the version, the duration, the result and the LLM cost. See [Reports].


## Focused and general‑purpose agents

A general‑purpose agent, such as Claude Code, plans its steps at run time. A focused agent runs the steps its developer defined.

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

A focused agent is like a subagent in Claude Code, except that its code is compiled and validated before it is published.


## What counts as one task

A task is one outcome that a user would ask for in a single request.

[three small cards]

**One sentence.** A user can ask for it in one sentence.

**A short description.** A developer can describe it in a few sentences.

**Two limits.** It can be given a time limit and an LLM cost limit.

A department is not a task. It is published as separate agents.

[figure: a dashed box "Finance assistant: A department, not a task", an arrow, and three agent boxes: Invoice status, Expense filing, Purchase order approval. Caption: Three tasks, three agents]

Focused does not mean small. An agent can have many steps and still have one outcome.

[four small cards]

**Vacation request.** Takes the dates from the request, checks the leave balance, files the request and reports the result.

**Invoice status.** Reports where a supplier’s invoice stands in accounts payable.

**Expense filing for a trip.** Retrieves the trip’s amounts, files the claim and asks the user before submitting.

**Part reorder.** Compares the stock of a part with its reorder point and raises a purchase order.


## Requests with several parts

A focused agent does not call another agent. Work that spans several tasks is coordinated outside the agents.

[figure: two cards side by side; on phones they stack]

**In a conversation**
One request after another

[drawing: "Book my trip" with an arrow to the agent "Travel desk"; "Now get it paid back" with an arrow to the agent "Reimbursements"]

Each request finds its own agent, and each agent builds on the earlier ones. See [Conversation].

**With an orchestrator**
One request, split into parts

[drawing: "One request", an arrow to "Orchestrator", an arrow to two agents: Travel desk, Reimbursements]

An agent harness with the Tactet skill runs an agent for each part and combines the results. You can also build your own on the [REST API].

[end of figure]


## Where to read more

- [Focused agents vs skills]: why not just use skills.
- [Focused agents] in the docs: the full definition.
- [Why Tactet]: when another tool fits better.
- [Build with AI demo]: write a focused agent.


> NOTE, NOT ON THE PAGE. Links: allowlist -> docs/runtime/allowlist.html; Focused agents vs skills -> harness.html; Search -> search.html; Controlled runtime -> runtime.html; Reports -> docs/reports/index.html; Agent development -> development.html; Conversation -> conversation.html; REST API -> docs/rest-api/overview.html; Tactet agents -> docs/introduction/tactet-agents.html; Why Tactet -> why.html; Build with AI demo -> demo-build.html.

> NOTE, NOT ON THE PAGE. Whose words. The sections "What counts as one task", "Why focused agents" and "Requests with several parts" follow the docs page Tactet agents. The lead sentence is Ram's (2026-12-12). Claude's drafts, for Ram to rewrite: every short line, card and figure label on the page.

> NOTE, NOT ON THE PAGE. Title tag: "Focused agents — Tactet". Meta description and og:description: "A Tactet agent does a single task from a single request, written in plain language. A developer defines its steps, and the agent is compiled and validated before it is published, so it behaves like a program: dependable, repeatable, bounded and observable."
