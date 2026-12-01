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
- When search's answer differs from the first LLM's answer, we give both answers (request, agent names, titles and descriptions) to a second frontier LLM from a different vendor. The second LLM decides whether search was right.
- We report each catalog separately. The catalogs differ on purpose in how much their agents overlap, so we do not add them into one figure.

## Test results

These are the figures as of November 2026. Every percentage is a share of all the requests sent to that catalog.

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
- Search degrades only marginally, and recall does not go below 88% even at 10,000 agents. This is the primary difference between selection by an LLM and our search.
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

## Future direction

We will keep improving our indexing and search techniques, for both search results and speed, and we will update this page with new results. We will also add search parameters that let users balance precision against recall.

## Sources

- "RAG-MCP: Mitigating Prompt Bloat in LLM Tool Selection via Retrieval-Augmented Generation", arXiv 2505.03275, 2025. Measures how a model's tool selection falls when the model is given every tool description.
- "LongFuncEval: Measuring the effectiveness of long context models for function calling", arXiv 2505.10570, 2025. Measures the drop in function calling as the number of tools increases.
- "MTU-Bench: A Multi-granularity Tool-Use Benchmark for Large Language Models", arXiv 2410.11710, 2024. Reports declines in tool use as the number of tools increases.
