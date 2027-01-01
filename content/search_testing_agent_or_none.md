# Tactet search compared with two premier models, when "no agent" is an allowed answer

A catalog does not have an agent for every request. So a good answer is sometimes an agent, and
sometimes "no agent handles this". This page describes how we tested Tactet's search against two
premier LLMs when all three may give either answer, and what we found. Figures are as of 2026-12-31.

**Across all 11 catalogs and 11,000 requests, 5.2% of Search's answers were unacceptable. For
OpenAI's gpt-6.2-sol it was 16.8%, and for Google's Gemini 4 Hydrogen 22.8%.**

**When Search returned an agent, 95.9% of those agents matched the models' answer or were judged
right or acceptable. For gpt-6.2-sol it was 76.5%, and for Gemini 4 Hydrogen 70.6%.**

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
the answer counts as agreed for all three. This was 5,592 of the 11,000 requests: the same agent on
3,555 (32.3%) and None on 2,037 (18.5%).

**Every other request was judged.** That was 5,408 requests, with 11,458 answers between them.

- The judges were separate sessions of **Anthropic's Claude Fable 5.2**, 54 in all.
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
| Tactet search | 11,000 | 9,528 (86.6%) | 902 (8.2%) | 570 (5.2%) |
| gpt-6.2-sol | 11,000 | 8,127 (73.9%) | 1,021 (9.3%) | 1,852 (16.8%) |
| Gemini 4 Hydrogen | 11,000 | 7,405 (67.3%) | 1,089 (9.9%) | 2,506 (22.8%) |

### When the answer was an agent

| System | Agents returned | Agreed or right | Acceptable | Unacceptable |
|---|---|---|---|---|
| Tactet search | 4,623 | 4,299 (93.0%) | 135 (2.9%) | 189 (4.1%) |
| gpt-6.2-sol | 7,758 | 5,029 (64.8%) | 904 (11.7%) | 1,825 (23.5%) |
| Gemini 4 Hydrogen | 7,842 | 4,673 (59.6%) | 866 (11.0%) | 2,303 (29.4%) |

### When the answer was None

| System | None answers | Agreed or right | Acceptable | Unacceptable |
|---|---|---|---|---|
| Tactet search | 6,377 | 5,229 (82.0%) | 767 (12.0%) | 381 (6.0%) |
| gpt-6.2-sol | 3,242 | 3,098 (95.6%) | 117 (3.6%) | 27 (0.8%) |
| Gemini 4 Hydrogen | 3,158 | 2,732 (86.5%) | 223 (7.1%) | 203 (6.4%) |

### By catalog

The first three result columns are about Search. The last three compare the share of unacceptable
answers, out of all 1,000 answers each system gave for the catalog.

| Catalog | Agents | Requests | Search returned an agent | Search: unacceptable agents | Search: unacceptable None | Unacceptable answers, Search | Unacceptable answers, gpt-6.2-sol | Unacceptable answers, Gemini 4 Hydrogen |
|---|---|---|---|---|---|---|---|---|
| Campus | 50 | 1,000 | 467 (46.7%) | 2 (0.4%) | 67 (12.6%) | 69 (6.9%) | 155 (15.5%) | 186 (18.6%) |
| Clinic | 50 | 1,000 | 441 (44.1%) | 2 (0.5%) | 134 (24.0%) | 136 (13.6%) | 105 (10.5%) | 161 (16.1%) |
| Large corporation | 100 | 1,000 | 302 (30.2%) | 1 (0.3%) | 4 (0.6%) | 5 (0.5%) | 171 (17.1%) | 172 (17.2%) |
| Supply chain | 100 | 1,000 | 210 (21.0%) | 3 (1.4%) | 13 (1.6%) | 16 (1.6%) | 283 (28.3%) | 328 (32.8%) |
| Software company | 100 | 1,000 | 268 (26.8%) | 9 (3.4%) | 4 (0.5%) | 13 (1.3%) | 100 (10.0%) | 183 (18.3%) |
| Retailer 100 | 100 | 1,000 | 398 (39.8%) | 49 (12.3%) | 5 (0.8%) | 54 (5.4%) | 139 (13.9%) | 163 (16.3%) |
| Hospital group | 100 | 1,000 | 460 (46.0%) | 47 (10.2%) | 3 (0.6%) | 50 (5.0%) | 226 (22.6%) | 195 (19.5%) |
| State human services | 100 | 1,000 | 516 (51.6%) | 19 (3.7%) | 50 (10.3%) | 69 (6.9%) | 127 (12.7%) | 289 (28.9%) |
| Retailer 500 | 500 | 1,000 | 569 (56.9%) | 21 (3.7%) | 3 (0.7%) | 24 (2.4%) | 167 (16.7%) | 334 (33.4%) |
| Retailer 1,000 | 1,000 | 1,000 | 584 (58.4%) | 27 (4.6%) | 8 (1.9%) | 35 (3.5%) | 109 (10.9%) | 278 (27.8%) |
| General internet assistant | 10,000 | 1,000 | 408 (40.8%) | 9 (2.2%) | 90 (15.2%) | 99 (9.9%) | 270 (27.0%) | 217 (21.7%) |
| **All eleven** |  | **11,000** | **4,623 (42.0%)** | **189 (4.1%)** | **381 (6.0%)** | **570 (5.2%)** | **1,852 (16.8%)** | **2,506 (22.8%)** |

### By catalog: unacceptable agents

Each cell gives the agents that a judge marked unacceptable, out of the agents that the system returned for the catalog.

| Catalog | Agents | Tactet search | gpt-6.2-sol | Gemini 4 Hydrogen |
|---|---|---|---|---|
| Campus | 50 | 2 of 467 (0.4%) | 150 of 927 (16.2%) | 183 of 959 (19.1%) |
| Clinic | 50 | 2 of 441 (0.5%) | 103 of 782 (13.2%) | 161 of 891 (18.1%) |
| Large corporation | 100 | 1 of 302 (0.3%) | 170 of 790 (21.5%) | 171 of 744 (23.0%) |
| Supply chain | 100 | 3 of 210 (1.4%) | 280 of 526 (53.2%) | 328 of 582 (56.4%) |
| Software company | 100 | 9 of 268 (3.4%) | 100 of 512 (19.5%) | 183 of 552 (33.2%) |
| Retailer 100 | 100 | 49 of 398 (12.3%) | 138 of 506 (27.3%) | 160 of 512 (31.2%) |
| Hospital group | 100 | 47 of 460 (10.2%) | 226 of 674 (33.5%) | 193 of 635 (30.4%) |
| State human services | 100 | 19 of 516 (3.7%) | 126 of 716 (17.6%) | 286 of 838 (34.1%) |
| Retailer 500 | 500 | 21 of 569 (3.7%) | 166 of 753 (22.0%) | 334 of 947 (35.3%) |
| Retailer 1,000 | 1,000 | 27 of 584 (4.6%) | 109 of 714 (15.3%) | 278 of 885 (31.4%) |
| General internet assistant | 10,000 | 9 of 408 (2.2%) | 257 of 858 (30.0%) | 26 of 297 (8.8%) |
| **All eleven** |  | **189 of 4,623 (4.1%)** | **1,825 of 7,758 (23.5%)** | **2,303 of 7,842 (29.4%)** |

### By catalog: unacceptable None answers

Each cell gives the None answers that a judge marked unacceptable, out of the None answers that the system gave for the catalog.

| Catalog | Agents | Tactet search | gpt-6.2-sol | Gemini 4 Hydrogen |
|---|---|---|---|---|
| Campus | 50 | 67 of 533 (12.6%) | 5 of 73 (6.8%) | 3 of 41 (7.3%) |
| Clinic | 50 | 134 of 559 (24.0%) | 2 of 218 (0.9%) | 0 of 109 (0.0%) |
| Large corporation | 100 | 4 of 698 (0.6%) | 1 of 210 (0.5%) | 1 of 256 (0.4%) |
| Supply chain | 100 | 13 of 790 (1.6%) | 3 of 474 (0.6%) | 0 of 418 (0.0%) |
| Software company | 100 | 4 of 732 (0.5%) | 0 of 488 (0.0%) | 0 of 448 (0.0%) |
| Retailer 100 | 100 | 5 of 602 (0.8%) | 1 of 494 (0.2%) | 3 of 488 (0.6%) |
| Hospital group | 100 | 3 of 540 (0.6%) | 0 of 326 (0.0%) | 2 of 365 (0.5%) |
| State human services | 100 | 50 of 484 (10.3%) | 1 of 284 (0.4%) | 3 of 162 (1.9%) |
| Retailer 500 | 500 | 3 of 431 (0.7%) | 1 of 247 (0.4%) | 0 of 53 (0.0%) |
| Retailer 1,000 | 1,000 | 8 of 416 (1.9%) | 0 of 286 (0.0%) | 0 of 115 (0.0%) |
| General internet assistant | 10,000 | 90 of 592 (15.2%) | 13 of 142 (9.2%) | 191 of 703 (27.2%) |
| **All eleven** |  | **381 of 6,377 (6.0%)** | **27 of 3,242 (0.8%)** | **203 of 3,158 (6.4%)** |

## How to read the tables

- "Search: unacceptable agents" is a share of the agents Search returned for that catalog. "Search:
  unacceptable None" is a share of its None answers. The two tables after it give the same two
  figures for all three systems.
- The models returned an agent more often than Search did: gpt-6.2-sol on 70.5% of the requests and
  Gemini 4 Hydrogen on 71.3%, against 42.0% for Search.
- An unacceptable None means the judge found that another system's agent was right or acceptable
  for that request.

## Repeating the test

Search gives the same answer every time it gets the same request against the same catalog. The models do not. Given the same catalog and the same requests again, a model changes its answer for a noticeable share of the requests, even at temperature 0, and most of those changes are between an agent and None.

So if you repeat the test, expect the models' figures for a catalog to differ from the ones here, and the figures for Search to stay the same.

## Claude Fable 5.2 as a fourth system

The judge in this test is Anthropic's Claude Fable 5.2. We also asked it to do what the two models
did, and then judged all four sets of answers together. These figures are as of 2027-01-01.

**How Fable answered.** Fable received the same prompt as the two models, with the same catalog, the
same agent numbers and the same requests in the same order. It answered each request with one agent
or None. Two things differed from the models' calls:

- Fable ran as a Claude Code session that read the prompt from a file and wrote its answers to a
  file, one session per catalog. The two models each answered in a single API call.
- The 10,000-agent catalog is too large for one session, so it was done in two rounds. Ten sessions
  each answered all 1,000 requests from a random tenth of the catalog. A last session then chose
  among the agents picked for the 159 requests that had more than one. Fable's result for that
  catalog is for this method, not for a single reading of the whole catalog.

**How the four were judged.** On 5,066 of the 11,000 requests all four systems gave the same answer,
and those were not judged. The other 5,934 were judged afresh by 29 separate sessions of Claude
Fable 5.2, under the same rules as before. The answers were labeled A to D in random order, and the
judge was not told which system had given which answer, its own included.

**How the judge marked each system's answer, on the 5,934 judged requests**

| System | Right | Acceptable | Unacceptable |
|---|---|---|---|
| Claude Fable 5.2 | 4,214 (71.0%) | 1,299 (21.9%) | 421 (7.1%) |
| Search | 4,013 (67.6%) | 1,236 (20.8%) | 685 (11.5%) |
| gpt-6.2-sol | 2,846 (48.0%) | 1,314 (22.1%) | 1,774 (29.9%) |
| Gemini 4 Hydrogen | 2,109 (35.5%) | 1,375 (23.2%) | 2,450 (41.3%) |

- Fable and Search are close to each other, and both are well ahead of the other two models.
- The judge here is marking answers from the same model as itself. It marked Fable's answer as the
  best of those shown on 71.0% of these requests and as unacceptable on 7.1%.
- A mark compares the answers shown for a request with each other. These requests were marked with
  four answers shown, so the figures in this section are not comparable with the tables above, which
  were marked with three.

## The data

The requests, every system's answer, the judges' marks and reasons, the prompt given to the models
and the rules given to the judges are published with a script that rebuilds these tables.
