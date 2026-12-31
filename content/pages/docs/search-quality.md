# Search tests

This page describes how we tested search and what we found. We built eleven catalogs of 50 to 10,000 agents, each representing a different kind of organization, and ran 1,000 requests against each one. For every request, search and two frontier models, OpenAI's GPT 6.2 Sol and Google's Gemini 4 Hydrogen, each answered with one agent or with None. The models read every agent in the catalog before answering. Where the three answers were not all the same, Anthropic's Claude Fable 5.2 judged each one as right, acceptable or unacceptable, without knowing which system had given it. Where both models and search gave the same answer, we counted that answer as right.

## Summary

- **All answers.** Of the 11,000 answers that search gave, 5.2% were unacceptable. For GPT 6.2 Sol it was 16.8%, and for Gemini 4 Hydrogen it was 22.8%.
- **Agents returned.** When search returned an agent, 95.9% of those agents were right or acceptable. For GPT 6.2 Sol it was 76.5%, and for Gemini 4 Hydrogen it was 70.6%.
- **Speed.** A typical search takes about 0.35 seconds with up to 1,000 agents, and about 0.5 seconds with 10,000.
- **Test data.** Every catalog, request, answer and judge's mark is in searchtests.zip, and you can reproduce all the numbers on this page.

## Catalogs

Each agent in a catalog has a title and a description, like a real published agent. Different LLMs wrote the catalogs and the requests.

| Catalog | Agents | What it represents |
|---|---|---|
| Campus | 50 | One university campus: admissions, financial aid, degree audits, research compliance, facilities |
| Clinic | 50 | A group of medical clinics: front desk, insurance and billing, orders, clinical quality and compliance |
| Large corporation | 100 | One large corporation, all its departments |
| Retailer 100 | 100 | A large retailer, all its departments: buying, inventory, warehouses, transport, stores, pricing, online orders, customer service, finance, HR |
| Hospital group | 100 | A hospital group, all its departments: appointments, wards and beds, clinical records, pharmacy, laboratory and imaging, billing, supplies, facilities, staffing, patient relations |
| Software company | 100 | One software company, all its internal teams |
| Supply chain | 100 | A retailer's supply chain and merchandising |
| State human services | 100 | A US state's Department of Human Services: food and cash assistance, Medicaid eligibility, child and adult protective services, child care, child support, fraud, appeals, call center, HR, finance, IT |
| Retailer 500 | 500 | A large US retailer, all its departments, from buying and stores to marketing, legal, payments and a marketplace for outside sellers |
| Retailer 1,000 | 1,000 | The same business as Retailer 500, with more agents |
| General internet assistant | 10,000 | An assistant for the public, across 25 areas such as travel, health, personal finance, software, law and pets |

## Methodology

### The requests

Each catalog has 1,000 requests, and each request asks for one thing. OpenAI's GPT 5.2 wrote them without seeing any agent. It was given only the one line in the "What it represents" column. It listed the kinds of people who would use an assistant there, such as a store manager or a caseworker, and wrote requests for each of them in their own words.

Because the writer never saw the catalog, the requests do not borrow wording from the descriptions. This is also why so many of the requests ask for something that no agent in the catalog handles.

### The three answers

For every request, three systems each gave one answer: an agent, or None.

- **OpenAI's GPT 6.2 Sol** read every title and description in the catalog. It named the one agent that should handle the request, or answered that no agent in the catalog handles it.
- **Google's Gemini 4 Hydrogen**, with thinking set to low, which makes its cost comparable to that of GPT 6.2 Sol, did the same.
- **Tactet search** returned one agent, or None.

Each model received the whole catalog and all 1,000 requests for that catalog in a single call, for economic reasons.

### The judging

For 5,592 of the 11,000 requests, all three systems gave the same answer: the same agent for 3,555 requests, and None for 2,037. These requests were not judged, because there is nothing to compare. The answer counts as right for all three systems.

Every other request was judged. That was 5,408 requests, with 11,458 different answers between them.

- The judges were separate sessions of Anthropic's Claude Fable 5.2.
- For each request, a judge read the request and the title and description of each agent that was given as an answer.
- The answers were labeled A, B and C in random order. The judge was not told which system had given which answer.
- Every answer was judged in the same way, whether it came from search or from a model. The answer None was judged like any other answer.
- The judge did not grade an answer on its own. It compared the answers given for a request with each other, gave each one a mark, and recorded a one-sentence reason.

The judges followed written rules, which were fixed before any judging began. The rules follow in full.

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

- **Right.** The best of the answers given for the request. Every judged request has at least one answer marked right. Answers that are equally good are both marked right.
- **Acceptable.** Not the best of the answers given, but not wrong for the request.
- **Unacceptable.** Wrong for the request. A judge could use this mark only when another answer given for the same request was right or acceptable.

## Results

In every table, **right** counts the answers that all three systems gave together with the answers that a judge marked right. The three result columns of a row add up to 100%, apart from rounding.

### All answers

| System | Answers | Right | Acceptable | Unacceptable |
|---|---|---|---|---|
| Search | 11,000 | 86.6% | 8.2% | **5.2%** |
| GPT 6.2 Sol | 11,000 | 73.9% | 9.3% | **16.8%** |
| Gemini 4 Hydrogen | 11,000 | 67.3% | 9.9% | **22.8%** |

### When the answer was an agent

| System | Agents returned | Right | Acceptable | Unacceptable |
|---|---|---|---|---|
| Search | 4,623 | 93.0% | 2.9% | **4.1%** |
| GPT 6.2 Sol | 7,758 | 64.8% | 11.7% | **23.5%** |
| Gemini 4 Hydrogen | 7,842 | 59.6% | 11.0% | **29.4%** |

The models returned an agent more often than search did: GPT 6.2 Sol for 70.5% of the requests and Gemini 4 Hydrogen for 71.3%, against 42.0% for search.

### When the answer was None

| System | None answers | Right | Acceptable | Unacceptable |
|---|---|---|---|---|
| Search | 6,377 | 82.0% | 12.0% | **6.0%** |
| GPT 6.2 Sol | 3,242 | 95.6% | 3.6% | **0.8%** |
| Gemini 4 Hydrogen | 3,158 | 86.5% | 7.1% | **6.4%** |

When search answered None, 94.0% of those answers were right or acceptable. For GPT 6.2 Sol it was 99.2%, and for Gemini 4 Hydrogen it was 93.6%.

An unacceptable None means that the judge found another system's agent right or acceptable for that request.

### By catalog

For each catalog, the table gives the share of unacceptable answers in three ways: out of the agents that the system returned, out of its None answers, and out of all 1,000 answers.

| Catalog | Agents | Requests | Search returned an agent | Unacceptable | Search | GPT 6.2 Sol | Gemini 4 Hydrogen |
|---|---|---|---|---|---|---|---|
| Campus | 50 | 1,000 | 46.7% | Agents | 0.4% | 16.2% | 19.1% |
|  |  |  |  | None answers | 12.6% | 6.8% | 7.3% |
|  |  |  |  | All answers | 6.9% | 15.5% | 18.6% |
| Clinic | 50 | 1,000 | 44.1% | Agents | 0.5% | 13.2% | 18.1% |
|  |  |  |  | None answers | 24.0% | 0.9% | 0.0% |
|  |  |  |  | All answers | 13.6% | 10.5% | 16.1% |
| Large corporation | 100 | 1,000 | 30.2% | Agents | 0.3% | 21.5% | 23.0% |
|  |  |  |  | None answers | 0.6% | 0.5% | 0.4% |
|  |  |  |  | All answers | 0.5% | 17.1% | 17.2% |
| Retailer 100 | 100 | 1,000 | 39.8% | Agents | 12.3% | 27.3% | 31.2% |
|  |  |  |  | None answers | 0.8% | 0.2% | 0.6% |
|  |  |  |  | All answers | 5.4% | 13.9% | 16.3% |
| Hospital group | 100 | 1,000 | 46.0% | Agents | 10.2% | 33.5% | 30.4% |
|  |  |  |  | None answers | 0.6% | 0.0% | 0.5% |
|  |  |  |  | All answers | 5.0% | 22.6% | 19.5% |
| Software company | 100 | 1,000 | 26.8% | Agents | 3.4% | 19.5% | 33.2% |
|  |  |  |  | None answers | 0.5% | 0.0% | 0.0% |
|  |  |  |  | All answers | 1.3% | 10.0% | 18.3% |
| Supply chain | 100 | 1,000 | 21.0% | Agents | 1.4% | 53.2% | 56.4% |
|  |  |  |  | None answers | 1.6% | 0.6% | 0.0% |
|  |  |  |  | All answers | 1.6% | 28.3% | 32.8% |
| State human services | 100 | 1,000 | 51.6% | Agents | 3.7% | 17.6% | 34.1% |
|  |  |  |  | None answers | 10.3% | 0.4% | 1.9% |
|  |  |  |  | All answers | 6.9% | 12.7% | 28.9% |
| Retailer 500 | 500 | 1,000 | 56.9% | Agents | 3.7% | 22.0% | 35.3% |
|  |  |  |  | None answers | 0.7% | 0.4% | 0.0% |
|  |  |  |  | All answers | 2.4% | 16.7% | 33.4% |
| Retailer 1,000 | 1,000 | 1,000 | 58.4% | Agents | 4.6% | 15.3% | 31.4% |
|  |  |  |  | None answers | 1.9% | 0.0% | 0.0% |
|  |  |  |  | All answers | 3.5% | 10.9% | 27.8% |
| General internet assistant | 10,000 | 1,000 | 40.8% | Agents | 2.2% | 30.0% | 8.8% |
|  |  |  |  | None answers | 15.2% | 9.2% | 27.2% |
|  |  |  |  | All answers | 9.9% | 27.0% | 21.7% |
| **All eleven catalogs** |  | **11,000** | **42.0%** | Agents | **4.1%** | **23.5%** | **29.4%** |
|  |  |  |  | None answers | **6.0%** | **0.8%** | **6.4%** |
|  |  |  |  | All answers | **5.2%** | **16.8%** | **22.8%** |

### Why search answers None more often than the models

We have a strict rule for descriptions: every action that an agent takes, such as a search, a read, an update or a report, must be stated explicitly. Some agents only read data and some can change it, and search does not assume either when it matches a request.

LLMs are trained to match less strictly, so the models return an agent for some requests where search answers None. The judge is also an LLM, and it marks some of those agents as the right answer.

In practice, when descriptions cover every action of an agent, there will be far fewer misses than the numbers above show.

### Speed

We timed 100 requests on each of nine catalogs, one at a time, from our office network on the East Coast of the United States.

| Catalog | Agents | Median | 95th percentile | Slowest |
|---|---|---|---|---|
| Campus | 50 | 360 ms | 485 ms | 555 ms |
| Clinic | 50 | 339 ms | 437 ms | 541 ms |
| Large corporation | 100 | 346 ms | 487 ms | 559 ms |
| Retailer 100 | 100 | 339 ms | 416 ms | 478 ms |
| Software company | 100 | 335 ms | 493 ms | 573 ms |
| Supply chain | 100 | 340 ms | 462 ms | 525 ms |
| Retailer 500 | 500 | 370 ms | 480 ms | 528 ms |
| Retailer 1,000 | 1,000 | 373 ms | 473 ms | 509 ms |
| General internet assistant | 10,000 | 493 ms | 639 ms | 682 ms |

With up to 1,000 agents, a typical search takes about 0.35 seconds. With 10,000 agents it takes about 0.5 seconds, and every one of the 100 requests took less than 0.7 seconds.

## Test data

Download searchtests.zip (2 MB) to check the results or to repeat the test. It contains:

- One file for each catalog, with the title and description of every agent, the 1,000 requests, the answer that each system gave for each request, and the judge's mark and reason for each answer.
- The prompt given to both models.
- The rules and the instructions given to the judges.
- A script that rebuilds the results tables from the catalog files.
- A README that describes the files and the steps of the test.

Search gives the same answer every time it gets the same request against the same catalog. The models do not. Given the same catalog and the same requests again, a model changes its answer for a noticeable share of the requests, even at temperature 0, and most of those changes are between an agent and None.

So if you repeat the test, expect the models' figures for a catalog to differ from the ones here, and the figures for search to stay the same.

## Other languages

We tested whether search gives the same answer when a request is asked in another language. We ran this test before search could answer None. In it, search and both models named an agent for every request, and the measure was the share of requests where the agent from search was as good as or better than the agents from both models.

- We took the 1,000 English requests for the Large corporation catalog. OpenAI's GPT 6.1 Terra translated each one into Spanish, German, French, Simplified Chinese and Japanese.
- The catalog stayed in English. We ran each translated request through the version of search that we used for that test, and compared the agent that search returned with the agent that it had returned for the English request in that test.
- Where search returned a different agent for a translated request, Claude Fable 5.2 judged that agent against the agents that the two models named for the English request. The judging was blind and followed written rules. The judge read the English request.

| Request language | Requests | Same agent as for the English request | Answer as good as or better than both models' answers |
|---|---|---|---|
| English | 1,000 |  | 93.5% |
| Spanish | 1,000 | 84.3% | 90.7% |
| German | 1,000 | 85.5% | 90.2% |
| French | 1,000 | 84.6% | 89.5% |
| Simplified Chinese | 1,000 | 82.9% | 90.2% |
| Japanese | 1,000 | 82.9% | 89.4% |
| **All five translations** | **5,000** | **84.0%** | **90.0%** |

The English row is the result for the English requests in that test.

> NOTE, NOT ON THE PAGE. 2026-12-19 (Ram): the page was redone from content/search_testing_llm.md, the tests of search against two frontier models (GPT 6.2 Sol and Gemini 4 Hydrogen read the catalog; Claude Opus 5.5 judges; GPT 5.2 wrote the requests; Gemini Decision checked them). His instructions: the headline is the two numbers over all eleven catalogs; latency stays (the search method did not change); the cost and response-time sections are removed (that argument goes elsewhere); everything not in the new file is dropped except Other languages and Speed. The two headline figures are not in the file: "more than 99%" and "89%" are bounds worked out from its tables (99.5 to 99.6%, and 89.2 to 89.3%); exact figures are to come from Ram. The page before this change is saved at /private/tmp/claude-501/s/649716813935/scratchpad/search-quality_before_2026-12-19.html; older data is in content/search_tests2.md.

> NOTE, NOT ON THE PAGE. 2026-12-19 (Ram, edits in this file): new lead; headline figures 99.6% and 89.2% (his); "says there is no match" replaces "returns no agent" in the two numbers and the table headers; removed the Scale bullet and section, the Gemini Decision paragraph and the two bullets on how answers count as wrong; new sentences on the catalogs, on requests that match no agent, and on what Opus reported.

> NOTE, NOT ON THE PAGE. 2026-12-19 (Ram): totals are over all eleven catalogs, from the updated content/search_testing_llm.md (all 11,000: 99.6% / 89.2%; consensus 7,973: 99.9% / 91.8%; non-consensus 3,027: 97.5% / 84.7%). The ten-catalog totals are no longer reported.

> NOTE, NOT ON THE PAGE. 2026-12-19 (Ram): order is Summary, Catalogs, Methodology, Results, Other languages. Speed sits inside Results (my placement; he did not name it).
>
> NOTE, NOT ON THE PAGE. 2026-12-26 (Ram): redone from content/search_testing_agent_or_none.md. Search answers with an agent or None; marks are right, acceptable, unacceptable. Other languages kept as is by Ram's choice, with wording that says it is the earlier test.
>
> NOTE, NOT ON THE PAGE. 2026-12-26 (Ram): "Truthfulness = credibility": the page says explicitly where GPT 6.2 Sol did better (Clinic catalog, None answers), then the latency and cost point and that search keeps improving.
>
> NOTE, NOT ON THE PAGE. 2026-12-26 (Ram, edits in this file): lead says the three marks and that an answer all three gave counts as right; summary without the sentence on GPT 6.2 Sol (the section "Where a model did better" stays); heading "Necessary conditions for an agent to be considered a match"; number of judging sessions removed; Gemini cost note; single call "for economic reasons"; closing line on improving search.
>
> NOTE, NOT ON THE PAGE. 2026-12-26 (Ram): "right" everywhere, never "agreed"; an answer all three systems gave counts as right.
>
> NOTE, NOT ON THE PAGE. 2026-12-26 (Ram): this page is the authority for every search figure on the site. The home page none box figures (94.2%, 99.2%, 93.1%) are stated under the None table for that reason.
>
> NOTE, NOT ON THE PAGE. 2026-12-27 (Ram, edited here): two tables added, "By catalog: unacceptable agents" and "By catalog: unacceptable None answers", with the figures from content/search_testing_agent_or_none.md. "Where a model did better" is his text with grammar fixes: the Clinic point and the closing line "We are constantly improving search…" are removed, and the None point now says why search answers None more often.
>
> NOTE, NOT ON THE PAGE. 2026-12-27 (Ram): the two tables added earlier the same day, "By catalog: unacceptable agents" and "By catalog: unacceptable None answers", were merged into the one "By catalog" table. No absolute numbers. Each catalog has three rows in the unacceptable columns: Agent, None, All answers. In this file the catalog cells are blank on the second and third row of a catalog; on the page each spans three rows.
>
> NOTE, NOT ON THE PAGE. 2026-12-27 (Ram, written here): "Where a model did better" is replaced with "Why search answers None more often than the models". The three paragraphs are his, with grammar fixes. He does not want the numbers repeated in the text; the table has them.
>
> NOTE, NOT ON THE PAGE. 2026-12-27 (Ram): the by-catalog table has one header row. The column that names the three rows is headed "Unacceptable" and its rows are "Agents", "None answers" and "All answers"; the "Answer" heading and the group heading over the three systems are gone.

> NOTE, NOT ON THE PAGE. 2026-12-31 (Ram): Large corporation, Supply chain, Retailer 500 and Retailer 1,000 were run again on descriptions lengthened to at least 100 characters, and every figure in Summary, The judging and Results (except Speed) was recomputed from the new searchtests files. The two paragraphs on repeating the test under Test data replace the one sentence that was there; they do not mention the second run (Ram: of no concern to users). The home page boxes that quote this page (95.7%, 94.2%, 99.2%, 93.1%) are now 95.9%, 94.0%, 99.2%, 93.6% here and have not been changed on the home page. searchtests.zip must be rebuilt.
