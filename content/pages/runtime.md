# Controlled runtime

Every Tactet agent runs inside a runtime that the agent server builds from the account's configuration. The runtime decides what an agent can reach, how long it can run and how much it can spend. These guardrails are built in. A developer does not write them into each agent, and an agent cannot change them.

## What an agent can and cannot do

- **It runs only what was published.** An agent is a definition written by a developer, validated with a real run before publication, versioned, and kept unchanged while it runs. A user, a bot or an agent harness chooses which agent runs. The definition decides what runs.
- **It never runs code written by an LLM.** An LLM decides what happens only through tool calls: it chooses among the functions that the agent provides and supplies their arguments. See Executing code from an LLM.
- **Its Python expressions use only the allowlist.** The allowlist takes the place of Python's built-ins, so a name that is not on the allowlist is unavailable to the agent. Validation rejects unsafe Python before the agent is published. See Allowlist and Compile rules.
- **It reaches only the systems that profiles name.** APIs, databases, MCP servers and LLMs are reached through profiles. An agent names a profile and never holds a host or a connection of its own. See Profiles.
- **It never sees a credential.** A definition shows which secrets an agent uses, never their values. The agent server reads each secret from the vault at run time. See Secret vault.
- **It stops at its time limit and its LLM cost limit.** Every agent is published and run with both. See Time and cost limits.
- **It stays within the account's runtime limits.** The limits cap loop iterations, database rows and the length of a definition, for every agent in the account. See Runtime limits.
- **It does not call other agents.** The conversation is the only channel between agents.
- **It asks the user before it acts, where the developer requires it.** An agent pauses on an ask command and continues when the user answers. See the ask command.

## The guardrails on one agent

Below is the orders agent from the Agent development page, annotated to show what the runtime supplies.

[figure: The orders agent, annotated with what the runtime supplies. The four notes are unchanged.]

## Who controls what

The runtime is built from parts, and each part belongs to a role.

[figure: The parts of the runtime: guardrails, profiles and operations. Unchanged.]

- **Users run agents.** Every user in the account can run every published agent. User groups, which limit who can run an agent, are planned.
- **Developers write and publish agents.** They also edit the guardrails (allowlist, system variables, compile rules, runtime limits) and the profiles.
- **Administrators manage operations.** They size the connection pools that every HTTP call goes through, and they manage secrets, encryption and hooks.
- **Hooks are the organization's own code.** They run around agent runs and publishing, before LLM and API calls, and when handling conversation state, secrets and encryption keys.

Every part has a version, so two people cannot silently overwrite each other. Every change is recorded in the audit log, and every agent run is recorded with the user who made the request.

## Two limits on every agent: time and cost

Every agent has two limits and is published and run with both.

The **time limit** is the number of seconds one agent run may take. A run that exceeds it ends with the result code timedOut.

The **LLM cost limit** is the amount, in US dollars, that one run may spend on LLM calls. The agent server calculates the cost of every call using the LLM profile, stops the run when the total exceeds the limit, and tells the user why. An agent that looks up one record can be limited to a few seconds and a few cents. An agent that researches a question can receive more of both.

**Defaults.** A new draft starts with default limits, and its validation run must stay within them. Publishing applies the same limits to the agent. A developer can change the limits on a published agent, and the reports show how much time and money each agent's runs use. See Time and cost limits in the documentation.

## A change is live on the next agent run, on every server

An agent server stores no state of its own, but it holds the runtime in memory. The runtime is edited from the UI. Agent servers do not talk to each other, yet every agent that starts after a change, on any agent server, runs with the new value. Hooks are the exception: a changed hook needs a restart of the agent servers.

### A part changes

A developer or administrator saves a part or profile in the UI. The cloud service stores it with a timestamp.

### The next agent run asks

When an agent run starts, the agent server contacts the cloud service. The reply includes the time of the latest change. If that change is newer than the server's runtime, the server requests everything that has changed since its last check and receives only those parts.

### The runtime is swapped

The server builds a new runtime from the changed parts and the unchanged parts of the old runtime. The agent run then starts with the new runtime. Two servers that start the same agent at the same time use the same runtime.

An agent keeps the runtime it started with for the entire run. The old runtime's connections stay open until the last agent using them finishes, so a change never interrupts an agent in the middle of a call. The agent servers run in the organization's own environment, as a load-balanced cluster.

## What leaves the agent server

The cloud service receives the search request in plain form, and search neither saves nor logs it. The conversation state is encrypted before it leaves the agent server. API, database, MCP and LLM traffic goes to the destinations specified by the profiles. What an agent handles during a run (API responses, database rows, credentials, variables) stays on the agent server. Data privacy lists what the cloud service stores.

## Where to read more

The controlled execution page is the summary of every control. The agent runtime section describes each part, and profiles, hooks and security and privacy have sections of their own.

> NOTE, NOT ON THE PAGE. Draft of 2026-12-02 for Ram to edit. html/runtime.html and content/pages/runtime.txt are unchanged until he says to apply it.
>
> NOTE, NOT ON THE PAGE. What changed. (1) New lead: says what the guardrails are, because the home hero links the word "guardrails" here. (2) New section "What an agent can and cannot do": nine guardrails, one line each. (3) The annotated orders agent moves below that list, under its own heading. (4) "What the runtime holds" becomes "Who controls what", arranged by role, with the line on who can run an agent. (5) The paragraph about holding the runtime in memory moves to the section on changes. (6) The three steps become h3 headings; on the current page they are h2.
>
> NOTE, NOT ON THE PAGE. Unchanged text: the time and cost section, the three steps, "What leaves the agent server", "Where to read more". The one sentence dropped from them is "The agent server is a stateless process", which the section opening already says.
>
> NOTE, NOT ON THE PAGE. Sources. "Never runs code written by an LLM": docs page Executing code from an LLM ("Tactet never runs arbitrary Python code, whoever wrote it"). Allowlist, profiles, secrets, runtime limits: docs page Controlled execution. Roles: docs page Users and roles. "Every user can run every published agent" and "user groups are planned": Ram, 2026-12-02. "Every agent run is recorded with the user": docs page Reports.
>
> NOTE, NOT ON THE PAGE. Left out on purpose, for Ram to decide: the docs say the runtime does not limit memory or CPU, and that expressions are contained at the application level, not by the operating system (docs page Allowlist). It is on the docs; this draft does not repeat it.
>
> NOTE, NOT ON THE PAGE. Links intended: Executing code from an LLM (docs/llm/code-from-llm), Allowlist (docs/runtime/allowlist), Compile rules (docs/runtime/compile-rules), Profiles (docs/profiles/overview), Secret vault (docs/security/secret-vault), Time and cost limits (docs/runtime/time-and-cost-bounds), Runtime limits (docs/runtime/runtime-limits), the ask command (docs/commands/ask), audit log (docs/system-management/audit-log), reports (docs/reports/index). Existing links on kept text stay.
