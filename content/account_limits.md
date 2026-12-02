# Account limits

Source material for the website. These are the limits a customer meets, as seeded on 2026-12-02.
Each one is a setting we can change without a release, so this page must be checked against the
seeded values before it is published.

"Free" and "Paid" are the two plans. A **member** is anyone in the account: a person, a developer
or a service account. "Per member" means the number is multiplied by the number of members in the
account. "Per user" means each person has their own allowance, whatever the plan.

Paid plans cannot be bought yet, and every fee is $0 for now.

## What an account can hold

| Limit | Free | Paid | What it means |
|---|---|---|---|
| Members | 10 | No limit | How many people, developers and service accounts the account can have. Adding one more is refused. |
| Published agents | 20 | 20 per member | How many agents the account can publish. Publishing one more is refused. |
| Drafts | 10 per user | 100 per user | How many unpublished agent drafts each person can keep. Creating one more is refused. |
| Agents indexed in 92 days | 100 | No limit | How many times a free account can have an agent indexed for search, counted over the last 92 days. This is separate from the monthly indexing allowance below. |
| Integration tokens | 10 per user | 10 per user | How many integration tokens each person can create, for chat integrations and scripts. These tokens do not expire, so the number is capped. |
| Pinned conversations | 25 per user | 25 per user | How many conversations each person can pin. |
| Memories | 100 per user | 500 per user | How many long-term memories an agent keeps for each person. This is not a refusal: when the limit is reached, a new memory replaces the quarter of the memories used least recently. A memory used within the last 30 days counts as recently used. |

## Configuration in an account

| Limit | Free and Paid | What it means |
|---|---|---|
| AI model connections | 25 | How many AI model (LLM) connection settings the account can save. |
| MCP server connections | 25 | How many MCP server connection settings the account can save. |
| API connections | 100 | How many API connection settings the account can save. |
| Database connections | 100 | How many database connection settings the account can save. |
| Prompts per agent | 10 | How many prompts one agent can contain. |
| Prompt length | 20,000 characters | The longest a prompt's system text, user text or document can be. Each of the three is counted separately. |

## How long data is kept

| Data | Free | Paid | What it means |
|---|---|---|---|
| Conversations | 7 days | 90 days | How long a conversation is kept. |
| Reports (activity) | 7 days | 90 days | How far back the reports go. A free account asking for 30 days of reports gets the last 7. |
| Agent version history | 7 days | 90 days | How long a past version of an agent is kept, and so how far back a publish can be rolled back. |
| Audit log | 7 days | 90 days | How long the record of changes made in the account is kept. |

Data older than this is deleted, not hidden.

## Monthly allowances

Calls are counted per calendar month (UTC). A free account's allowance is for the whole account.
A paid account's allowance is per member, and is pooled: what one member does not use, another
can.

| Allowance | Free (per account) | Paid (per member) | What it counts |
|---|---|-------------------|---|
| Agent executions | 300 | 300               | Runs of an agent. |
| Agent indexing | 30 | 30                | Agents indexed so that search can find them. |
| Searches | 300 | 300               | Searches for an agent. |
| AI assistance | 100 | 100               | Help from AI: drafting an agent and answering questions about the documentation. |
| Conversation state | 600 | 600               | Saving and restoring a conversation. A run usually does both, so this is twice the executions. |
| Memory lookups | 300 | 300               | Lookups of long-term memory, at most one per run. |
| Reports | 200 | 1,000             | Report requests. |
| Everything else | 10,000 | 10,000            | All other calls, including every call the web app makes. |

Only the first four are on the pricing page. The other four are there to stop a runaway script,
and are set from the first four so that normal use never reaches them.

**What happens at the limit:**

- **Free:** the account is stopped at its allowance until the next month.
- **Paid:** use past the allowance is charged as overage. The account is stopped at twice its
  allowance, so a runaway script cannot run up an unlimited bill.

## Agent run limits

| Limit | Default | What it means |
|---|---|---|
| Run time | 60 seconds | How long one run of an agent may take. A new draft starts with this; the developer can change it per agent. |
| Run cost | $1.00 | How much AI model spending one run of an agent may use. A new draft starts with this; the developer can change it per agent. |

## Other limits

| Limit | Value | What it means                                                                                                                                 |
|---|---|-----------------------------------------------------------------------------------------------------------------------------------------------|
| Search request length | 200 characters | Only the first 200 characters of a search request are used to find the agent. A request can be up to 1,000 characters, and all of it is kept. |
| Single sign-on | Not available | Not available. Requires enterprise level.                                                                                                     |

## Changes take effect

- **A change to a limit:** reaches every server within 15 minutes.
- **A change of plan, or a suspension being added or lifted:** takes effect within 5 minutes.
