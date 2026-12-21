# Conversation

In Tactet, an agent does not call another agent directly. Instead, conversations carry the work from one agent to the next.

Every conversation has a conversation ID that uniquely identifies it, and belongs to one user. A conversation is encrypted and stored automatically when an agent ends successfully or pauses on an ask.


## One conversation, two agents

Users hold conversations from the UI, or from Slack or Microsoft Teams with a bot. In this example, a user books a trip and then files its expenses. Two independent agents do the work in a single conversation. Each request is matched only to agents that the user’s groups allow.

[figure: one conversation across two agents, with four notes. Discovery: search matches the first request to the Travel desk agent. Human-in-the-loop: the agent asks before booking. Conversation state: the platform saves the state when the agent ends. Building on each other: the follow-up is matched to the Expenses agent, which continues the same message history.]


## What a conversation keeps

When an agent ends successfully or pauses on an ask, the platform saves the conversation’s state automatically. The next run in the conversation, whether by the same agent or another, starts from that state.

The prompts. In Tactet, a prompt is a named object that holds a system text, a user text and the message history with an LLM. The history is kept in a model‑neutral format, so the next agent can continue it with a different model. An agent can use multiple prompts, and each prompt has a name and a scope.

The variables. The conversation variables that every agent in the conversation can read and write, plus each agent’s own variables. An agent stores information that later agents will need in a conversation variable. Conversation variables last for the conversation, and the memory command gives agents long‑term memory.

A conversation also keeps additional internal information for showing the conversation history and restoring an agent that is waiting for user input.


## Prompts carry the exchange

A prompt is what an llm command sends to a model: a system text, a user text, and the message history of the exchange so far. Each prompt has a scope that determines how long its history lasts and which agents share it.

conversation (the default). One history for the whole conversation, shared by every agent that has a prompt with the same name. A second agent can see what was said to the first.

agent. The agent’s own history for the whole conversation. Other agents in the same conversation cannot see it.

local. A history for one run, empty at the start of every run. Use it for one-time tasks, such as classifying or summarizing, where earlier runs should not affect the answer.

Each prompt has a name, and that name connects agents. A second agent continues the first agent’s exchange only when its prompt has the same name and uses the conversation scope. A prompt with a different name starts its own history. Prompts explains how prompts are written and evaluated.


## Agree on names

Agents build on each other without prewiring: no agent names another agent. What they share is names: the prompt name that continues the exchange, and the conversation variables that pass one agent’s findings to the next. The system does not enforce these names, so an enterprise must agree on them before its agents can work together.

A naming scheme can be short: one standard prompt name, such as chat, for every agent’s exchange with the user, and one name for each item agents pass to each other, such as conv.trip, conv.customer, or conv.order, along with what it holds. An agent that follows the scheme fits into any conversation in the account. An agent that invents its own names starts with nothing and leaves nothing the next agent can find. See Agree on names in the documentation.


## A follow-up can go to a different agent

A follow-up in a conversation is searched like a new request. If it belongs to another agent, that agent runs next with the conversation’s state already in place. If no agent matches a follow-up, the user is told that nothing matched.

The Tactet UI is a reference implementation. Developers and administrators work in it: it is where agents are built, tested and published, and where the account is run. For end users, build a UI of your own, shaped to how your organization uses its agents and carrying your own brand. An AI coding assistant can write it from the agent server’s API; see Build your own UI. Users who reach agents from a chat app or an agent harness need no new UI: each user creates an integration token in the Tactet UI and gives it to the bot or the harness. You can still build a UI for them.

The client always decides which agent runs next. An agent cannot run another agent. A request with several parts is coordinated from outside: an agent harness with the Tactet skill splits the request, sends each part through search and execAgent, and combines the results into one answer. Parts that build on each other run in order in the same conversation. Parts that do not depend on each other run in parallel, each in a conversation of its own. See Agents building on each other.

Live demo


## Ask for something, then follow up

The Chat with agents demo runs in a live Tactet account with 200 agents, from human resources and finance to engineering and sales. Ask for something, then ask a follow-up and watch the conversation move to another agent that knows what the first one found. Each request runs the agent that search finds, or the demo says that nothing matched.


## Where to read more

Conversation state covers what is saved and when. Agents building on each other covers who decides what runs next, and Prompts covers scope and the prompt name. In the REST API, running agents covers the `execAgent` call and conversations covers listing, renaming, pinning and deleting.
