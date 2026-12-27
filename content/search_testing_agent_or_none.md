# Tactet search compared with two premier models, when "no agent" is an allowed answer

A catalog does not have an agent for every request. So a good answer is sometimes an agent, and
sometimes "no agent handles this". This page describes how we tested Tactet's search against two
premier LLMs when all three may give either answer, and what we found. Figures are as of 2026-12-26.

**Across all 11 catalogs and 11,000 requests, 5.2% of Search's answers were unacceptable. For
OpenAI's gpt-6.2-sol it was 16.7%, and for Google's Gemini 4 Hydrogen 24.8%.**

**When Search returned an agent, 95.7% of those agents matched the models' answer or were judged
right or acceptable. For gpt-6.2-sol it was 76.5%, and for Gemini 4 Hydrogen 68.6%.**

---

## The catalogs and the requests

We used eleven catalogs, from 50 to 10,000 agents. Each agent has a title and a description, like a
real published agent. Each catalog has 1,000 requests. The requests were written without sight of
any agent, and each asks for one thing. Many of them ask for something that no agent in the catalog
handles.

## How we tested

For every request, three systems each gave one answer: an agent, or None.

- **OpenAI's gpt-6.2-sol** read every title and description in the catalog. It named the one agent
  that should handle the request, or answered that no agent in the catalog handles it.
- **Google's Gemini 4 Hydrogen**, with thinking set to low, did the same.
- **Tactet search** returned one agent, or None.

Each model received the whole catalog and all of that catalog's requests in a single call.

## How we evaluated

**Requests where all three gave the same answer were not judged.** There is nothing to compare, so
the answer counts as agreed for all three. This was 5,404 of the 11,000 requests: the same agent on
3,510 (31.9%) and None on 1,894 (17.2%).

**Every other request was judged.** That was 5,596 requests, with 11,848 answers between them.

- The judges were separate sessions of **Anthropic's Claude Fable 5.2**, 60 in all.
- For each request, a judge read the request and the title and description of each agent that was
  given as an answer.
- The answers were labeled A, B and C in random order. The judge was not told which system had given
  which answer.
- Every answer was judged the same way, whether it came from Search or from a model. The answer None
  was judged like any other answer.
- The judge did not grade any answer on its own. It compared the answers given for a request with
  each other, gave each one a mark, and recorded a one-sentence reason.

The judges followed written rules, fixed before any judging began.

### Necessary conditions for an agent to be considered a match

1. **Subject and action.** The description must cover the subject of the request and must state the action that the request asks for. An action that the description does not state does not fit, however close it is to an action that the description does state.
2. **Broader and narrower terms.** A broader term in the description covers a narrower term in the request. A narrower term in the description does not cover a broader term in the request.
3. **Wholes and parts.** A whole in the description covers a part of it in the request. A part in the description does not cover the whole in the request.
4. **Synonyms and acronyms.** These match in both directions.
5. **Part of the request.** An agent that does part of the request fits. The exception is a request for two things where the second depends on the first: an agent that does only the second does not fit. For "Get my past income and organize it into a table", an agent that only organizes data into a table does not fit.

### Which answer is better

1. An agent must satisfy the necessary conditions.
2. When multiple agents fit, an agent whose description names the exact thing is better than an agent that covers it only under a wider word.
3. When neither agent fits, the agent whose description is nearer to the subject of the request is better. If there is no clear difference, the two are equal.
4. The judge decides from the words in the descriptions, not from a guess about which department would normally own the request.

### The three marks

- **Right**: the best of the answers given for the request. Every judged request has at least one
  answer marked right. Answers that are equally good are both marked right.
- **Acceptable**: not the best of the answers given, but not wrong for the request.
- **Unacceptable**: wrong for the request. A judge could use this mark only when another answer
  given for the same request was right or acceptable.

## Results

In every table, "agreed or right" counts the answers that all three systems agreed on together with
the answers a judge marked right. The three result columns add up to 100%.

### All answers

| System | Answers | Agreed or right | Acceptable | Unacceptable |
|---|---|---|---|---|
| Tactet search | 11,000 | 9,546 (86.8%) | 886 (8.1%) | 568 (5.2%) |
| gpt-6.2-sol | 11,000 | 8,092 (73.6%) | 1,070 (9.7%) | 1,838 (16.7%) |
| Gemini 4 Hydrogen | 11,000 | 7,163 (65.1%) | 1,114 (10.1%) | 2,723 (24.8%) |

### When the answer was an agent

| System | Agents returned | Agreed or right | Acceptable | Unacceptable |
|---|---|---|---|---|
| Tactet search | 4,613 | 4,260 (92.3%) | 156 (3.4%) | 197 (4.3%) |
| gpt-6.2-sol | 7,708 | 4,953 (64.3%) | 943 (12.2%) | 1,812 (23.5%) |
| Gemini 4 Hydrogen | 8,001 | 4,585 (57.3%) | 900 (11.2%) | 2,516 (31.4%) |

### When the answer was None

| System | None answers | Agreed or right | Acceptable | Unacceptable |
|---|---|---|---|---|
| Tactet search | 6,387 | 5,286 (82.8%) | 730 (11.4%) | 371 (5.8%) |
| gpt-6.2-sol | 3,292 | 3,139 (95.4%) | 127 (3.9%) | 26 (0.8%) |
| Gemini 4 Hydrogen | 2,999 | 2,578 (86.0%) | 214 (7.1%) | 207 (6.9%) |

### By catalog

The first three result columns are about Search. The last three compare the share of unacceptable
answers, out of all 1,000 answers each system gave for the catalog.

| Catalog | Agents | Requests | Search returned an agent | Search: unacceptable agents | Search: unacceptable None | Unacceptable answers, Search | Unacceptable answers, gpt-6.2-sol | Unacceptable answers, Gemini 4 Hydrogen |
|---|---|---|---|---|---|---|---|---|
| Campus | 50 | 1,000 | 467 (46.7%) | 2 (0.4%) | 67 (12.6%) | 69 (6.9%) | 155 (15.5%) | 186 (18.6%) |
| Clinic | 50 | 1,000 | 441 (44.1%) | 2 (0.5%) | 134 (24.0%) | 136 (13.6%) | 105 (10.5%) | 161 (16.1%) |
| Large corporation | 100 | 1,000 | 277 (27.7%) | 0 (0.0%) | 2 (0.3%) | 2 (0.2%) | 290 (29.0%) | 377 (37.7%) |
| Supply chain | 100 | 1,000 | 218 (21.8%) | 5 (2.3%) | 9 (1.2%) | 14 (1.4%) | 246 (24.6%) | 528 (52.8%) |
| Software company | 100 | 1,000 | 268 (26.8%) | 9 (3.4%) | 4 (0.5%) | 13 (1.3%) | 100 (10.0%) | 183 (18.3%) |
| Retailer 100 | 100 | 1,000 | 398 (39.8%) | 49 (12.3%) | 5 (0.8%) | 54 (5.4%) | 139 (13.9%) | 163 (16.3%) |
| Hospital group | 100 | 1,000 | 460 (46.0%) | 47 (10.2%) | 3 (0.6%) | 50 (5.0%) | 226 (22.6%) | 195 (19.5%) |
| State human services | 100 | 1,000 | 516 (51.6%) | 19 (3.7%) | 50 (10.3%) | 69 (6.9%) | 127 (12.7%) | 289 (28.9%) |
| Retailer 500 | 500 | 1,000 | 568 (56.8%) | 17 (3.0%) | 2 (0.5%) | 19 (1.9%) | 101 (10.1%) | 78 (7.8%) |
| Retailer 1,000 | 1,000 | 1,000 | 592 (59.2%) | 38 (6.4%) | 5 (1.2%) | 43 (4.3%) | 79 (7.9%) | 346 (34.6%) |
| General internet assistant | 10,000 | 1,000 | 408 (40.8%) | 9 (2.2%) | 90 (15.2%) | 99 (9.9%) | 270 (27.0%) | 217 (21.7%) |
| **All eleven** |  | **11,000** | **4,613 (41.9%)** | **197 (4.3%)** | **371 (5.8%)** | **568 (5.2%)** | **1,838 (16.7%)** | **2,723 (24.8%)** |

### By catalog: unacceptable agents

Each cell gives the agents that a judge marked unacceptable, out of the agents that the system returned for the catalog.

| Catalog | Agents | Tactet search | gpt-6.2-sol | Gemini 4 Hydrogen |
|---|---|---|---|---|
| Campus | 50 | 2 of 467 (0.4%) | 150 of 927 (16.2%) | 183 of 959 (19.1%) |
| Clinic | 50 | 2 of 441 (0.5%) | 103 of 782 (13.2%) | 161 of 891 (18.1%) |
| Large corporation | 100 | 0 of 277 (0.0%) | 290 of 767 (37.8%) | 377 of 860 (43.8%) |
| Supply chain | 100 | 5 of 218 (2.3%) | 243 of 535 (45.4%) | 528 of 823 (64.2%) |
| Software company | 100 | 9 of 268 (3.4%) | 100 of 512 (19.5%) | 183 of 552 (33.2%) |
| Retailer 100 | 100 | 49 of 398 (12.3%) | 138 of 506 (27.3%) | 160 of 512 (31.2%) |
| Hospital group | 100 | 47 of 460 (10.2%) | 226 of 674 (33.5%) | 193 of 635 (30.4%) |
| State human services | 100 | 19 of 516 (3.7%) | 126 of 716 (17.6%) | 286 of 838 (34.1%) |
| Retailer 500 | 500 | 17 of 568 (3.0%) | 101 of 716 (14.1%) | 73 of 650 (11.2%) |
| Retailer 1,000 | 1,000 | 38 of 592 (6.4%) | 78 of 715 (10.9%) | 346 of 984 (35.2%) |
| General internet assistant | 10,000 | 9 of 408 (2.2%) | 257 of 858 (30.0%) | 26 of 297 (8.8%) |
| **All eleven** |  | **197 of 4,613 (4.3%)** | **1,812 of 7,708 (23.5%)** | **2,516 of 8,001 (31.4%)** |

### By catalog: unacceptable None answers

Each cell gives the None answers that a judge marked unacceptable, out of the None answers that the system gave for the catalog.

| Catalog | Agents | Tactet search | gpt-6.2-sol | Gemini 4 Hydrogen |
|---|---|---|---|---|
| Campus | 50 | 67 of 533 (12.6%) | 5 of 73 (6.8%) | 3 of 41 (7.3%) |
| Clinic | 50 | 134 of 559 (24.0%) | 2 of 218 (0.9%) | 0 of 109 (0.0%) |
| Large corporation | 100 | 2 of 723 (0.3%) | 0 of 233 (0.0%) | 0 of 140 (0.0%) |
| Supply chain | 100 | 9 of 782 (1.2%) | 3 of 465 (0.6%) | 0 of 177 (0.0%) |
| Software company | 100 | 4 of 732 (0.5%) | 0 of 488 (0.0%) | 0 of 448 (0.0%) |
| Retailer 100 | 100 | 5 of 602 (0.8%) | 1 of 494 (0.2%) | 3 of 488 (0.6%) |
| Hospital group | 100 | 3 of 540 (0.6%) | 0 of 326 (0.0%) | 2 of 365 (0.5%) |
| State human services | 100 | 50 of 484 (10.3%) | 1 of 284 (0.4%) | 3 of 162 (1.9%) |
| Retailer 500 | 500 | 2 of 432 (0.5%) | 0 of 284 (0.0%) | 5 of 350 (1.4%) |
| Retailer 1,000 | 1,000 | 5 of 408 (1.2%) | 1 of 285 (0.4%) | 0 of 16 (0.0%) |
| General internet assistant | 10,000 | 90 of 592 (15.2%) | 13 of 142 (9.2%) | 191 of 703 (27.2%) |
| **All eleven** |  | **371 of 6,387 (5.8%)** | **26 of 3,292 (0.8%)** | **207 of 2,999 (6.9%)** |

## How to read the tables

- "Search: unacceptable agents" is a share of the agents Search returned for that catalog. "Search:
  unacceptable None" is a share of its None answers. The two tables after it give the same two
  figures for all three systems.
- The models returned an agent more often than Search did: gpt-6.2-sol on 70.1% of the requests and
  Gemini 4 Hydrogen on 72.7%, against 41.9% for Search.
- An unacceptable None means the judge found that another system's agent was right or acceptable
  for that request.

## The data

The requests, every system's answer, the judges' marks and reasons, the prompt given to the models
and the rules given to the judges are published with a script that rebuilds these tables.
