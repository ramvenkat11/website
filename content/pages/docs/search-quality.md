# Search quality

Search has to find the right agent for each user request, and there can be thousands of agents. This page explains why Tactet uses a semantic search index to do that, how we test the search, and what the tests show.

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

- A first LLM writes the agents: name, title and description. It also writes a set number of typical requests for each agent, as an end user would ask them.
- Every request is sent to the live search service, with the code and the settings we ship. Search returns zero, one, two or three agents for a request.
- When search's answer differs from the first LLM's answer, we let a second frontier LLM from a different vendor pick the right answer.
- We report each catalog separately. The catalogs differ on purpose in how much their agents overlap, so we do not add them into one figure.

## Test results

Every percentage is a share of all the requests sent to that catalog.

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

- Search recall is determined more by how much the agents in a catalog overlap than by the number of agents.
- Recall degrades only marginally: it does not go below 88% even at 10,000 agents. This is the primary difference between selection by an LLM and our search. Right agent first falls further, to 73% at 10,000 agents.
- In the vast majority of cases, the right agent comes first in the result.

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

- Search rarely returns nothing for a request that has an agent.
- For larger catalogs, most misses happen when search returns three agents.

## How search scales with catalog size

To see what size alone does, we cut the general internet assistant catalog down to 2,000, 3,000 and so on up to 9,000 agents. Each size was sent the requests of its own agents. The agents, the requests and the settings are the same at every size.

[Figure: line chart, catalog size from 2,000 to 10,000 agents against percentage of requests. Three lines: Right agent in the result; Right agent first; One agent returned, wrong.]

- The results fall smoothly as the catalog grows. From 2,000 to 10,000 agents, the right agent is in the result for 93.1% of requests and then 88.2%, and it comes first for 81.0% and then 73.0%.
- Each extra 1,000 agents costs less than the one before. Right agent first falls by 1.8 points from 2,000 to 3,000 agents, and by 0.5 points from 9,000 to 10,000.
- Search returns a single wrong agent for 1.1% to 1.3% of requests at every size from 2,000 to 10,000 agents.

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

- A tag per business removes nearly all the errors. In the fifty business areas catalog, the right agent comes first for 98.1% of requests instead of 89.3%, and it is in the result for 99.8%.
- An application that serves one part of a very large catalog gets most of the accuracy back. At 10,000 agents, an application limited to one domain of 20 agents gets the right agent first for 87.2% of requests instead of 73.0%, and the right agent in the result for 96.5% instead of 88.2%. Its users cannot reach the agents of other domains.
- The size of a tag is not the whole story. Both tests ended with tags of 20 agents, but a tag per business scores 98.1% right agent first and a tag per domain 87.2%. The agents of one internet domain do the same kind of job on nearly identical material, so choosing between them stays hard.
- Search returns a single agent far more often, so users are asked to choose less often. With a tag per business, search returns one agent for 87.5% of requests instead of 59.5%. With a tag per domain at 10,000 agents, it returns one agent for 58.9% of requests instead of 32.7%.
- A single result is wrong less often. When search returns one agent, that agent is wrong 0.1% of the time instead of 0.7% with a tag per business, and 1.6% of the time instead of 4.0% with a tag per domain.

## Across languages

We ran the large corporation catalog in five languages: Spanish, German, French, Mandarin and Japanese. An LLM translated every agent's title and description and every request. We also tried a few pairs of languages that are spoken side by side in the same region, in different parts of the world.

| Catalog language | Request language | Recall | Right agent first | Right agent second | Right agent third | Right agent not returned | Unrelated requests refused |
|---|---|---|---|---|---|---|---|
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

## What the results mean for your agents

The figures above describe search. These are the lessons from them for anyone building a catalog of agents and deciding how users reach them.

### The number of results tells you how sure search is

A single result is right about 98 times in 100 or better on every business catalog, and about 96 times in 100 at 10,000 agents. When search returns two or three agents, the first one is right far less often: about 71% to 79% of the time on the business catalogs. The right agent is usually among them, but search could not tell which one it is.

So the number of results is a signal a client can act on. The search behavior (see Search settings) decides what happens:

- **Run the best match** (the default) runs the wrong agent whenever the first agent is wrong: 6% to 13% of requests on the business catalogs, and 27% at 10,000 agents.
- **Run only a lone match** runs the wrong agent on under 1.5% of requests on every catalog, 10,000 agents included. The cost is that the user chooses from two or three agents on 22% to 41% of requests on the business catalogs, and on 67% at 10,000 agents. The right agent is in that choice 90% to 97% of the time on the business catalogs.

If running the wrong agent is costly, because it takes an action or the user may not notice the mistake, run only a lone match.

### Look-alike agents cost more accuracy than the number of agents does

Ten times more agents cost little when the new agents do different work. The 1,000 agents of fifty unrelated businesses score 89.3% right agent first, inside the range of the 50- and 100-agent catalogs. They still cost something: each business searched on its own, within its own tag, scores 98.1%, so putting the fifty businesses into one catalog costs about 9 points. When a catalog grows by repeating the same kinds of job on new subjects, as the general internet assistant does, each doubling costs about 3 points: 81.0% at 2,000 agents, 77.6% at 4,000 and 74.3% at 8,000.

The reason is how people ask. A request names the job, not the department: "track promise-to-pay dates and write them back to account notes". In the fifty-business catalog, 88% of the wrong first agents belonged to another business and did the same kind of job there, such as a mobile operator's collections agent chosen for a dental group's request.

Before publishing many agents that do one job on different subjects, one per product line, region or brand, consider a single agent that takes the subject from the request. Where separate agents are needed, name the subject in the title and in the first sentence of the description.

### Tags keep businesses with similar jobs apart

A tag per business raised right agent first from 89.3% to 98.1%, as the tags test above shows. When one account serves several businesses or business units whose agents do similar jobs, give each its own tag and have each unit's UI, skill or client search its own tag. The trade-off is that a user who searches one tag cannot find the agents of another.

### Do not rely on search alone to turn away unrelated requests

The business catalogs refuse 98% to 100% of requests about something else entirely. The general internet assistant refuses only 6% of them at 2,000 agents, and under 1% from 5,000 agents up, because its broad, general-purpose agents sit close to almost any request. A catalog in a language other than English refuses 68% to 90% of them, as the table above shows.

If a catalog is large, holds broad agents, or is not in English, write each agent to recognize a request outside its job and say so, rather than count on search to screen it out.

### Describe agents in English when users ask in several languages

An English catalog asked in Spanish or German finds the right agent as often as a Spanish or German catalog asked in its own language: 94.6% recall, against 94.7% and 93.7%. A Spanish or German catalog asked in English drops to 87.8% and 88.2%. The English catalog also refused every unrelated request, in Spanish and German as in English. These are results for one catalog and two pairs of languages with English, but they point the same way: when users ask in several languages, describe the agents in English.

## Future direction

We will keep improving our indexing and search techniques, for both search results and speed, and we will update this page with new results. We will also add search parameters that let users balance precision against recall.

## Sources

- "RAG-MCP: Mitigating Prompt Bloat in LLM Tool Selection via Retrieval-Augmented Generation", arXiv 2505.03275, 2025. Measures how a model's tool selection falls when the model is given every tool description.
- "LongFuncEval: Measuring the effectiveness of long context models for function calling", arXiv 2505.10570, 2025. Measures the drop in function calling as the number of tools increases.
- "MTU-Bench: A Multi-granularity Tool-Use Benchmark for Large Language Models", arXiv 2410.11710, 2024. Reports declines in tool use as the number of tools increases.
