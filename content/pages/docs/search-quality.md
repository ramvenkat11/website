# Search quality

Search has to find the right agent for each user request. There can be thousands of agents, because each Tactet agent is focused on a single task. This page explains why Tactet uses a semantic search index to do that, how we test the search, and what the tests show.

## Why keyword search does not work

Keyword search matches words rather than interpreting meaning, context, or intent. It can miss relevant results that use synonyms, paraphrases, or related concepts, and return irrelevant results when a word has multiple meanings. For conceptual or natural-language queries, it often has lower recall than semantic search.

Keyword search is built into Claude. Claude's tool search tool uses regex or BM25 to find a tool when there are too many tools to load into the model's context.

## Why selection by an LLM does not scale

A platform can give a model every agent's description and let the model choose. A model understands meaning, but it cannot scale beyond a small number of agents. Independent studies have measured the drop on lists of tools, which a model selects in the same way as agents.

- The LongFuncEval study found that performance drops by up to 85%: "we observe a performance drop of 7% to 85% as the number of tools increases."
- The RAG-MCP study gave the model every tool description, and the model selected the right tool 13.62% of the time.
- The MTU-Bench study reports the same decline as the number of tools increases.

Even for a small set of agents, selection by an LLM spends tokens on the whole list for every request, and typically takes several seconds.

## Semantic search

Tactet builds an index on the meaning of each agent's description. A request is compared against this index to pick the right agent. Search takes under a second to respond with the results.

## How we test search

We built seven catalogs of agents. Each agent has a title and a description of two to five sentences.

| Catalog | What it imitates | Agents | Requests |
|---|---|---|---|
| A university | One campus: admissions, financial aid, degree audits, research compliance, facilities | 50 | 500 |
| A clinic group | A group of medical clinics: front desk, insurance and billing, orders, clinical quality and compliance | 50 | 500 |
| A software company | The internal agents of one software company | 100 | 2,000 |
| A large corporation | The departments of one large corporation | 100 | 1,000 |
| A retailer | A retailer's supply chain and merchandising | 100 | 1,000 |
| Fifty business areas | 50 different kinds of organization, 20 agents each | 1,000 | 10,000 |
| A general internet assistant | 25 areas of everyday life, 500 domains, 20 agents each | 10,000 | 29,959 |

- A first LLM writes the agents: name, title and description. It also writes a set number of requests for each agent, as an end user would ask them. Many are made hard on purpose: they mention something that belongs to one agent while asking for what another agent does.
- Every request is sent to the live search service, with the code and the settings we ship. Search returns zero, one, two or three agents for a request.
- When search's answer differs from the first LLM's answer, we let a second frontier LLM from a different vendor pick the right answer.
- We report each catalog separately. The catalogs differ on purpose in how much their agents overlap, so we do not add them into one figure.

## Test results

Every percentage is a share of all the requests sent to that catalog. Recall is the share of requests with the right agent in the result.

| Catalog | Agents | How much the agents overlap | Right agent in the result | Right agent first | Right agent second | Right agent third | Right agent not returned |
|---|---|---|---|---|---|---|---|
| A university | 50 | Low | 98.0% | 93.6% | 3.8% | 0.6% | 2.0% |
| A clinic group | 50 | Medium | 97.6% | 92.0% | 5.0% | 0.6% | 2.4% |
| A software company | 100 | Medium | 97.8% | 91.7% | 4.7% | 1.5% | 2.2% |
| A large corporation | 100 | Medium | 96.1% | 89.5% | 5.0% | 1.6% | 3.9% |
| A retailer | 100 | High | 96.0% | 87.2% | 7.7% | 1.1% | 4.0% |
| Fifty business areas | 1,000 | High | 95.7% | 89.3% | 5.2% | 1.3% | 4.3% |
| A general internet assistant | 10,000 | Very high | 88.2% | 73.0% | 11.0% | 4.2% | 11.8% |

## What the results show

- How much the agents overlap decides the results, not how many agents there are. The 1,000 agents of fifty unrelated businesses score like a catalog of 100.
- Recall degrades only marginally: it does not go below 88% even at 10,000 agents. This is the primary difference between selection by an LLM and our search.
- Overlap costs position before it costs recall. As agents overlap more, the right agent moves to second or third place more often than it drops out of the result.

> NOTE, NOT ON THE PAGE. Section "What the results show" above.

> NOTE, NOT ON THE PAGE. "Score like a catalog of 100": fifty business areas 95.7% in the result and 89.3% first; the three 100-agent catalogs run 96.0% to 97.8% and 87.2% to 91.7%.

> NOTE, NOT ON THE PAGE. "Position before recall": from the university to the retailer, right agent first falls 6.4 points and recall 2.0. From the university to 10,000 agents, first falls 20.6 points and recall 9.8.

> NOTE, NOT ON THE PAGE. Removed "In the vast majority of cases, the right agent comes first": it does not hold at 10,000 agents (73.0%).

## How many agents search returns

Search returns one agent when it is sure, and two or three when it is not. Every percentage is a share of all the requests sent to that catalog.

| Catalog | Agents | One agent returned | Two agents returned | Three agents returned | No agent returned |
|---|---|---|---|---|---|
| A university | 50 | 77.6% | 9.0% | 13.4% | 0.0% |
| A clinic group | 50 | 67.4% | 16.6% | 16.0% | 0.0% |
| A software company | 100 | 67.8% | 12.5% | 19.6% | 0.1% |
| A large corporation | 100 | 70.7% | 13.0% | 15.5% | 0.8% |
| A retailer | 100 | 59.3% | 19.0% | 21.6% | 0.1% |
| Fifty business areas | 1,000 | 59.5% | 12.7% | 27.8% | 0.0% |
| A general internet assistant | 10,000 | 32.7% | 13.2% | 54.1% | 0.1% |

- How often search returns a single agent follows how much the agents overlap, not how many there are. The retailer, with 100 agents, and the fifty business areas, with 1,000, both get a single agent for about 59% of requests.
- On every catalog, search returns two agents for 9% to 19% of requests. What changes is how often it returns three: 13% on the easiest catalog, 54% on the hardest.

> NOTE, NOT ON THE PAGE. Section "How many agents search returns", added 2026-12-03. The table is from Ram's md. Each row adds up to 100%. The two bullets that came with it restated the table ("a single agent for 59% to 78%", "three agents for 54%"); they are replaced by two observations. Single agent by overlap: Low 77.6%; Medium 67.4% to 70.7%; High 59.3% and 59.5%; Very high 32.7%. Two agents: 9.0% to 19.0% on all seven catalogs, 12.7% at 1,000 agents and 13.2% at 10,000. Three agents: 13.4% to 54.1%.

> NOTE, NOT ON THE PAGE. Section "How many agents search returns" above. Source: ~/IdeaProjects/website/content/search_10000_and_three_results.md, table "How often each number of results is shown", at showOneGap 1.7 and showTwoGap 1.0. "Two agents returned" = its "one or two only" column minus "third added when close". "No agent returned" = 100% minus one and two-or-three; it matches the first column of the next section's table.

## When search does not return the right agent

Search fails to find the right agent in a small percentage of cases, as the last column of the previous table shows. This section expands on that column to show what search returns in those cases.

| Catalog | No agent returned | One agent returned, wrong | Two agents returned, both wrong | Three agents returned, all wrong | Total |
|---|---|---|---|---|---|
| A university | 0.0% | 1.2% | 0.0% | 0.8% | 2.0% |
| A clinic group | 0.0% | 1.0% | 0.0% | 1.4% | 2.4% |
| A software company | 0.1% | 1.1% | 0.2% | 0.8% | 2.2% |
| A large corporation | 0.8% | 1.4% | 0.4% | 1.3% | 3.9% |
| A retailer | 0.1% | 1.4% | 0.2% | 2.3% | 4.0% |
| Fifty business areas | 0.0% | 0.4% | 0.3% | 3.6% | 4.3% |
| A general internet assistant | 0.1% | 1.3% | 0.7% | 9.7% | 11.8% |

- Search almost never returns nothing for a request that has an agent.
- A single wrong agent stays at about 1% of requests on every catalog, whatever the size.
- What grows with size and overlap is the miss with three agents returned. For those requests, search has already shown that it is unsure by returning a choice.

> NOTE, NOT ON THE PAGE. Section "When search does not return the right agent" above.

> NOTE, NOT ON THE PAGE. "About 1%": the column "One agent returned, wrong" runs 0.4% to 1.4%.

> NOTE, NOT ON THE PAGE. The old bullet "most misses happen when search returns three agents" is true only for the two largest catalogs (3.6 of 4.3 and 9.7 of 11.8). On the university and the software company a single wrong agent is the larger share.

## How search scales with catalog size

To see what size alone does, we cut the general internet assistant catalog down to 2,000, 3,000 and so on up to 9,000 agents. Each size was sent the requests of its own agents. The agents, the requests and the settings are the same at every size.

[Figure: line chart, catalog size from 2,000 to 10,000 agents against percentage of requests. Three lines: Right agent in the result; Right agent first; One agent returned, wrong.]

- There is no cliff. The results fall smoothly, and each extra 1,000 agents costs less than the one before.
- A larger catalog makes search more cautious, not more often wrong. Search returns two or three agents more often, and the share of requests that get a single wrong agent stays almost flat.
- Size is only half of the story. At 2,000 agents this catalog is already well below the 1,000-agent business catalog. That difference is about half of the gap at 10,000, and it comes from the kind of catalog: the same jobs repeated on different subjects.

> NOTE, NOT ON THE PAGE. Section "How search scales with catalog size" above.

> NOTE, NOT ON THE PAGE. "Costs less than the one before": right agent first falls 1.8 points from 2,000 to 3,000 agents and 0.5 from 9,000 to 10,000.

> NOTE, NOT ON THE PAGE. "More cautious": one agent returned for 46.1% of requests at 2,000 agents and 32.7% at 10,000; three agents for 38.9% and 54.1%. A single wrong agent: 1.1% to 1.3% of requests at every size (the bottom line of the chart).

> NOTE, NOT ON THE PAGE. "About half of the gap": fifty business areas 89.3% first; this catalog 81.0% at 2,000 agents and 73.0% at 10,000. 8.3 of the 16.3 points are there at 2,000. The source file adds that the two catalogs also differ in who wrote the requests, and that these causes have not been fully separated.

## How fast search is

We timed 100 requests on each catalog, one at a time. Each time is the round trip from a machine on the east coast of the United States, outside the cloud provider's network, to the search service and back.

| Catalog | Agents | Median | 90th percentile | 95th percentile | 99th percentile | Slowest |
|---|---|---|---|---|---|---|
| A university | 50 | 328 ms | 389 ms | 402 ms | 523 ms | 529 ms |
| A clinic group | 50 | 311 ms | 368 ms | 377 ms | 397 ms | 411 ms |
| A software company | 100 | 335 ms | 396 ms | 417 ms | 428 ms | 451 ms |
| A large corporation | 100 | 316 ms | 394 ms | 403 ms | 432 ms | 461 ms |
| A retailer | 100 | 320 ms | 396 ms | 411 ms | 438 ms | 449 ms |
| Fifty business areas | 1,000 | 430 ms | 514 ms | 532 ms | 542 ms | 542 ms |
| A general internet assistant | 10,000 | 786 ms | 922 ms | 934 ms | 999 ms | 1,075 ms |

- Up to 100 agents, the size of the catalog makes no difference: about a third of a second.
- At 1,000 agents a search takes about 0.1 seconds longer, and at 10,000 agents about half a second longer.
- With 100 requests per catalog, the 99th percentile is the second-slowest request, so it is a rough figure.

> NOTE, NOT ON THE PAGE. Section "How fast search is", added 2026-12-03. Measured 10:47-10:51 on s2otest, Spanner at 1,000 processing units, production's search statement for each size (every row under 200 agents, candidates first at 200 and above). The round trip went from Ram's machine straight to Spanner; it does NOT include our API server's own work (licence check, metering, Cloud Run), which has never been measured. Time inside Spanner alone, median: 155-192 ms up to 100 agents, 240 ms at 1,000, 598 ms at 10,000. Every timing: s2oserver tests/searchruns/redo/latency1000_<catalog>.jsonl. Percentiles are nearest-rank.

## Search within a tag

A tag groups agents, and a search can be limited to one tag. We tested what that does to the results on the two largest catalogs.

We gave each agent in a catalog a tag. Every request was then sent to the live search service and searched only the tag of the agent it was written for, the way an application that serves one part of the catalog would search. The comparison is the same requests without tags.

- **Fifty business areas** (1,000 agents): one tag per business, so 50 tags of 20 agents each.
- **A general internet assistant** (10,000 agents), tested twice: one tag per area, so 25 tags of about 400 agents each, and then one tag per domain, so 500 tags of 20 agents each.

Fifty business areas, 1,000 agents:

|  | Without tags | One tag per business |
|---|---|---|
| Right agent in the result | 95.7% | 99.8% |
| Right agent first | 89.3% | 98.1% |
| One agent returned | 59.5% | 87.5% |
| Two agents returned | 12.7% | 7.7% |
| Three agents returned | 27.8% | 4.8% |
| One agent returned, wrong | 0.4% | 0.1% |

A general internet assistant, 10,000 agents:

|  | Without tags | One tag per area (about 400 agents) | One tag per domain (20 agents) |
|---|---|---|---|
| Right agent in the result | 88.2% | 92.8% | 96.5% |
| Right agent first | 73.0% | 79.4% | 87.2% |
| One agent returned | 32.7% | 41.1% | 58.9% |
| Two agents returned | 13.2% | 14.8% | 15.3% |
| Three agents returned | 54.1% | 43.9% | 25.5% |
| One agent returned, wrong | 1.3% | 1.1% | 0.9% |

### How tags help

- In a catalog that serves several businesses, most wrong answers are another business’s agent. In the fifty business areas catalog, 88% of the wrong first agents belonged to another business. A tag per business takes them out of the search.
- Distinct agents matter more than a small tag. Both tests end with 20 agents in a tag. The 20 agents of one business do different jobs, and the tag removes nearly all the errors. The 20 agents of one internet domain do the same kinds of job on nearly identical material, and choosing between them stays hard.
- A tag does not have to be small to help. A tag of about 400 agents recovers about half of what a tag of 20 agents recovers.
- Within a tag, search is sure more often and wrong less often. It returns a single agent far more often, so fewer users are asked to choose, and a single wrong agent becomes rarer.

> NOTE, NOT ON THE PAGE. Section "How tags help" above.

> NOTE, NOT ON THE PAGE. "88%": server repository, docs/searchtests/results/web10000.md: on the fifty business areas catalog 12% of wrong first agents are from the right agent's own business. Measured as marked, without tags.

> NOTE, NOT ON THE PAGE. "About half": right agent first 73.0% without tags, 79.4% with a tag per area, 87.2% with a tag per domain (6.4 of 14.2 points). Recall 88.2%, 92.8%, 96.5% (4.6 of 8.3 points).

> NOTE, NOT ON THE PAGE. Removed the figures "0.7%" and "4.0%" (wrong, of the times one agent is returned): the tables on the page show the share of all requests, so the bullet now gives no figure.

> NOTE, NOT ON THE PAGE. Removed "Its users cannot reach the agents of other domains": you asked on 2026-12-01 to take the limitations of tags out.

## Across languages

We ran the large corporation catalog in five languages: Spanish, German, French, Mandarin and Japanese. An LLM translated every agent's title and description and every request. We also tried a few pairs of languages that are spoken side by side in the same region, in different parts of the world.

| Catalog language | Request language | Right agent in the result | Right agent first | Right agent second | Right agent third | Right agent not returned | Unrelated requests refused |
|---|---|---|---|---|---|---|---|
| English | English | 96.1% | 89.5% | 5.0% | 1.6% | 3.9% | 100% |
| Spanish | Spanish | 94.7% | 85.4% | 6.9% | 2.4% | 5.3% | 90.2% |
| German | German | 93.7% | 86.9% | 4.6% | 2.2% | 6.3% | 85.4% |
| French | French | 95.4% | 86.9% | 7.1% | 1.4% | 4.6% | 68.3% |
| Mandarin | Mandarin | 95.5% | 88.4% | 5.7% | 1.4% | 4.5% | 85.4% |
| Japanese | Japanese | 95.0% | 86.2% | 7.3% | 1.5% | 5.0% | 75.6% |
| English | Spanish | 94.6% | 86.3% | 6.3% | 2.0% | 5.4% | 100% |
| Spanish | English | 87.8% | 80.8% | 5.9% | 1.1% | 12.2% | 100% |
| English | German | 94.6% | 86.7% | 5.7% | 2.2% | 5.4% | 100% |
| German | English | 88.2% | 80.9% | 5.3% | 2.0% | 11.8% | 100% |
| German | French | 91.0% | 82.9% | 5.9% | 2.2% | 9.0% | 100% |
| French | German | 92.4% | 84.0% | 7.1% | 1.3% | 7.6% | 97.6% |
| French | Spanish | 92.6% | 83.8% | 6.9% | 1.9% | 7.4% | 100% |
| Spanish | French | 91.7% | 84.7% | 5.7% | 1.3% | 8.3% | 100% |
| Mandarin | Japanese | 93.6% | 85.0% | 6.5% | 2.1% | 6.4% | 100% |
| Japanese | Mandarin | 94.0% | 86.1% | 6.3% | 1.6% | 6.0% | 97.6% |

- A catalog searched in its own language scores close to English: recall is within about two and a half points.
- The language of the catalog matters more than the language of the request. An English catalog asked in Spanish or German does as well as a Spanish or German catalog asked in its own language. A Spanish or German catalog asked in English loses six to seven points of recall.
- Two languages other than English can be mixed. A catalog asked in a neighboring language loses one to three points of recall against the same catalog asked in its own language.
- Unrelated requests get through more often when a catalog in a language other than English is asked in that language.

> NOTE, NOT ON THE PAGE. Section "Across languages" above.

> NOTE, NOT ON THE PAGE. The English row reuses the large corporation row of the first table (96.1%, 89.5%, 5.0%, 1.6%, 3.9%), by Ram's decision of 2026-12-02. The language test also ran English again (95.7%, 88.6%, in content/search_testing_method.md); that run is not shown. The 100% refused comes from that separate run (41 requests). "About two and a half points": 93.7% to 95.5% against 96.1%.

> NOTE, NOT ON THE PAGE. Column "Recall" renamed "Right agent in the result" to match the first table. "Recall" is now defined once, under Test results.

> NOTE, NOT ON THE PAGE. "Six to seven points": 94.6% against 87.8% and 88.2%. "One to three points": 1.0 to 3.0 across the six rows of non-English pairs.

> NOTE, NOT ON THE PAGE. Unrelated requests: 68.3% to 90.2% refused against 100% in English. Only 41 requests, so each one is 2.4 points.

## What the results mean for your agents

The sections above say what search does. This section says what to do about it when you build a catalog of agents and decide how users reach them.

### The number of results is search’s confidence

When search returns one agent, that agent is right about 98 times in 100 on the business catalogs, and 96 times in 100 at 10,000 agents. When search returns two or three agents, the right agent is usually among them, but on the business catalogs it is first only about three times in four.

So the search behavior (see Search settings) is the main control over how often a wrong agent runs:

- **Run the best match** (the default) never asks the user to choose. It runs a wrong agent for 6% to 13% of requests on the business catalogs.
- **Run only a lone match** runs a wrong agent for at most 1.4% of requests on every catalog, 10,000 agents included. The user chooses for 22% to 41% of requests on the business catalogs.

Run only a lone match where a wrong run is costly, such as when the agent takes an action.

### One agent that takes the subject beats many look-alike agents

Agents that do the same job on different subjects are the ones search confuses. Before publishing one agent for each product line, region or brand, consider a single agent that takes the subject from the request. Where separate agents are needed, see Overlapping agents.

### Tag along the line that separates users

A tag pays most when it separates agents that do similar jobs for different users. When one account serves several businesses, business units or applications, give each its own tag, and have its UI, skill or client search that tag.

### Let agents turn away requests outside their job

A business catalog in English refuses 98% to 100% of requests about something else entirely. A very large catalog of broad agents refuses almost none of them, and a catalog asked in its own language other than English refuses fewer. For these catalogs, write each agent to recognize a request outside its job and say so.

### Describe agents in English when users ask in several languages

The language of the catalog matters more than the language of the request, so an English catalog serves users in other languages best. We tested this on one catalog, with Spanish and German.

> NOTE, NOT ON THE PAGE. Section "What the results mean for your agents" above.

> NOTE, NOT ON THE PAGE. Single result right: 100 minus (one agent returned, wrong) divided by (one agent returned). University 98.5, clinic group 98.5, software company 98.4, large corporation 98.0, retailer 97.6, fifty business areas 99.3, 10,000 agents 96.0.

> NOTE, NOT ON THE PAGE. First of two or three is right: 71% to 79% on the business catalogs, 62% at 10,000 agents. Right agent among the two or three: 90% to 97% on the business catalogs, 85% at 10,000.

> NOTE, NOT ON THE PAGE. Run the best match runs a wrong agent: 6.4% to 12.7% on the business catalogs, 27% at 10,000. Run only a lone match: 0.4% to 1.4%. User chooses: 22.4% to 40.6%, and 67% at 10,000.

> NOTE, NOT ON THE PAGE. Removed the example "track promise-to-pay dates..." and "a mobile operator's collections agent chosen for a dental group's request": I found no source for either.

> NOTE, NOT ON THE PAGE. Removed "name the subject in the title and in the first sentence of the description": not tested. The page now points to "Overlapping agents" in Describing an agent.

> NOTE, NOT ON THE PAGE. Refusals: 98% to 100% on the business catalogs, 6.1% at 2,000 agents and 0.5% from 6,000 up on the general internet assistant (content/search_10000_and_three_results.md). The page has no table for these.

## Future direction

We will keep improving our indexing and search techniques, for both search results and speed, and we will update this page with new results. We will also add search parameters that let users balance precision against recall.

## Sources

- "RAG-MCP: Mitigating Prompt Bloat in LLM Tool Selection via Retrieval-Augmented Generation", arXiv 2505.03275, 2025. Measures how a model's tool selection falls when the model is given every tool description.
- "LongFuncEval: Measuring the effectiveness of long context models for function calling", arXiv 2505.10570, 2025. Measures the drop in function calling as the number of tools increases.
- "MTU-Bench: A Multi-granularity Tool-Use Benchmark for Large Language Models", arXiv 2410.11710, 2024. Reports declines in tool use as the number of tools increases.
