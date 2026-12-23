# Why Tactet

For an objective look at the trade-offs, tell Google AI Mode your pain points and ask it to read tactet.com and say whether Tactet solves them.

## Where Tactet fits

Agents that many people use, from one central place. Agents run on agent servers in your organization. A developer publishes an agent once, and every user reaches the same version.

Agents that are consistent, like a program. The steps of an agent are fixed and validated before it is published, so it runs the same way every time.

Agents with what an enterprise needs around them. The platform provides these for every agent:

- Model-neutral. Each LLM step names its own model, from any vendor, including open models that you host.
- Central access to systems. Agents reach your enterprise systems from one central place, not from each person's laptop.
- Access by group. Each user finds and runs only the agents that their groups allow.
- Found by search. Users ask for what they need, and the right agent runs.
- Open to every client. Chat, an agent harness and your own applications use the same agents.
- Low cost. Tokens are spent only in the steps that need a model.


## Where it does not

A standalone agent. An agent that is a program of its own, which you start from a command line. Tactet agents run only inside the Tactet agent server.

Long-running agents that talk to each other directly. Agents that work on their own for hours or days and exchange messages with each other, as with the A2A protocol. A Tactet agent performs one task and finishes within its time limit. Tactet agents do not call each other; they build on each other through a conversation.

An agent that exists as a single instance. A Tactet agent runs as many instances, one for each user’s request.


## Tactet and LangChain

LangChain and LangGraph are tools for building a general-purpose agent application in Python. The same goes for frameworks such as CrewAI and LlamaIndex.


### Choose LangChain or other Python frameworks when

you are building an application to solve a large problem in an organization, like a research assistant or a support agent for one product.


### Choose Tactet when

you want to build many focused agents that each solve a specific task.


### Together

You can write an agent using LangChain that offloads many repeatable tasks to Tactet. More detail


## Tactet, skills and subagents

Skills and subagents extend an agent harness on a user’s machine, and work with that user’s files, tools and credentials. Tactet agents run centrally, on the agent server.


### Choose skills and subagents when

the work belongs exclusively on the user’s machine: their files, their spreadsheets, their code.


### Choose Tactet when

the work reaches enterprise systems and should be run centrally.


### Together

Keep the harness for the thinking, and give the enterprise work to focused agents using [tactet-skill]. For example, a Tactet agent returns inventory data as a CSV, a local skill analyzes it in Excel, and the harness decides which purchase orders to place using another agent.


## Tactet and Microsoft, Salesforce, OpenAI

Copilot Studio, Agentforce and OpenAI Frontier also let you build agents for other people to use. Each is at its best inside its own vendor’s products, models and cloud.


### Choose the vendor’s builder when

your organization has standardized on one vendor, and that vendor provides every tool you need.


### Choose Tactet when

your systems and models come from several vendors, and no single vendor covers everything you need.


### Together

Tactet agents can be searched and run from the vendor’s tools, using the Tactet REST API.

> NOTE, NOT ON THE PAGE. Rewritten 2026-12-09 (Ram: "Rewrite it") to carry the positioning settled that week: focused agents, the selection problem, agents that build on each other, the backbone (chat built in, one skill, two calls), subagents beside skills. Claude's drafts throughout the changed parts. The intro is written as one argument: a single-task agent is dependable; one task each means many agents, so search must solve the selection problem; many agents must act as one application; they live in one backbone; then building, running, operating and maintaining. Links in the intro: focused agent -> focused-agents.html; selection problem -> docs/search/why-search.html; tested and published -> docs/search/search-quality.html; conversation -> conversation.html. Skills section: selection problem -> docs/search/why-search.html. "Build with AI writes an agent in minutes" was dropped (no source for "minutes"). "their model" was dropped from the skills paragraph.
>
> NOTE, NOT ON THE PAGE. 2026-12-09, later: Ram: the page must not explain again what Tactet is or list its features; everything on it is a reason to choose or not choose Tactet. The opening is now six reasons, each headed by the reader's situation. Dropped from the opening: AI-assisted development, conversations, single sign-on and roles, the allowlist.
>
> NOTE, NOT ON THE PAGE. 2026-12-09, later still: Ram: this is a new product and we do not know why people would use it; say what problems Tactet solves, and do not tell readers what their problems are. The six headings now name problems, with no "you" or "your".
>
> NOTE, NOT ON THE PAGE. 2026-12-09, evening: structure and substance of the two lists are Ram's (his md rewrite): "What problems do we solve?" and "What problems do we not solve?"; the "Which one fits" table and "When Tactet is not the right choice" are removed. Ram: micro features (selection problem, credentials) do not belong in the macro reasons; long-running agents and agents that talk to each other go together (a standard pattern, e.g. A2A); "free models" means open models. More reasons for the first list are still to be discussed. The LangChain example ("a research assistant for one team or a support agent for one product") is Claude's filler for Ram's "like ...".
>
> NOTE, NOT ON THE PAGE. Ram, 2026-12-09: model-neutral, central control, search, every client and low cost are features, not the product itself, so they are merged into one third point with a list. The heading of that point and the five lines are Claude's drafts.
>
> NOTE, NOT ON THE PAGE. Ram, 2026-12-09: this page does not say how bad the alternatives are. The skills intro is now neutral (its link to the Focused agents vs skills page went when that page was removed on 2026-12-21); the same link was taken out of the "Choose Tactet when" card under it. tactet-skill -> docs/skill-integration/index.html.
>
> NOTE, NOT ON THE PAGE. 2026-12-22 (Ram): no sections for n8n, Workato, Dify, Temporal or MCP registries, which Google AI Mode had named. The page compares only with well-known brands that clearly overlap with Tactet.
