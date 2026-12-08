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
| A university | 50 | Low | 98.0% | 93.8% | 3.4% | 0.8% | 2.0% |
| A clinic group | 50 | Medium | 97.6% | 91.8% | 5.2% | 0.6% | 2.4% |
| A software company | 100 | Medium | 97.8% | 91.5% | 4.8% | 1.5% | 2.2% |
| A large corporation | 100 | Medium | 95.9% | 89.5% | 5.3% | 1.1% | 4.1% |
| A retailer | 100 | High | 95.9% | 87.2% | 7.6% | 1.1% | 4.1% |
| Fifty business areas | 1,000 | High | 95.7% | 89.2% | 5.2% | 1.3% | 4.3% |
| A general internet assistant | 10,000 | Very high | 88.1% | 73.0% | 11.0% | 4.1% | 11.9% |

## What the results show

- How much the agents overlap decides the results, not how many agents there are. The 1,000 agents of fifty unrelated businesses score like a catalog of 100.
- Recall degrades only marginally: it does not go below 88% even at 10,000 agents. This is the primary difference between selection by an LLM and our search.
- Overlap costs position before it costs recall. As agents overlap more, the right agent moves to second or third place more often than it drops out of the result.

> NOTE, NOT ON THE PAGE. Section "What the results show" above.

> NOTE, NOT ON THE PAGE. "Score like a catalog of 100": fifty business areas 95.7% in the result and 89.2% first; the three 100-agent catalogs run 95.9% to 97.8% and 87.2% to 91.5% (updated 2026-12-08).

> NOTE, NOT ON THE PAGE. "Position before recall": from the university to the retailer, right agent first falls 6.6 points and recall 2.1. From the university to 10,000 agents, first falls 20.8 points and recall 9.9.

> NOTE, NOT ON THE PAGE. Removed "In the vast majority of cases, the right agent comes first": it does not hold at 10,000 agents (73.0%).

## How many agents search returns

Search returns one agent when it is sure, and two or three when it is not. Every percentage is a share of all the requests sent to that catalog.

| Catalog | Agents | One agent returned | Two agents returned | Three agents returned | No agent returned |
|---|---|---|---|---|---|
| A university | 50 | 76.4% | 10.2% | 13.4% | 0.0% |
| A clinic group | 50 | 65.4% | 17.6% | 17.0% | 0.0% |
| A software company | 100 | 67.2% | 13.3% | 19.4% | 0.1% |
| A large corporation | 100 | 69.8% | 14.1% | 15.3% | 0.8% |
| A retailer | 100 | 58.7% | 20.3% | 20.9% | 0.1% |
| Fifty business areas | 1,000 | 58.6% | 14.1% | 27.3% | 0.0% |
| A general internet assistant | 10,000 | 31.9% | 15.2% | 52.8% | 0.1% |

- How often search returns a single agent follows how much the agents overlap, not how many there are. The retailer, with 100 agents, and the fifty business areas, with 1,000, both get a single agent for about 59% of requests.
- On every catalog, search returns two agents for 10% to 20% of requests. What changes is how often it returns three: 13% on the easiest catalog, 53% on the hardest.

> NOTE, NOT ON THE PAGE. Section "How many agents search returns", added 2026-12-03. The table is from Ram's md. Each row adds up to 100%. The two bullets that came with it restated the table ("a single agent for 59% to 78%", "three agents for 54%"); they are replaced by two observations. Single agent by overlap: Low 76.4%; Medium 65.4% to 71.2%; High 58.7% and 58.6%; Very high 31.9%. Two agents: 10.2% to 20.3% on all seven catalogs, 14.1% at 1,000 agents and 15.2% at 10,000. Three agents: 13.4% to 52.8%.

> NOTE, NOT ON THE PAGE. Section "How many agents search returns" above. Source: ~/IdeaProjects/website/content/search_10000_and_three_results.md, table "How often each number of results is shown", at showOneGap 1.7 and showTwoGap 1.0. "Two agents returned" = its "one or two only" column minus "third added when close". "No agent returned" = 100% minus one and two-or-three; it matches the first column of the next section's table.

## When search does not return the right agent

Search fails to find the right agent in a small percentage of cases, as the last column of the previous table shows. This section expands on that column to show what search returns in those cases.

| Catalog | No agent returned | One agent returned, wrong | Two agents returned, both wrong | Three agents returned, all wrong | Total |
|---|---|---|---|---|---|
| A university | 0.0% | 1.2% | 0.0% | 0.8% | 2.0% |
| A clinic group | 0.0% | 1.0% | 0.0% | 1.4% | 2.4% |
| A software company | 0.1% | 0.9% | 0.2% | 1.0% | 2.2% |
| A large corporation | 0.8% | 1.5% | 0.6% | 1.2% | 4.1% |
| A retailer | 0.1% | 1.4% | 0.2% | 2.4% | 4.1% |
| Fifty business areas | 0.0% | 0.4% | 0.4% | 3.5% | 4.3% |
| A general internet assistant | 0.1% | 1.2% | 0.9% | 9.7% | 11.9% |

- Search almost never returns nothing for a request that has an agent.
- A single wrong agent stays at or below 1.5% of requests on every catalog, whatever the size.
- What grows with size and overlap is the miss with three agents returned. For those requests, search has already shown that it is unsure by returning a choice.

> NOTE, NOT ON THE PAGE. Section "When search does not return the right agent" above.

> NOTE, NOT ON THE PAGE. "At or below 1.5%": the column "One agent returned, wrong" runs 0.4% to 1.5% (2026-12-08; was "about 1% to 2%", written when the column ran to 2.4%).

> NOTE, NOT ON THE PAGE. The old bullet "most misses happen when search returns three agents" is true only for the two largest catalogs (3.5 of 4.3 and 9.7 of 11.9). On the university and the large corporation a single wrong agent is the larger share.

## How search scales with catalog size

To see what size alone does, we cut the general internet assistant catalog down to 2,000, 3,000 and so on up to 9,000 agents. Each size was sent the requests of its own agents. The agents, the requests and the settings are the same at every size.

[Figure: line chart, catalog size from 2,000 to 10,000 agents against percentage of requests. Three lines: Right agent in the result; Right agent first; One agent returned, wrong.]

- There is no cliff. The results fall smoothly as the catalog grows.
- A larger catalog does not make a single wrong agent more common. It stays at about 1% of requests at every size.
- Size is only half of the story. At 2,000 agents this catalog is already well below the 1,000-agent business catalog. That difference is about half of the gap at 10,000, and it comes from the kind of catalog: the same jobs repeated on different subjects.

> NOTE, NOT ON THE PAGE. Section "How search scales with catalog size" above.

> NOTE, NOT ON THE PAGE. "Fall smoothly": from 2,000 to 10,000 agents, recall goes from 93.0% to 88.1% and right agent first from 81.0% to 73.0%. No step between two sizes is larger than 2 points, so the page says nothing about single steps.

> NOTE, NOT ON THE PAGE. A single wrong agent: 1.0% to 1.2% of requests at every size (the bottom line of the chart). Removed "Search returns two or three agents more often": the new figures by size have no column for how many agents are returned (the run of 2026-11-30 had 46.1% single at 2,000 agents and 32.7% at 10,000).

> NOTE, NOT ON THE PAGE. "About half of the gap": fifty business areas 89.2% first; this catalog 81.0% at 2,000 agents and 73.0% at 10,000. 8.2 of the 16.2 points are there at 2,000. The source file adds that the two catalogs also differ in who wrote the requests, and that these causes have not been fully separated.

## Results by catalog size

The figures behind the chart above. Every percentage is a share of all the requests sent to that size.

| Agents | Requests | Right agent in the result | Right agent first | One agent returned, wrong |
|---|---|---|---|---|
| 2,000 | 5,994 | 93.0% | 81.0% | 1.0% |
| 3,000 | 8,989 | 92.1% | 79.2% | 1.1% |
| 4,000 | 11,984 | 91.1% | 77.5% | 1.2% |
| 5,000 | 14,981 | 90.4% | 76.7% | 1.2% |
| 6,000 | 17,979 | 90.1% | 76.1% | 1.2% |
| 7,000 | 20,974 | 89.6% | 75.2% | 1.2% |
| 8,000 | 23,970 | 89.1% | 74.3% | 1.2% |
| 9,000 | 26,964 | 88.6% | 73.6% | 1.2% |
| 10,000 | 29,959 | 88.1% | 73.0% | 1.2% |

## Search latency

We timed 100 requests on each catalog, one at a time, from a machine on our office network. The office is on the East Coast of the United States, close to the Google Cloud region that hosts the cloud service. We did not measure a search time greater than 0.7 seconds on any catalog, including the catalog of 10,000 agents. During the beta, we claim only that a search takes under a second. At general availability, we will claim a smaller number.

> NOTE, NOT ON THE PAGE. Section "Search latency" added 2026-12-08 (Ram): one paragraph only. Ram removed the longer section "How fast search is" from the docs page on 2026-12-03. Its table and bullets are kept below and are not on the page. "0.7 seconds": the slowest request was 656 ms.

| Catalog | Agents | Median | 95th percentile | Slowest |
| --- | --- | --- | --- | --- |
| A university | 50 | 305 ms | 361 ms | 431 ms |
| A clinic group | 50 | 297 ms | 359 ms | 424 ms |
| A software company | 100 | 312 ms | 360 ms | 373 ms |
| A large corporation | 100 | 314 ms | 394 ms | 442 ms |
| A retailer | 100 | 302 ms | 342 ms | 352 ms |
| Fifty business areas | 1,000 | 386 ms | 503 ms | 536 ms |
| A general internet assistant | 10,000 | 566 ms | 613 ms | 656 ms |

- A typical search takes about 0.3 seconds on a catalog of up to 100 agents, about 0.4 seconds at 1,000 agents and about 0.6 seconds at 10,000.
- Search time grows far more slowly than the catalog. A catalog 100 times larger takes about twice as long to search.
- The times are steady. On every catalog, the slowest of the 100 requests took less than 0.7 seconds.

> NOTE, NOT ON THE PAGE. Section written on the docs page on 2026-12-03 for Ram to keep or drop. Medians: 297 to 312 ms up to 100 agents, 386 ms at 1,000, 566 ms at 10,000 (566 against about 300 is 1.9 times). Slowest request on any catalog: 656 ms. Dropped the bullet about the 99th percentile being a rough figure.

> NOTE, NOT ON THE PAGE. Section "How fast search is", added 2026-12-03. Measured 10:47-10:51 on s2otest, Spanner at 1,000 processing units, production's search statement for each size (every row under 200 agents, candidates first at 200 and above). The round trip went from Ram's machine straight to Spanner; it does NOT include our API server's own work (licence check, metering, Cloud Run), which has never been measured. Time inside Spanner alone, median: 155-192 ms up to 100 agents, 240 ms at 1,000, 598 ms at 10,000. Every timing: s2oserver tests/searchruns/redo/latency1000_<catalog>.jsonl. Percentiles are nearest-rank. The figures in the table were measured again after the search configuration change of 2026-12-03; the details in this note describe the earlier run.

> NOTE, NOT ON THE PAGE. 2026-12-03, Ram: the 90th and 99th percentile columns are removed, and the page says only that the test was run from a machine on our office network. Removed figures (90th and 99th percentile): A university 349 ms and 376 ms; A clinic group 352 ms and 400 ms; A software company 348 ms and 368 ms; A large corporation 329 ms and 351 ms; A retailer 329 ms and 350 ms; Fifty business areas 464 ms and 528 ms; A general internet assistant 600 ms and 632 ms.

## Search within a tag

A tag groups agents, and a search can be limited to one tag. We tested what that does to the results on the two largest catalogs.

We gave each agent in a catalog a tag. Every request was then sent to the live search service and searched only the tag of the agent it was written for, the way an application that serves one part of the catalog would search. The comparison is the same requests without tags.

- **Fifty business areas** (1,000 agents): one tag per business, so 50 tags of 20 agents each.
- **A general internet assistant** (10,000 agents), tested twice: one tag per area, so 25 tags of about 400 agents each, and then one tag per domain, so 500 tags of 20 agents each.

Fifty business areas, 1,000 agents:

|  | Without tags | One tag per business |
|---|---|---|
| Right agent in the result | 95.7% | 99.8% |
| Right agent first | 89.2% | 98.2% |
| One agent returned | 58.6% | 87.1% |
| Two agents returned | 14.1% | 8.3% |
| Three agents returned | 27.3% | 4.6% |
| One agent returned, wrong | 0.4% | 0.1% |

A general internet assistant, 10,000 agents:

|  | Without tags | One tag per area (about 400 agents) | One tag per domain (20 agents) |
|---|---|---|---|
| Right agent in the result | 88.1% | 92.8% | 96.4% |
| Right agent first | 73.0% | 79.5% | 87.3% |
| One agent returned | 31.9% | 40.4% | 58.3% |
| Two agents returned | 15.2% | 16.8% | 17.0% |
| Three agents returned | 52.8% | 42.7% | 24.5% |
| One agent returned, wrong | 1.2% | 1.1% | 0.9% |

### How tags help

- In a catalog that serves several businesses, most wrong answers are another business’s agent. In the fifty business areas catalog, a tag per business raises right agent first from 89.2% to 98.2%, because it takes the other businesses’ agents out of the search.
- Distinct agents matter more than a small tag. Both tests end with 20 agents in a tag. The 20 agents of one business do different jobs, and the tag removes nearly all the errors. The 20 agents of one internet domain do the same kinds of job on nearly identical material, and choosing between them stays hard.
- A tag does not have to be small to help. A tag of about 400 agents recovers about half of what a tag of 20 agents recovers.
- Within a tag, search is sure more often and wrong less often. It returns a single agent far more often, so fewer users are asked to choose, and a single wrong agent becomes rarer.

> NOTE, NOT ON THE PAGE. Section "How tags help" above.

> NOTE, NOT ON THE PAGE. Removed "88% of the wrong first agents belonged to another business": it was measured before the search configuration change of 2026-12-03 and has not been measured again. The sentence now uses the table: right agent first is 89.2% without tags and 98.2% with a tag per business, so the tag recovers 9.0 of the 10.8 points.

> NOTE, NOT ON THE PAGE. "About half": right agent first 73.0% without tags, 79.5% with a tag per area, 87.3% with a tag per domain (6.5 of 14.3 points). Recall 88.1%, 92.8%, 96.4% (4.7 of 8.3 points).

> NOTE, NOT ON THE PAGE. Removed the figures "0.7%" and "4.0%" (wrong, of the times one agent is returned): the tables on the page show the share of all requests, so the bullet now gives no figure.

> NOTE, NOT ON THE PAGE. Removed "Its users cannot reach the agents of other domains": you asked on 2026-12-01 to take the limitations of tags out.

## Across languages

We ran the large corporation catalog in five more languages: Spanish, German, French, Mandarin and Japanese. An LLM translated every agent's title and description and every request. We searched each catalog with requests in its own language. We also searched across languages, in both directions: English with Spanish, English with German, and pairs of languages that are spoken side by side in the same region, namely German and French, French and Spanish, and Mandarin and Japanese.

- A catalog searched in its own language scores close to English. The right agent is in the result for 93.7% to 95.7% of requests, against 95.9% in English.
- The language of the catalog matters more than the language of the request. An English catalog asked in Spanish or German has the right agent in the result for about 95% of requests, as often as a Spanish or German catalog asked in its own language. A Spanish or German catalog asked in English loses five to six points of recall.
- Two languages other than English can be mixed. The right agent is in the result for 91.5% to 94.5% of requests. A catalog asked in a neighboring language loses up to three points of recall against the same catalog asked in its own language.
- Unrelated requests get through more often when a catalog in a language other than English is asked in that language. Such a catalog refuses 68% to 90% of unrelated requests, against 98% in English.

> NOTE, NOT ON THE PAGE. Ram removed the languages table from the docs page on 2026-12-08; the page gives a summary instead. The data is kept here.

| Catalog language | Request language | Right agent in the result | Right agent first | Right agent second | Right agent third | Right agent not returned | Unrelated requests refused |
|---|---|---|---|---|---|---|---|
| English | English | 95.9% | 89.5% | 5.3% | 1.1% | 4.1% | 97.6% |
| Spanish | Spanish | 94.8% | 85.5% | 6.9% | 2.4% | 5.2% | 90.2% |
| German | German | 93.7% | 87.1% | 4.8% | 1.8% | 6.3% | 82.9% |
| French | French | 95.3% | 87.2% | 6.6% | 1.5% | 4.7% | 68.3% |
| Mandarin | Mandarin | 95.7% | 88.2% | 6.1% | 1.4% | 4.3% | 80.5% |
| Japanese | Japanese | 94.8% | 86.2% | 7.1% | 1.5% | 5.2% | 73.2% |
| English | Spanish | 94.6% | 86.0% | 6.6% | 2.0% | 5.4% | 100% |
| Spanish | English | 88.5% | 81.0% | 6.0% | 1.5% | 11.5% | 100% |
| English | German | 94.8% | 86.7% | 6.1% | 2.0% | 5.2% | 97.6% |
| German | English | 88.6% | 81.3% | 5.1% | 2.2% | 11.4% | 100% |
| German | French | 91.5% | 83.4% | 5.8% | 2.3% | 8.5% | 100% |
| French | German | 92.8% | 84.3% | 7.2% | 1.3% | 7.2% | 97.6% |
| French | Spanish | 92.4% | 83.4% | 7.0% | 2.0% | 7.6% | 100% |
| Spanish | French | 91.9% | 84.9% | 5.6% | 1.4% | 8.1% | 97.6% |
| Mandarin | Japanese | 93.5% | 84.7% | 6.6% | 2.2% | 6.5% | 100% |
| Japanese | Mandarin | 94.5% | 86.6% | 6.2% | 1.7% | 5.5% | 97.6% |

> NOTE, NOT ON THE PAGE. Section "Across languages" above.

> NOTE, NOT ON THE PAGE. The English row reuses the large corporation row of the first table (94.8%, 88.9%, 4.8%, 1.1%, 5.2%), by Ram's decision of 2026-12-02. The refused figure for English is 97.6% in the data of 2026-12-03 (41 requests). "Close to English": recall 93.7% to 95.7% against 95.9% (English row re-measured; updated 2026-12-08). "About 95%": English catalog asked in Spanish 94.6%, in German 94.8%. "91.5% to 94.5%": the six rows of non-English pairs.

> NOTE, NOT ON THE PAGE. Column "Recall" renamed "Right agent in the result" to match the first table. "Recall" is now defined once, under Test results.

> NOTE, NOT ON THE PAGE. "Five to six points": Spanish 94.8% against 88.5%, German 93.7% against 88.6%. "Up to three points": 0.3 to 2.9 across the six rows of non-English pairs.

> NOTE, NOT ON THE PAGE. Unrelated requests: 68.3% to 90.2% refused against 97.6% in English. Only 41 requests, so each one is 2.4 points.

## What the results mean for your agents

The sections above say what search does. This section says what to do about it when you build a catalog of agents and decide how users reach them.

### The number of results is search’s confidence

When search returns one agent, that agent is right 96 to 99 times in 100 on every catalog, 10,000 agents included. When search returns two or three agents, the right agent is usually among them, but on the business catalogs it is first only about three times in four.

So the search behavior (see Search settings) is the main control over how often a wrong agent runs:

- **Run the best match** (the default) never asks the user to choose. It runs a wrong agent for 6% to 13% of requests on the business catalogs.
- **Run only a lone match** runs a wrong agent for at most 1.5% of requests on every catalog, 10,000 agents included. The user chooses for 24% to 41% of requests on the business catalogs.

Run only a lone match where a wrong run is costly, such as when the agent takes an action.

### One agent that takes the subject beats many look-alike agents

Agents that do the same job on different subjects are the ones search confuses. Before publishing one agent for each product line, region or brand, consider a single agent that takes the subject from the request. Where separate agents are needed, see Overlapping agents.

### Tag along the line that separates users

A tag pays most when it separates agents that do similar jobs for different users. When one account serves several businesses, business units or applications, give each its own tag, and have its UI, skill or client search that tag.

### Let agents turn away requests outside their job

A very large catalog of broad agents refuses almost none of the requests about something else entirely, and a catalog asked in its own language other than English refuses fewer than a catalog in English. For these catalogs, write each agent to recognize a request outside its job and say so.

### Describe agents in English when users ask in several languages

The language of the catalog matters more than the language of the request, so an English catalog serves users in other languages best. We tested this on one catalog, with Spanish and German.

> NOTE, NOT ON THE PAGE. Section "What the results mean for your agents" above.

> NOTE, NOT ON THE PAGE. Single result right: 100 minus (one agent returned, wrong) divided by (one agent returned). University 98.4, clinic group 98.5, software company 98.6, large corporation 97.9, retailer 97.6, fifty business areas 99.3, 10,000 agents 96.2. So "96 to 99 times in 100 on every catalog".

> NOTE, NOT ON THE PAGE. First of two or three is right: 72% to 79% on the business catalogs, 62% at 10,000 agents. Right agent among the two or three: 91% to 97% on the business catalogs, 84% at 10,000.

> NOTE, NOT ON THE PAGE. Run the best match runs a wrong agent: 6.2% to 12.7% on the business catalogs, 27% at 10,000. Run only a lone match: 0.4% to 1.5% (was 2.4% before the configuration change of 2026-12-03; corrected 2026-12-08). User chooses: 23.6% to 41.4%, and 68% at 10,000.

> NOTE, NOT ON THE PAGE. Removed the example "track promise-to-pay dates..." and "a mobile operator's collections agent chosen for a dental group's request": I found no source for either.

> NOTE, NOT ON THE PAGE. Removed "name the subject in the title and in the first sentence of the description": not tested. The page now points to "Overlapping agents" in Describing an agent.

> NOTE, NOT ON THE PAGE. Refusals of unrelated requests at 1536 (2026-12-03 data): university 72.8%, clinic group 72.0%, software company 98.0%, large corporation 100%, retailer 78.8%; general internet assistant 5.2% at 2,000 agents falling to 0.9% to 1.7% from 7,000 up (1.3% at 10,000). The page has no table for these.

## Future direction

We will keep improving our indexing and search techniques, for both search results and speed, and we will update this page with new results. We will also add search parameters that let users balance precision against recall.

## Sources

- "RAG-MCP: Mitigating Prompt Bloat in LLM Tool Selection via Retrieval-Augmented Generation", arXiv 2505.03275, 2025. Measures how a model's tool selection falls when the model is given every tool description.
- "LongFuncEval: Measuring the effectiveness of long context models for function calling", arXiv 2505.10570, 2025. Measures the drop in function calling as the number of tools increases.
- "MTU-Bench: A Multi-granularity Tool-Use Benchmark for Large Language Models", arXiv 2410.11710, 2024. Reports declines in tool use as the number of tools increases.

> NOTE, NOT ON THE PAGE. 2026-12-03: the search configuration changed on the server for throughput and every table on this page was measured again (data from the cloud session). Sentences changed to follow the new data: two agents "10% to 20%" and three agents "53%"; a single wrong agent "between 0.4% and 2.4%"; languages "within about one point", "five to six points", "up to three points"; a single agent right "97 to 99 times in 100"; lone match "at most 2.4%" and user chooses "24% to 41%"; speed "about a quarter of a second longer" at 10,000 agents. Checked and left as they were: "does not go below 88%", "about 59%", "13% on the easiest catalog", "score like a catalog of 100", "about three times in four", "6% to 13%", "98% to 100%" refused, "about half" for tags, "96 times in 100 at 10,000 agents".

> NOTE, NOT ON THE PAGE. 2026-12-03, rule from Ram for every insight on this page: draw an insight only from a big difference. A difference of about 2 points between two runs, two catalogs or two sizes is normal variance (reindexing, which agents a random cut contains), and the page does not explain it or build a sentence on it. The sizes from 2,000 to 9,000 are random cuts, so single steps between them are not read. Applied on 2026-12-03: "overlap decides the results" restored; scaling bullets no longer compare steps; a single wrong agent "about 1% to 2%" and "about 1%" by size; "scores close to English" without a figure; "96 to 99 times in 100 on every catalog"; the tag bullet uses 89.2% to 98.2% in place of the 88% figure, which was not measured again. The chart uses the table in "Results by catalog size". Left as it was: "refuses 98% to 100%" (not derivable from the tables).

> NOTE, NOT ON THE PAGE. 2026-12-03: the sentence "A business catalog in English refuses 98% to 100% of requests about something else entirely." was removed (Ram); the tables do not give it. The next sentence was completed so that it stands alone. "Results by catalog size" and the timing table stay in this file only (Ram).
