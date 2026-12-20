# Tactet search compared with a premier model

Can Tactet's search pick agents as well as a premier LLM that reads the whole catalog? This page
describes how we tested that and what we found. The tests are synthetic: the catalogs and the
requests were written for the test. Figures are as of 2026-12-16.

---

## The catalogs

We tested nine catalogs, from 50 to 10,000 agents.

| Catalog | Agents | What it imitates | Description length (words) |
|---|---|---|---|
| Campus | 50 | One campus: admissions, financial aid, degree audits, research compliance, facilities | 50-82 |
| Clinic | 50 | A group of medical clinics: front desk, insurance and billing, orders, clinical quality and compliance | 19-34 |
| Retailer 100 | 100 | A large US retailer, all its departments | 25-69 |
| Supply chain 100 | 100 | A retailer's supply chain and merchandising | 9-13 |
| Large corporation | 100 | One large corporation, all its departments | 9-33 |
| Software company | 100 | One software company, all its internal teams | 48-68 |
| Retailer 500 | 500 | A large US retailer, all its departments | 15-80 |
| Retailer 1,000 | 1,000 | A large US retailer, all its departments | 10-80 |
| A general internet assistant | 10,000 | An assistant for the public, from travel and health to personal finance and software | 12-50 |

Each agent has a title and a description, like a real published agent. In the Software company
catalog the title is the agent's short name.

### The Retailer catalogs

The three Retailer catalogs cover the whole business of a large US retailer: buying, inventory
planning, distribution centers, transportation, stores, pricing and promotions, online orders,
customer service, finance, HR, marketing, real estate, IT support, legal, payments, a marketplace for
outside sellers, fresh food and sustainability.

Their descriptions were written with Claude models. Each one follows the same rules:

- **One task.** A description names one business task, not several.
- **What it acts on, and whose side it is on.** "Purchase orders we place with vendors" and
  "orders customers place with us" are different things, and the description says which one
  it means.
- **What it does not do.** Many descriptions end with what the agent does not handle, such as
  "It does not create new purchase orders".

Every description then went through two checks by Google's Gemini 4 Hydrogen:

1. **Clarity.** Gemini read each description on its own. It failed the description if the task,
   the thing it acts on or the side was missing, if the description could be read as two
   different tasks, or if it held more than one task.
2. **Overlap.** For each agent, Gemini looked at the 10 agents with the most similar descriptions.
   It tried to write a request that would be a core job of both. A pair overlaps when Gemini found
   such a request twice, from each side or in two separate checks.

Failed descriptions were rewritten and the whole catalog was checked again. We repeated this until
every description passed both checks.

### The general internet assistant

The 10,000-agent catalog covers 25 areas, such as travel, health, personal finance and software,
with 20 domains in each area and 20 agents in each domain. We did not run the overlap check on it.

### The other catalogs

The other five catalogs were written earlier, without these rules, and were not rewritten. Many of
their agents overlap: a third to two thirds of the agents share a core job with another agent. We ran
the same overlap check on them to measure it.

## The requests

Each catalog has about 1,000 requests (980 to 1,000). OpenAI's gpt-5.2 wrote them without seeing
any agent. It was given only the one line in the "What it imitates" column. It first listed about
50 kinds of people who would use an internal assistant there, such as a store manager or a
financial aid officer. It then wrote 20 requests for each of them, in their own words.

Because the writer never saw the catalog, the requests do not borrow wording from the descriptions.
Some ask for things no agent in the catalog does. The two smaller Retailer catalogs share the
Retailer 1,000 requests.

The 996 requests for the general internet assistant were written the same way by OpenAI's
gpt-6.1-terra, as people using a public assistant.

## The comparison

For every request, two answers were compared:

- **Tactet search** returned the one agent it picked, or no agent when it found that none of the
  catalog's agents can handle the request.
- **Anthropic's Fable 5.2** read every title and description in the catalog and named the one agent
  that fits the request best, or answered that no agent fits. For the 10,000-agent catalog, Fable
  received the whole catalog and all 996 requests in one call.

Where the two answers differed, OpenAI's gpt-5.2 judged them. For each agent either side named, it
saw the request and that agent's title and description, and answered whether the agent does the
main part of what the request asks. An answer counts as better when gpt accepted it and rejected
the other one. When it accepted both or rejected both, the two answers count as equally good.

All requests in each catalog are counted, including those that no agent fits.

## Results

Catalogs are in order of size. "Agents that overlap" is the share of the catalog's agents that
share a core job with at least one other agent; the number of overlapping pairs is in brackets.
The columns from "Same agent" on add up to 100%, with "Equal in all" the sum of the three before it.

| Catalog | Agents | Agents that overlap (pairs) | Same agent | Both said no agent fits | Different answers, judged equal | Equal in all | Search answer was better | Fable answer was better | Total |
|---|---|---|---|---|---|---|---|---|---|
| Campus | 50 | 36% (13) | 61.1% | 8.9% | 9.6% | **79.6%** | 13.5% | 6.9% | 100% |
| Clinic | 50 | 66% (22) | 56.2% | 16.9% | 7.9% | **81.0%** | 10.1% | 8.9% | 100% |
| Retailer 100 | 100 | 0% (0) | 36.4% | 39.1% | 1.7% | **77.2%** | 8.2% | 14.6% | 100% |
| Supply chain 100 | 100 | 45% (28) | 28.6% | 34.4% | 3.9% | **66.9%** | 13.0% | 20.1% | 100% |
| Large corporation | 100 | 59% (47) | 43.8% | 24.4% | 5.9% | **74.1%** | 15.1% | 10.8% | 100% |
| Software company | 100 | 36% (21) | 30.4% | 38.0% | 3.0% | **71.4%** | 13.5% | 15.1% | 100% |
| Retailer 500 | 500 | 0% (0) | 48.4% | 22.0% | 4.4% | **74.8%** | 12.0% | 13.2% | 100% |
| Retailer 1,000 | 1,000 | 0% (0) | 51.9% | 17.3% | 6.0% | **75.2%** | 11.8% | 13.0% | 100% |
| A general internet assistant | 10,000 | not checked | 34.7% | 19.8% | 15.1% | **69.6%** | 17.3% | 13.1% | 100% |

The same results, as search's answer compared with Fable's:

| Catalog | As good | Better | Worse | Total |
|---|---|---|---|---|
| Campus | 79.6% | 13.5% | 6.9% | 100% |
| Clinic | 81.0% | 10.1% | 8.9% | 100% |
| Retailer 100 | 77.2% | 8.2% | 14.6% | 100% |
| Supply chain 100 | 66.9% | 13.0% | 20.1% | 100% |
| Large corporation | 74.1% | 15.1% | 10.8% | 100% |
| Software company | 71.4% | 13.5% | 15.1% | 100% |
| Retailer 500 | 74.8% | 12.0% | 13.2% | 100% |
| Retailer 1,000 | 75.2% | 11.8% | 13.0% | 100% |
| A general internet assistant | 69.6% | 17.3% | 13.1% | 100% |

## What this shows

- Search's answer was as good as or better than Fable's on 79.9% to 93.1% of the requests, and on
  85% or more in seven of the nine catalogs. Fable read every agent description for every request.
- Catalog size did not lower it: the Retailer catalogs score about the same at 100, 500 and 1,000
  agents, and the 10,000-agent catalog scored 86.8%.
- Overlapping agents did not lower it either. Search did best against Fable on the Campus, Clinic and
  Large corporation catalogs, where a third to two thirds of the agents overlap.

## What a premier model would cost per search

To pick an agent the way Fable did in this test, a premier model has to read the whole catalog for
every request. At Anthropic's published prices for Fable 5.2 ($8 per million input tokens and $40
per million output tokens), one search costs:

| Catalog | Agents | Catalog size | Cost per search |
|---|---|---|---|
| Retailer 100 | 100 | 9,303 tokens | $0.08 |
| Retailer 1,000 | 1,000 | 62,345 tokens | $0.51 |
| A general internet assistant | 10,000 | 797,500 tokens | $6.39 |

These are real costs, from Anthropic's own token counts for each catalog.

Prompt caching does not lower these costs for a catalog of agents. The cache matches only an exact
copy of the catalog. Adding an agent, deleting one or changing a description stops it matching, and
the catalog is written again at a higher price than plain input. The cache also expires after
5 minutes without a search, and each access group sees its own list of agents, with its own cache.
A catalog changes all the time, so it cannot count on the cache.

Access groups also change what each request has to contain. A user may only be offered the agents
they are allowed to see, so the application calling the model has to filter the catalog by the
user's access groups, and by tag when a search is limited to one, before it builds every request.
Tactet search applies access groups and tags itself, as part of every search.

## A cheaper model

We repeated the comparison on all nine catalogs with Anthropic's lowest-priced model, Claude Haiku 5.5.
Haiku got the same catalogs, requests and instructions as Fable, and OpenAI's gpt-5.2 judged every
difference the same way. For the 10,000-agent catalog, Haiku, like Fable, received the whole catalog
and all 996 requests in one call.

**Haiku compared with Fable**

| Catalog | Agents | Same agent | Both said no agent fits | Different answers, judged equal | Equal in all | Haiku answer was better | Fable answer was better | Total |
|---|---|---|---|---|---|---|---|---|
| Campus | 50 | 76.8% | 5.3% | 5.5% | **87.6%** | 3.8% | 8.6% | 100% |
| Clinic | 50 | 62.5% | 17.0% | 7.2% | **86.7%** | 4.3% | 9.0% | 100% |
| Retailer 100 | 100 | 35.6% | 45.7% | 1.9% | **83.2%** | 5.6% | 11.2% | 100% |
| Supply chain 100 | 100 | 26.3% | 48.3% | 2.8% | **77.4%** | 8.4% | 14.2% | 100% |
| Large corporation | 100 | 50.7% | 29.6% | 4.1% | **84.4%** | 5.2% | 10.4% | 100% |
| Software company | 100 | 32.9% | 47.7% | 1.9% | **82.5%** | 4.6% | 12.9% | 100% |
| Retailer 500 | 500 | 52.6% | 21.7% | 3.4% | **77.7%** | 7.5% | 14.8% | 100% |
| Retailer 1,000 | 1,000 | 56.7% | 14.8% | 4.9% | **76.4%** | 8.0% | 15.6% | 100% |
| A general internet assistant | 10,000 | 13.6% | 37.9% | 5.9% | **57.4%** | 3.2% | 39.4% | 100% |

**Fable and Haiku, each compared with Tactet search**

| Catalog | Agents | Equally good: Fable | Equally good: Haiku | Search answer was better: Fable | Search answer was better: Haiku | Model's answer was better: Fable | Model's answer was better: Haiku |
|---|---|---|---|---|---|---|---|
| Campus | 50 | 79.6% | 78.1% | 13.5% | 16.4% | 6.9% | 5.5% |
| Clinic | 50 | 81.0% | 77.7% | 10.1% | 13.7% | 8.9% | 8.6% |
| Retailer 100 | 100 | 77.2% | 78.0% | 8.2% | 10.7% | 14.6% | 11.3% |
| Supply chain 100 | 100 | 66.9% | 69.6% | 13.0% | 14.1% | 20.1% | 16.3% |
| Large corporation | 100 | 74.1% | 72.5% | 15.1% | 18.4% | 10.8% | 9.1% |
| Software company | 100 | 71.4% | 68.7% | 13.5% | 18.5% | 15.1% | 12.8% |
| Retailer 500 | 500 | 74.8% | 75.7% | 12.0% | 15.4% | 13.2% | 8.9% |
| Retailer 1,000 | 1,000 | 75.2% | 71.8% | 11.8% | 17.3% | 13.0% | 10.9% |
| A general internet assistant | 10,000 | 69.6% | 41.6% | 17.3% | 48.6% | 13.1% | 9.8% |

**How often Haiku and Fable gave the same answer**

| Catalog | Agents | Same agent | Both said no agent fits | Same answer in all | Different agents | Haiku said none, Fable named an agent | Fable said none, Haiku named an agent | Total |
|---|---|---|---|---|---|---|---|---|
| Campus | 50 | 76.8% | 5.3% | **82.1%** | 9.9% | 1.2% | 6.8% | 100% |
| Clinic | 50 | 62.5% | 17.0% | **79.5%** | 12.6% | 1.5% | 6.4% | 100% |
| Retailer 100 | 100 | 35.6% | 45.7% | **81.3%** | 3.0% | 4.9% | 10.8% | 100% |
| Supply chain 100 | 100 | 26.3% | 48.3% | **74.6%** | 4.3% | 4.3% | 16.8% | 100% |
| Large corporation | 100 | 50.7% | 29.6% | **80.3%** | 8.4% | 1.9% | 9.4% | 100% |
| Software company | 100 | 32.9% | 47.7% | **80.6%** | 3.5% | 3.8% | 12.1% | 100% |
| Retailer 500 | 500 | 52.6% | 21.7% | **74.3%** | 7.7% | 3.6% | 14.4% | 100% |
| Retailer 1,000 | 1,000 | 56.7% | 14.8% | **71.5%** | 10.3% | 5.1% | 13.1% | 100% |
| A general internet assistant | 10,000 | 13.6% | 37.9% | **51.5%** | 8.1% | 38.0% | 2.4% | 100% |

- Up to 1,000 agents, Haiku was a little worse than Fable. Its answer was as good as or better than
  Fable's on 84.4% to 91.4% of the requests, depending on the catalog.
- Up to 1,000 agents, search's answer was better than Haiku's a little more often than it was better
  than Fable's. At 10,000 agents, search's answer was better than Haiku's on 48.6% of the requests,
  against 17.3% for Fable.
- Up to 1,000 agents, Haiku and Fable gave the same answer on 71.5% to 82.1% of the requests. Most of
  the other requests are ones where Haiku named an agent and Fable said no agent fits.
- At 10,000 agents, Haiku answered that no agent fits for 756 of the 996 requests, against 402 for
  Fable and 252 for search. It named an agent for about 30 of every 100 requests at the start of its
  answer, and for 10 of every 100 at the end. Even at the start, that is about half as often as
  Fable. Haiku cannot read 10,000 agent descriptions and pick from them.

At Anthropic's published prices for Haiku 5.5 ($0.10 per million input tokens and $0.50 per million
output tokens for prompts up to 100,000 tokens, five times that above), one search costs:

| Catalog | Agents | Haiku cost per search | Fable cost per search |
|---|---|---|---|
| Retailer 100 | 100 | $0.001 | $0.08 |
| Retailer 1,000 | 1,000 | $0.006 | $0.51 |
| A general internet assistant | 10,000 | $0.40 | $6.39 |

These use the same token counts as the Fable costs above.

## Longer descriptions

The agent descriptions in these tests are short, from 9 to 82 words. Real descriptions can be much
longer, and a longer description can say more exactly what an agent does and does not do.

With Tactet search, a longer description helps search pick the right agent, and the cost and time of
each search stay the same.

A model has to read every description in the catalog for every search. If each description were ten
times longer, the Retailer 1,000 catalog would grow from about 62,000 tokens to about 600,000. That
is close to the size at which Haiku stopped working in our tests, and one search with Fable would
cost about $5 instead of $0.51.

## Search in other languages

We translated the large corporation catalog into Spanish, German, French, Chinese and Japanese:
every agent's title and description, 1,000 requests each written for one agent, and 41 requests
that no agent in the catalog handles. We searched each catalog with requests in its own language,
and across languages in both directions.

A result is right when search returned the agent the request was written for, or another agent
that OpenAI's gpt-5.2 judged able to handle the request.

**Same language**

| Catalog and requests | Right | Wrong | No agent |
|---|---|---|---|
| English | 97.3% | 0.5% | 2.2% |
| Spanish | 97.1% | 1.7% | 1.2% |
| German | 97.0% | 1.3% | 1.7% |
| French | 96.8% | 1.3% | 1.9% |
| Chinese | 97.5% | 1.2% | 1.3% |
| Japanese | 96.5% | 1.0% | 2.5% |

**Across languages**

| Catalog | Requests | Right | Wrong | No agent |
|---|---|---|---|---|
| English | Spanish | 95.2% | 1.3% | 3.5% |
| Spanish | English | 88.9% | 0.6% | 10.5% |
| English | German | 95.2% | 1.0% | 3.8% |
| German | English | 89.2% | 0.5% | 10.3% |
| German | French | 94.2% | 1.1% | 4.7% |
| French | German | 93.5% | 1.1% | 5.4% |
| French | Spanish | 93.0% | 1.7% | 5.3% |
| Spanish | French | 95.4% | 1.5% | 3.1% |
| Chinese | Japanese | 96.0% | 1.7% | 2.3% |
| Japanese | Chinese | 96.2% | 1.9% | 1.9% |

For the 41 requests that no agent handles, search returned no agent in every case, except one
request on the Japanese catalog asked in Chinese.

## How long a Tactet search takes

We timed 100 requests on each catalog, one at a time, from our office network on the East Coast of
the United States.

| Catalog | Agents | Median | 95th percentile | Slowest |
|---|---|---|---|---|
| Campus | 50 | 360 ms | 485 ms | 555 ms |
| Clinic | 50 | 339 ms | 437 ms | 541 ms |
| Retailer 100 | 100 | 339 ms | 416 ms | 478 ms |
| Supply chain 100 | 100 | 340 ms | 462 ms | 525 ms |
| Large corporation | 100 | 346 ms | 487 ms | 559 ms |
| Software company | 100 | 335 ms | 493 ms | 573 ms |
| Retailer 500 | 500 | 370 ms | 480 ms | 528 ms |
| Retailer 1,000 | 1,000 | 373 ms | 473 ms | 509 ms |
| A general internet assistant | 10,000 | 493 ms | 639 ms | 682 ms |

Up to 1,000 agents, a typical search takes about 0.35 seconds. At 10,000 agents it takes about
0.5 seconds, and every one of the 100 requests took less than 0.7 seconds.

## How long a premier model would take per search

Anthropic does not publish response times for Fable 5.2, and we have not timed it through its API,
so these are estimates. Without the cache, the model reads the whole catalog on every request, and
Fable always thinks before it answers.

| Part of one search | 100 agents | 1,000 agents | 10,000 agents |
|---|---|---|---|
| Network and queueing | 0.3-0.5 s | 0.3-0.5 s | 0.3-0.5 s |
| Reading the catalog | about 1 s | 3-5 s | 30-60 s |
| Thinking and the answer, low effort | 2-4 s | 2-4 s | 2-4 s |
| Thinking and the answer, default effort | 10-25 s | 10-25 s | 10-25 s |
| **Total, low effort** | **3-5 s** | **6-10 s** | **33-65 s** |
| **Total, default effort** | **11-27 s** | **13-30 s** | **40-85 s** |

## Limits

- The tests are synthetic. Real catalogs are written by many authors.
- The judge is itself a model. When a person checked a sample of its verdicts, several answers it
  marked as worse were acceptable matches.
