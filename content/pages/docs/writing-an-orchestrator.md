# Writing an orchestrator

An orchestrator takes a user request, splits it into parts if needed, runs an agent for each part and returns one answer. An LLM splits the request and combines the results, and Tactet does the rest through two calls: `search` finds the agent for a part and `execAgent` runs it.

[figure: a sequence diagram between four parties: User, Your orchestrator, LLM (any vendor), Tactet (REST API). Seven arrows. 1. Request (user to orchestrator). 2. Split into parts (orchestrator to LLM). 3. search, once for each part (orchestrator to Tactet). 4. execAgent, part 1, new conversation and then 4. execAgent, part 2, same conversation (orchestrator to Tactet, one after the other). 5. Combine the results (orchestrator to LLM). 6. One answer (orchestrator to user). Caption: "An orchestrator: an LLM splits and combines, Tactet finds and runs the agents".]

An agent harness with the Tactet skill already works this way; see Finding and running an agent. Write an orchestrator to do the same in an application of your own.


## The steps

1. **Take the request and the user's token.** Send the integration token on every call, so that each agent runs as that user. See Authentication.
2. **Split the request.** Ask the LLM to split the request into parts, in the order in which they must run. Each part is a request that one agent can handle, at least 8 characters long. You can also write an agent in Tactet to do this and call that agent.
3. **Search each part.** Send each part to `search`. The `search` calls can run in parallel. It returns up to three agents, best first. The first agent is the pick, and the others are the alternates. See [search quality] to decide whether to use alternates.
4. **Run the parts in order.** Call `execAgent` for each part, with the agent's name and the part under `inputs.request`. The first call starts a conversation and returns its `convid`. Send that `convid` with every later call, so that each agent builds on what the earlier agents left in the conversation. See Agents building on each other.
5. **Combine the results.** Give the LLM the user's request and the output of each agent, and ask it to write one answer. You can also use another agent in Tactet for this and call that agent.
6. **Keep the conversation.** Keep the `convid` and send it with the user's next request. Tactet stores the conversation; see Conversations. Alternatively, set the [transient] flag to `true` in the `execAgent` calls so that this conversation does not appear in the user's conversation history.


## Asking the user to approve the plan

An orchestrator can send its plan to the user and wait for approval before it runs any agent. Search runs no agent, so nothing has happened in any system at this point.

A plan lists each part of the request, the agent picked for it and the alternates. For the request "Book my trip for Tuesday's meeting in New York and get it paid back", a plan looks like this:

| Part | Agent picked | Alternates |
|---|---|---|
| 1. Book a trip to New York for Tuesday's meeting | Travel desk | Executive travel |
| 2. Get the cost of the trip paid back | Reimbursements | Expense policy, Corporate cards |

The user approves the plan, or picks an alternate for a part. The orchestrator then runs the agents that the user chose.

## When no agent matches a part

`search` returns an empty list for that part. In this case, you can either tell the LLM which part matched no agent and ask it to split the request in a different way, or respond to the user with an error.

## When an agent asks the user for input

`execAgent` returns the result code `ask` and the questions. Pass the questions on to the user, send the answers back to the same agent in the same conversation, and continue with the next part when the agent finishes. See Answering an ask.



## Executing agents in parallel

A common workflow is to run the user request as several parts in parallel. An agent harness does this.

[figure: the same four parties as the first figure. Seven arrows. 1. Request (user to orchestrator). 2. Split into parts (orchestrator to LLM). 3. search, once for each part (orchestrator to Tactet). 4. execAgent, part 1, new conversation and 4. execAgent, part 2, new conversation (orchestrator to Tactet), inside a dashed box labelled "In parallel". 5. Combine the results (orchestrator to LLM). 6. One answer (orchestrator to user). Caption: "Parallel parts: each execAgent call starts a conversation of its own".]

To do that in your own orchestrator:

- **Use the LLM** to split the request into parts that can be parallelized.
- **Start a conversation for each parallel call.** Call `execAgent` without a `convid`. A conversation runs one agent at a time.
- **Make each of these conversations transient.** Send `transient: true`.
- **Handle each ask.** Each parallel call handles the `ask` of its own agent, in its own conversation. See When an agent asks the user for input.
- **Combine the results.** Once every call has completed, combine the outputs as in step 5.

> NOTE, NOT ON THE PAGE. Written on 2026-12-04 from Ram's brief. The docs page is docsrc/rest-api/writing-an-orchestrator.html (REST API section, after Conversations); the figure is orchestrator-flow in gen/figures.py. Ram's decisions: no code, one image ("this is AI code gen age"); the user's token is passed through; one conversation, parts in order; a part that needs an earlier result relies on the shared conversation; the LLM writes a single answer; the conversation is Tactet's (the convid); the user approves the plan up front, not each step (2026-12-04, later: approval is out of the steps and the figure, and is a section of its own); no match: split in a different way or return an error (Ram, md edit of 2026-12-04); an ask is passed on to the user. The page is illustrative: no orchestrator was built or run.
>
> NOTE, NOT ON THE PAGE. Claude's additions, for Ram to keep or cut: the sentence that an agent harness with the Tactet skill already works this way; the sample plan, whose agent names (Travel desk, Reimbursements, Executive travel, Expense policy, Corporate cards) are invented and follow the home page's trip example; in "Executing agents in parallel" (added 2026-12-04 from the transient note), asking the LLM to say which parts depend on an earlier part, and running dependent parts in order while the others run in parallel.
>
> NOTE, NOT ON THE PAGE. Links. search -> rest-api/search.html; execAgent -> rest-api/running-agents.html; Finding and running an agent -> skill-integration/finding-and-running-an-agent.html; Authentication -> rest-api/authentication.html; Agents building on each other -> agent-execution/building-on-each-other.html; Conversations -> rest-api/conversations.html; Answering an ask -> rest-api/running-agents.html#answering-an-ask; [transient] -> rest-api/running-agents.html#transient-conversations; [conversation] -> the website page conversation.html (Ram); Search quality -> search/search-quality.html; Transient conversations -> rest-api/running-agents.html#transient-conversations. Pages that link here: Agents building on each other (lead), Focused agents ("custom orchestrator"), and the home page's REST API card.
