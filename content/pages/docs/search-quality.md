# Search quality

This page describes how we tested search and what we found. We built eleven catalogs of 50 to 10,000 agents, each representing a different kind of organization, and ran 1,000 requests against each one. For every request, search and two frontier models, OpenAI's GPT 6.2 Sol and Google's Gemini 4 Hydrogen, each named one agent. The models read every agent in the catalog before answering. Where the three answers differed, Anthropic's Claude Fable 5.2 ranked them without knowing which system had given which answer.

## Summary

- **Quality.** Search's answer was as good as or better than both models' answers for 92.5% of the 11,000 requests. By the same measure, GPT 6.2 Sol scored 89.2% and Gemini 4 Hydrogen scored 86.9%.
- **Speed.** A typical search takes about 0.35 seconds with up to 1,000 agents, and about 0.5 seconds with 10,000.
- **Test data.** Every catalog, request, answer and judge's ranking is in searchtests.zip, so you can check the results or repeat the test.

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

Because the writer never saw the catalog, the requests do not borrow wording from the descriptions.

### The three answers

For every request, three systems each named one agent:

- **OpenAI's GPT 6.2 Sol** read every title and description in the catalog and named the one agent that best fits the request.
- **Google's Gemini 4 Hydrogen**, with thinking set to low, did the same.
- **Tactet search** returned one agent.

Each system had to name an agent for every request, including the requests that no agent in the catalog handles. Each model received the whole catalog and all 1,000 requests for that catalog in a single call.

### The judging

For 6,940 of the 11,000 requests, all three systems named the same agent. These requests were not judged, because there is nothing to compare. For them, search counts as being as good as both models.

Every other request was judged. That was 4,060 requests, with 8,880 different answers between them.

- The judges were 32 separate sessions of Anthropic's Claude Fable 5.2.
- For each request, a judge read the request and the title and description of each different agent that was named.
- The agents were labeled A, B and C in random order. The judge was not told which system had named which agent.
- Every answer was judged in the same way, whether it came from search or from a model.
- The judge ranked the agents named for a request against each other: 1 for the best, with the same rank for agents that are equally good. It recorded a one-sentence reason for each rank.

The judges followed written rules, which were fixed before any judging began. The two sets of rules follow in full.

### When an agent fits a request

1. **Subject.** If the description covers the subject of the request, the agent fits, whatever action the request asks for.
2. **Broader and narrower terms.** A broader term in the description covers a narrower term in the request. A narrower term in the description does not cover a broader term in the request.
3. **Wholes and parts.** A whole in the description covers a part of it in the request. A part in the description does not cover the whole in the request.
4. **Synonyms and acronyms.** These match in both directions.
5. **Part of the request.** An agent that does part of the request fits. The exception is a request for two things where the second depends on the first: an agent that does only the second does not fit. For "Get my past income and organize it into a table", an agent that only organizes data into a table does not fit.
6. **Exclusions.** If the description says that the agent does not do an action, the agent does not fit a request for that action. The exclusion covers only the action it names. Take an agent that "issues refunds; does not issue store credit". It does not fit "Give me store credit for order 8812". It does fit "Explain how store credit works".

### Which answer is better

1. An agent that fits the request is better than an agent that does not.
2. When both agents fit, the agent whose description says it does the thing asked is better.
3. When both agents fit, an agent whose description names the exact thing is better than an agent that covers it only under a wider word.
4. When neither agent fits, the agent whose description is nearer to the subject of the request is better. If there is no clear difference, the two are equal.
5. The judge decides from the words in the descriptions, not from a guess about which department would normally own the request.

### What we report

For each request, we compare each system's answer with the answers from the other two systems. An answer is **as good or better** than another answer when it is the same agent, or when the judge did not rank it below the other answer.

For each system, we report the share of requests where its answer was as good as or better than both of the other answers.

## Results

### Quality

[table header: the three percentage columns sit under one heading, "Answer as good as or better than both other answers"]

| Catalog | Agents | Requests | Search | GPT 6.2 Sol | Gemini 4 Hydrogen |
|---|---|---|---|---|---|
| Campus | 50 | 1,000 | 95.8% | 90.4% | 92.4% |
| Clinic | 50 | 1,000 | 97.3% | 89.3% | 91.0% |
| Large corporation | 100 | 1,000 | 93.5% | 88.0% | 86.7% |
| Retailer 100 | 100 | 1,000 | 95.4% | 93.5% | 90.8% |
| Hospital group | 100 | 1,000 | 94.0% | 93.5% | 89.5% |
| Software company | 100 | 1,000 | 90.3% | 89.3% | 84.1% |
| Supply chain | 100 | 1,000 | 88.7% | 91.1% | 87.0% |
| State human services | 100 | 1,000 | 91.8% | 86.5% | 84.6% |
| Retailer 500 | 500 | 1,000 | 92.7% | 91.6% | 91.7% |
| Retailer 1,000 | 1,000 | 1,000 | 93.0% | 91.7% | 89.8% |
| **Ten catalogs, up to 1,000 agents** |  | **10,000** | **93.2%** | **90.5%** | **88.8%** |
| General internet assistant | 10,000 | 1,000 | 84.8% | 76.5% | 68.4% |
| **All eleven catalogs** |  | **11,000** | **92.5%** | **89.2%** | **86.9%** |

Every system had to name an agent for every request. An answer can therefore be as good as the others when none of them fits the request.

### Speed

We timed 100 requests on each of nine catalogs, one at a time, from our office network on the East Coast of the United States.

| Catalog | Agents | Median | 95th percentile | Slowest |
|---|---|---|---|---|
| Campus | 50 | 360 ms | 485 ms | 555 ms |
| Clinic | 50 | 339 ms | 437 ms | 541 ms |
| Retailer 100 | 100 | 339 ms | 416 ms | 478 ms |
| Supply chain | 100 | 340 ms | 462 ms | 525 ms |
| Large corporation | 100 | 346 ms | 487 ms | 559 ms |
| Software company | 100 | 335 ms | 493 ms | 573 ms |
| Retailer 500 | 500 | 370 ms | 480 ms | 528 ms |
| Retailer 1,000 | 1,000 | 373 ms | 473 ms | 509 ms |
| General internet assistant | 10,000 | 493 ms | 639 ms | 682 ms |

With up to 1,000 agents, a typical search takes about 0.35 seconds. With 10,000 agents it takes about 0.5 seconds, and every one of the 100 requests took less than 0.7 seconds.

## Test data

Download searchtests.zip (2 MB) to check the results or to repeat the test. It contains:

- One file for each catalog, with the title and description of every agent, the 1,000 requests, the agent that each system named for each request, and the judge's rank and reason for each answer.
- The prompt given to both models.
- The rules and the instructions given to the judges.
- A script that rebuilds the quality table from the catalog files.
- A README that describes the files and the steps of the test.

The models do not repeat themselves exactly, so a rerun does not give the same answer for every request.

[link: "searchtests.zip", here and in the summary, downloads docs/search/searchtests.zip]

## Other languages

We tested whether search gives the same answer when a request is asked in another language.

- We took the 1,000 English requests for the Large corporation catalog. OpenAI's GPT 6.1 Terra translated each one into Spanish, German, French, Simplified Chinese and Japanese.
- The catalog stayed in English. We sent each translated request to search, and compared the agent that search returned with the agent that it returned for the English request.
- Search returns the same agent every time it receives the same request, so any difference comes from the language of the request.
- Where search returned a different agent for a translated request, Claude Fable 5.2 judged that agent against the agents that the two models named for the English request. The judging was blind and followed the same rules as above. The judge read the English request.

| Request language | Requests | Same agent as for the English request | Answer as good as or better than both models' answers |
|---|---|---|---|
| English | 1,000 |  | 93.5% |
| Spanish | 1,000 | 84.3% | 90.7% |
| German | 1,000 | 85.5% | 90.2% |
| French | 1,000 | 84.6% | 89.5% |
| Simplified Chinese | 1,000 | 82.9% | 90.2% |
| Japanese | 1,000 | 82.9% | 89.4% |
| **All five translations** | **5,000** | **84.0%** | **90.0%** |

The English row is the Large corporation row of the quality table.

> NOTE, NOT ON THE PAGE. 2026-12-19 (Ram): the page was redone from content/search_testing_llm.md, the tests of search against two frontier models (GPT 6.2 Sol and Gemini 4 Hydrogen read the catalog; Claude Opus 5.5 judges; GPT 5.2 wrote the requests; Gemini Decision checked them). His instructions: the headline is the two numbers over all eleven catalogs; latency stays (the search method did not change); the cost and response-time sections are removed (that argument goes elsewhere); everything not in the new file is dropped except Other languages and Speed. The two headline figures are not in the file: "more than 99%" and "89%" are bounds worked out from its tables (99.5 to 99.6%, and 89.2 to 89.3%); exact figures are to come from Ram. The page before this change is saved at /private/tmp/claude-501/s/649716813935/scratchpad/search-quality_before_2026-12-19.html; older data is in content/search_tests2.md.

> NOTE, NOT ON THE PAGE. 2026-12-19 (Ram, edits in this file): new lead; headline figures 99.6% and 89.2% (his); "says there is no match" replaces "returns no agent" in the two numbers and the table headers; removed the Scale bullet and section, the Gemini Decision paragraph and the two bullets on how answers count as wrong; new sentences on the catalogs, on requests that match no agent, and on what Opus reported.

> NOTE, NOT ON THE PAGE. 2026-12-19 (Ram): totals are over all eleven catalogs, from the updated content/search_testing_llm.md (all 11,000: 99.6% / 89.2%; consensus 7,973: 99.9% / 91.8%; non-consensus 3,027: 97.5% / 84.7%). The ten-catalog totals are no longer reported.

> NOTE, NOT ON THE PAGE. 2026-12-19 (Ram): order is Summary, Catalogs, Methodology, Results, Other languages. Speed sits inside Results (my placement; he did not name it).
