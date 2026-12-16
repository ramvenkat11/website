# Search quality

This page describes our testing methodology for search and the test results. Our primary goal was to compare search's match with a premier LLM's. As of this writing, Fable 5.2 was the most advanced model from Anthropic, and we compared our match against Fable's. GPT 5.2 was the judge. This testing was conducted on December 16, 2026. We will be constantly updating this page with the latest results.

## The catalogs

We compared search with Fable 5.2 on eight catalogs, from 50 to 1,000 agents.

| Catalog | Agents | What it imitates | Description length (words) |
|---|---|---|---|
| Campus | 50 | One campus: admissions, financial aid, degree audits, research compliance, facilities | 50 to 82 |
| Clinic | 50 | A group of medical clinics: front desk, insurance and billing, orders, clinical quality and compliance | 19 to 34 |
| Retailer 100 | 100 | A large US retailer, all its departments | 25 to 69 |
| Supply chain 100 | 100 | A retailer's supply chain and merchandising | 9 to 13 |
| Large corporation | 100 | One large corporation, all its departments | 9 to 33 |
| Software company | 100 | One software company, all its internal teams | 48 to 68 |
| Retailer 500 | 500 | A large US retailer, all its departments | 15 to 80 |
| Retailer 1,000 | 1,000 | A large US retailer, all its departments | 10 to 80 |

Each agent has a title and a description, like a real published agent. In the Software company catalog the title is the agent's short name.

### The Retailer catalogs

The three Retailer catalogs cover the whole business of a large US retailer: buying, inventory planning, distribution centers, transportation, stores, pricing and promotions, online orders, customer service, finance, HR, marketing, real estate, IT support, legal, payments, a marketplace for outside sellers, fresh food and sustainability.

Claude models wrote their descriptions. Each one follows the same rules:

- **One task.** A description names one business task, not several.
- **What it acts on, and whose side it is on.** "Purchase orders we place with vendors" and "orders customers place with us" are different things, and the description says which one it means.
- **What it does not do.** Many descriptions end with what the agent does not handle, such as "It does not create new purchase orders".

Every description then went through two checks by Google's Gemini 4 Hydrogen:

1. **Clarity.** Gemini read each description on its own. It failed the description if the task, the thing it acts on or the side was missing, if the description could be read as two different tasks, or if it held more than one task.
2. **Overlap.** For each agent, Gemini looked at the 10 agents with the most similar descriptions. It tried to write a request that would be a core job of both. A pair overlaps when Gemini found such a request twice, from each side or in two separate checks.

Failed descriptions were rewritten and the whole catalog was checked again. We repeated this until every description passed both checks.

### The other catalogs

The other five catalogs were written earlier, without these rules, and were not rewritten. Many of their agents overlap: a third to two thirds of the agents share a core job with another agent. We ran the same overlap check on them to measure it.

## The requests

Each catalog has about 1,000 requests (980 to 1,000). OpenAI's GPT 5.2 wrote them without seeing any agent. It was given only the one line in the "What it imitates" column. It first listed about 50 kinds of people who would use an internal assistant there, such as a store manager or a financial aid officer. It then wrote 20 requests for each of them, in their own words.

Because the writer never saw the catalog, the requests do not borrow wording from the descriptions. Some ask for things no agent in the catalog does. The two smaller Retailer catalogs share the Retailer 1,000 requests.

## The comparison

For every request, two answers were compared:

- **Tactet search** returned the one agent it picked, or no agent when it found that none of the catalog's agents can handle the request.
- **Anthropic's Fable 5.2** read every title and description in the catalog and named the one agent that fits the request best, or answered that no agent fits.

Where the two answers differed, OpenAI's GPT 5.2 judged them. For each agent either side named, the judge saw the request and that agent's title and description, and answered whether the agent does the main part of what the request asks. An answer counts as better when the judge accepted it and rejected the other one. When the judge accepted both or rejected both, the two answers count as equally good.

The tests have no answer key. Where the two answers agree, they count as equally good and the judge does not look at them.

All requests in each catalog are counted, including those that no agent fits.

## Results

Catalogs are in order of size. "Agents that overlap" is the share of the catalog's agents that share a core job with at least one other agent; the number of overlapping pairs is in brackets. The three columns that follow add up to "Equal in all", and the last three columns add up to 100%.

| Catalog | Agents | Agents that overlap (pairs) | Same agent | Both said no agent fits | Different answers, judged equal | Equal in all | Search's answer was better | Fable's answer was better |
|---|---|---|---|---|---|---|---|---|
| Campus | 50 | 36% (13) | 61.1% | 8.9% | 9.6% | **79.6%** | 13.5% | 6.9% |
| Clinic | 50 | 66% (22) | 56.2% | 16.9% | 7.9% | **81.0%** | 10.1% | 8.9% |
| Retailer 100 | 100 | 0% (0) | 36.4% | 39.1% | 1.7% | **77.2%** | 8.2% | 14.6% |
| Supply chain 100 | 100 | 45% (28) | 28.6% | 34.4% | 3.9% | **66.9%** | 13.0% | 20.1% |
| Large corporation | 100 | 59% (47) | 43.8% | 24.4% | 5.9% | **74.1%** | 15.1% | 10.8% |
| Software company | 100 | 36% (21) | 30.4% | 38.0% | 3.0% | **71.4%** | 13.5% | 15.1% |
| Retailer 500 | 500 | 0% (0) | 48.4% | 22.0% | 4.4% | **74.8%** | 12.0% | 13.2% |
| Retailer 1,000 | 1,000 | 0% (0) | 51.9% | 17.3% | 6.0% | **75.2%** | 11.8% | 13.0% |

The same results, as search's answer compared with Fable's:

| Catalog | As good | Better | Worse |
|---|---|---|---|
| Campus | 79.6% | 13.5% | 6.9% |
| Clinic | 81.0% | 10.1% | 8.9% |
| Retailer 100 | 77.2% | 8.2% | 14.6% |
| Supply chain 100 | 66.9% | 13.0% | 20.1% |
| Large corporation | 74.1% | 15.1% | 10.8% |
| Software company | 71.4% | 13.5% | 15.1% |
| Retailer 500 | 74.8% | 12.0% | 13.2% |
| Retailer 1,000 | 75.2% | 11.8% | 13.0% |

## What the results show

- Search's answer was as good as or better than Fable's on 79.9% to 93.1% of the requests, and on 85% or more in six of the eight catalogs. Fable read every agent description for every request.
- Catalog size did not lower it: the Retailer catalogs score about the same at 100, 500 and 1,000 agents.
- Overlapping agents did not lower it either. Search did best against Fable on the Campus, Clinic and Large corporation catalogs, where a third to two thirds of the agents overlap.

## What a premier model would cost per search

To pick an agent the way Fable did in this test, a premier model has to read the whole catalog for every request. At Anthropic's published prices for Fable 5.2 on December 16, 2026 ($8 per million input tokens and $40 per million output tokens), one search costs:

| Catalog | Agents | Catalog size | Cost per search |
|---|---|---|---|
| Retailer 100 | 100 | about 9,000 tokens | $0.08 |
| Retailer 1,000 | 1,000 | about 57,000 tokens | $0.46 |
| A general internet assistant | 10,000 | about 540,000 tokens | $4.33 |

Each cost includes about 200 output tokens for the model's answer and its thinking.

Prompt caching does not lower these costs. A user may only be offered the agents that the user's [groups] allow, so the list of agents sent with a request depends on who is asking, and on the tag when a search is limited to one. The application that calls the model has to build that list for each request, and each request is charged at the uncached price. Tactet search applies groups and tags itself, as part of every search.

## A catalog of 10,000 agents

We ran the 10,000-agent test a little differently, because sending the whole catalog to Fable on every request would cost too much.

- **The catalog.** A general internet assistant for the public: 25 areas, such as travel, health, personal finance and software, with 20 domains in each and 20 agents in each domain. Descriptions are 12 to 50 words.
- **The requests.** 996 requests, written the same way as for the other catalogs: the writer saw only a one-line description of what the assistant covers, listed 50 kinds of people who would use it and wrote 20 requests for each, in their own words. The writer was OpenAI's GPT 6.1 Terra.
- **The check.** For every request, Tactet search returned one agent or no agent. Where it returned an agent, GPT 5.2 saw the request and that agent's title and description, and answered whether the agent does the main part of what the request asks.

| Of 996 requests | Requests | Share |
|---|---|---|
| Agent returned, judged able to handle the request | 656 | 65.9% |
| Agent returned, judged not able to | 88 | 8.8% |
| No agent returned | 252 | 25.3% |
| **Total** | **996** | **100%** |

When search returned an agent, the judge accepted it for 88.2% of the requests. Where search returned no agent, there is nothing for the judge to check without reading all 10,000 agents.

## Search in other languages

We translated the Large corporation catalog into Spanish, German, French, Chinese and Japanese: every agent's title and description, and 1,000 requests, each written for one agent. We searched each catalog with requests in its own language, and across languages in both directions. A result is right when search returned the agent the request was written for, or another agent that the judge found able to handle the request.

With the catalog and the requests in the same language, search was right for 96.5% to 97.5% of the requests in the five languages, against 97.3% in English. Across languages it was right for 93.0% to 96.2%, with one exception: a Spanish or German catalog asked in English was right for about 89%, because search returned no agent for about 10% of those requests. An English catalog asked in Spanish or German was right for 95.2%. We also sent each catalog 41 requests that no agent handles, and search returned no agent for all of them but one.

## How long a Tactet search takes

We timed 100 requests on each catalog, one at a time, from our office network on the East Coast of the United States.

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

Up to 1,000 agents, a typical search takes about 0.35 seconds. At 10,000 agents it takes about 0.5 seconds, and every one of the 100 requests took less than 0.7 seconds.

## How long a premier model would take per search

These are estimates. Anthropic does not publish response times for Fable 5.2, and we have not timed it yet. Each request is uncached, so the model reads the whole catalog every time, and Fable always thinks before it answers.

| Part of one search | 100 agents | 1,000 agents | 10,000 agents |
|---|---|---|---|
| Network and queueing | 0.3 to 0.5 s | 0.3 to 0.5 s | 0.3 to 0.5 s |
| Reading the catalog | about 1 s | 3 to 5 s | 30 to 60 s |
| Thinking and the answer, low effort | 2 to 4 s | 2 to 4 s | 2 to 4 s |
| Thinking and the answer, default effort | 10 to 25 s | 10 to 25 s | 10 to 25 s |
| **Total, low effort** | **3 to 5 s** | **6 to 10 s** | **33 to 65 s** |
| **Total, default effort** | **11 to 27 s** | **13 to 30 s** | **40 to 85 s** |

## Limits

- The tests are synthetic. Real catalogs are written by many authors.
- The judge is itself a model.
- The 10,000-agent catalog was not compared with Fable, so its results are not in the comparison table.

As we said before, LLMs wrote these descriptions and requests. When we spot-checked a few of the answers that the judge thought search got wrong, we found that search had the better answer in at least 50% of them. We also found that the requests sounded as if an LLM had written them: they were overly complex. We think that in real life, with descriptions and requests written by people, search will perform even better than these results show. Please let us know what you find.
> NOTE, NOT ON THE PAGE. 2026-12-16 (Ram): the page was rewritten from content/search_tests2.md, the new tests of single-result search against a premier model. The lead is Ram's text of 2026-12-16 (grammar tidied), and the models are named on this page at his word the same day: Fable 5.2 (compared), GPT 5.2 (requests and judge), GPT 6.1 Terra (10,000-agent requests), Gemini 4 Hydrogen (description checks), Claude models (Retailer descriptions). Web pages still say "a premier LLM". The caching paragraph is Ram's argument: access groups make every request uncached. The last paragraph is Ram's text. The "Total" columns of the two result tables are left out (always 100%). Cross-language results added the same day as two paragraphs (Ram: "just a short paragraph"); the two tables are in content/search_tests2.md. Catalog sizes 2,000 to 9,000 will not be tested. Not on the page yet: results without the requests that no agent fits (later, if needed); measured response time of the premier model (the table is an estimate). The old page and its data are kept in content/search-quality-old-tests.md.
