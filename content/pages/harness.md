# Focused agents vs skills

> NOTE. Ram, 2026-12-21: the page html/harness.html was removed from the site, with its menu entry and every link to it. This file keeps its points.

A business workflow reads or changes one or more enterprise systems and takes an action that a user understands: check an order, open a ticket, approve an expense. An agent harness, such as Claude Code, can carry out these workflows for a user. The usual way to give a harness a workflow is to write a skill or a subagent for it.

Tactet uses focused agents instead. Each workflow is an agent that runs on the organization’s agent server, and one skill, the Tactet skill, connects the harness to every published agent. It works in any harness that supports the Agent Skills standard. This page compares the two ways.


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

High-quality search. There can be thousands of workflows, and a harness has two ways to choose among them. The model can read every description, but then it reads the whole list for every request, and the tokens and the seconds that this takes grow with the list. Or the harness can search the list first with keyword matching, such as regex or BM25, which matches words and not meaning. Tactet does neither. Its semantic search matches a request to an agent’s description by meaning. This is what lets a single Tactet skill replace a skill for each workflow. Tactet tests the search and publishes the results: when search returns an agent, the agent is right for 99.6% of requests, and when search says there is no match, it is right for 89.2%. The tests check search against frontier LLMs that receive all the descriptions every time.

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

| | A skill for each workflow | An agent for each workflow |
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
