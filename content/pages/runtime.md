# Controlled runtime

Tactet protects agents twice: when an agent is validated, and every time it runs. Development leads and administrators set the controls once, for the whole account, and the agent server enforces them on every run of every agent. The controls are part of the platform. In other frameworks, a team builds these controls itself.

[figure: Two cards. Validation: Compile, Test run. Run time: Time, Cost, Access.]

## At validation

An agent must be validated before it can be published. Validation has two parts: the agent is compiled, and then it is run with a validation request.

### Compilation

- **The agent code must match the schema.** Every command and field in an agent must be one that the agent schema allows.
- **Unsafe Python is refused.** Each Python expression is compiled and checked for errors. An expression that breaks a rule is refused. See Python expressions.
- **Operators can be turned off or replaced.** Each binary operator can be allowed, refused, or replaced with a function that the organization names. This is how the load that one expression can put on memory and the processor is controlled. See Compile rules.
- **Code written by an LLM is never run.** An LLM acts only through tool calls. It chooses among the functions that the agent provides and supplies their arguments. See Executing code from an LLM.
- **Python is limited to an allowlist.** The allowlist takes the place of Python's built-ins. A function, class or module is available to an agent only when the allowlist names it. An agent that uses any other name is refused.
- **Systems are named in profiles.** An agent reaches an API, a database, an MCP server or an LLM only through a profile. Every profile that an agent names must exist. The hosts an agent can reach are the ones set in the profiles.
- **Credentials stay in the vault.** The agent code shows which secrets an agent uses, never their values. Every secret that an agent names must exist. The agent server reads each secret from the secret vault at run time. An agent reaches a secret through a profile, or reads it directly.

### Run with a validation request

- **The agent is run for real.** The agent server runs the draft once against a validation request and shows the trace: every command that ran, the values it received, and what it returned. The run is held to the agent's time limit and LLM cost limit.
- **Only a validated agent is published.** A draft cannot be published until it validates. Publishing gives the agent a version, and the agent is kept unchanged while it runs. The client chooses which agent runs. The agent code decides what runs.

## At run time

- **Time.** A run that passes its time limit is stopped, and a call in progress is canceled. By default the user reads: "This request took longer than this agent's time limit allows."
- **LLM cost.** After every LLM call, the agent server adds the cost of the call to the run's total. When the total passes the limit, the run stops and the user is told why.
- **Loops and database rows.** Account-wide runtime limits cap how many times a loop may iterate and how many rows a database call may return. A run that passes either one fails.
- **Connections.** Every LLM call and every `api` command goes through a connection pool that development leads size.
- **Separation between agents.** An agent does not call another agent, and its variables belong to it. Agents share information only through the conversation and the user's long-term memory.
- **Approval by the user.** Where a developer requires it, an agent pauses, asks the user, and continues only after the answer.

The time limit and the LLM cost limit cannot be caught or bypassed by the agent's own error handling.

## Who sets the controls

- **Developers** set each agent's groups and its time and cost limits, and edit the profiles.
- **Development leads** edit the guardrails (allowlist, system variables, compile rules, runtime limits), size the connection pools, and manage secrets, encryption and hooks.
- **Administrators** manage users, groups and sign-in, and rotate the encryption key that Tactet manages.
- **Hooks** are the organization's own code. They run around agent runs, publishing and deletion, before and after LLM calls, before API calls, and when reading secrets and encryption keys.
- **Users** run agents. Groups decide which agents each user can find and run: an agent is open to everyone, or only to the groups set for it. See Users and roles.

Every control has a version, so two people cannot silently overwrite each other. Every change is recorded in the audit log and applies to every agent run that starts after it, on every agent server. A change to the hooks or to an agent server's own settings applies when the agent servers restart. Every run is recorded with the user who made the request.

## What leaves the agent server

The cloud service receives the search request in plain form, and search neither saves nor logs the unencrypted request. The conversation state is encrypted before it leaves the agent server. API, database, MCP and LLM traffic goes to the destinations specified by the profiles. What an agent handles during a run (API responses, database rows, local variables) stays on the agent server, unless the agent writes it into its output, a conversation variable or a memory. Credentials to enterprise systems are never sent to the cloud service. Data privacy lists what the cloud service stores.

## Where to read more

The controlled execution page is the summary of every control. The agent runtime section describes each control, and profiles, hooks and security and privacy have sections of their own.

> NOTE, NOT ON THE PAGE. Applied to html/runtime.html and content/pages/runtime.txt on 2026-12-02. Keep all three in the same words.
>
> NOTE, NOT ON THE PAGE. Scope set by Ram: the page explains and sells how agents run controlled. It has no JSON, no comparison with other products, and nothing about the in-memory runtime object or how it stays in sync. Gone from the current page: the annotated orders agent, the parts figure ("one per agent server, in memory"), and the three steps of a configuration change.
>
> NOTE, NOT ON THE PAGE. The one differentiating sentence is "In other frameworks, a team builds these controls itself." It says only that the controls are built in. It makes no claim that Tactet is better.
>
> NOTE, NOT ON THE PAGE. The bullet "Operators can be turned off or replaced" (first drafted as "Heavy computation") is my reading of Ram's point that memory and CPU are controlled by overriding Python operators. Source: docs page Controlled execution ("a ** b runs as bounded_pow(a, b) and a very large power is refused before it is computed") and Compile rules. Ram to confirm the wording.
>
> NOTE, NOT ON THE PAGE. Sources for the rest. Time limit and its user message, LLM cost limit, "cannot be caught by onError": docs page Time and cost limits. Allowlist, profiles, secrets, loops and rows, separation between agents: docs page Controlled execution. No code from an LLM: docs page Executing code from an LLM. Roles: docs page Users and roles. Every user can run every agent, user groups planned: Ram, 2026-12-02. "What leaves the agent server" is word for word from the current page.
>
> NOTE, NOT ON THE PAGE. Figure 2 (a stopped run) was dropped by Ram. Figure 1 is drawn as an agent box above four gates.
>
> NOTE, NOT ON THE PAGE. Links intended: Executing code from an LLM, Allowlist, Compile rules, Profiles, Secret vault, Time and cost limits, Runtime limits, the ask command, Hooks, Users and roles, audit log, reports, Data privacy, Controlled execution.
>
> NOTE, NOT ON THE PAGE. "Unsafe Python is refused" comes from the compiler summary Ram pasted into content/newhome.txt on 2026-12-02. Left off the page on purpose: the code file paths in Ram's notes, and the rule on where ask and end may appear (not about unsafe Python). The point that getattr, eval, exec, vars and open are stopped only by the allowlist is now on the Allowlist docs page, not here.
>
> NOTE, NOT ON THE PAGE. The section "Unsafe Python is refused" was removed on 2026-12-02 (Ram): the list of refused constructs lives in one place, the docs page Python expressions. This page says only that each expression is compiled and checked, and links there.
>
> NOTE, NOT ON THE PAGE. 2026-12-02: the page now has three sections to match the three steps (Ram): At compile time, At validation, At run time. New sentences, with sources: "must match the schema", "every profile ... must exist", "every secret ... must exist" (docs page Trace and validation and Python expressions); "runs the draft once against a sample request and shows the trace" (Agent development page); "A draft cannot be published until it validates" (Agent development page). Dropped as a separate point: "Every agent has a time limit and an LLM cost limit", now said under the real run and under At run time.
>
> NOTE, NOT ON THE PAGE. 2026-12-02 (Ram): compile and validation are one step in the UI, so the page has two sections, At validation and At run time. Validation has two parts: Compilation, and Run with a validation request. The allowlist, profile and secret checks are listed under Compilation because they happen before the run.
