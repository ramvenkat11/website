# Search quality

This page describes how we tested search and what we found. We built eleven catalogs of 50 to 10,000 agents, each representing a different kind of organization, and ran 1,000 requests against each one. We gave the same requests to two frontier models, OpenAI's GPT 6.2 Sol and Google's Gemini 4 Hydrogen, which read every agent in the catalog before answering. Where search and the models differed, Anthropic's Claude Opus 5.5 reviewed the result as the judge. The figures are as of December 19, 2026, and come from the search that runs in production today.

## Summary

- **Quality.** When search returns an agent, the agent is right for 99.6% of requests. When search says there is no match, it is right for 89.2% of requests.
- **Speed.** A typical search takes about 0.35 seconds with up to 1,000 agents, and about 0.5 seconds with 10,000.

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

Each catalog has 1,000 requests. OpenAI's GPT 5.2 wrote them without seeing any agent. It was given only the one line in the "What it represents" column. It listed the kinds of people who would use an assistant there, such as a store manager or a caseworker, and wrote requests for each of them in their own words.

Because the writer never saw the catalog, the requests do not borrow wording from the descriptions. This is also why a significant number of requests do not match any agent.

### The comparison

For every request, three answers were compared:

- **OpenAI's GPT 6.2 Sol** read every title and description in the catalog and named the one agent that fits the request, or answered that no agent fits.
- **Google's Gemini 4 Hydrogen** did the same.
- **Tactet search** returned a single matching agent or said there is no matching agent.

Where the two models gave the same answer, we call the request a **consensus** request. Where they gave different answers, it is a **non-consensus** request.

A third model, Anthropic's Claude Opus 5.5, analyzed in depth every search result that differed from the models' answer. It read the request and the title and description of the agents that GPT and Gemini picked. It then reported whether the agent that search picked was as good as or better than what both models picked, or what one of them picked.

### What we report

For every request, search returned an agent or said there is no match. We report two numbers:

- **Right when search returns an agent**: of the requests where search returned an agent, the share where that agent was right.
- **Right when search says there is no match**: of the requests where search said there is no match, the share where that was right.

## Results

### All requests

| Catalog | Agents | Requests | Right when search returns an agent | Right when search says there is no match |
|---|---|---|---|---|
| Campus | 50 | 1,000 | 99.7% | 91.5% |
| Clinic | 50 | 1,000 | 100.0% | 89.2% |
| Large corporation | 100 | 1,000 | 98.3% | 94.6% |
| Retailer 100 | 100 | 1,000 | 99.3% | 93.7% |
| Hospital group | 100 | 1,000 | 100.0% | 91.3% |
| Software company | 100 | 1,000 | 100.0% | 95.9% |
| Supply chain | 100 | 1,000 | 100.0% | 95.4% |
| State human services | 100 | 1,000 | 100.0% | 79.1% |
| Retailer 500 | 500 | 1,000 | 99.3% | 85.4% |
| Retailer 1,000 | 1,000 | 1,000 | 100.0% | 79.1% |
| General internet assistant | 10,000 | 1,000 | 99.0% | 80.0% |
| **All eleven catalogs** |  | **11,000** | **99.6%** | **89.2%** |

### Consensus requests

| Catalog | Agents | Requests | Right when search returns an agent | Right when search says there is no match |
|---|---|---|---|---|
| Campus | 50 | 876 | 99.8% | 94.1% |
| Clinic | 50 | 793 | 100.0% | 89.3% |
| Large corporation | 100 | 774 | 100.0% | 98.3% |
| Retailer 100 | 100 | 810 | 100.0% | 97.1% |
| Hospital group | 100 | 803 | 100.0% | 93.4% |
| Software company | 100 | 761 | 100.0% | 97.4% |
| Supply chain | 100 | 646 | 100.0% | 96.9% |
| State human services | 100 | 725 | 100.0% | 85.4% |
| Retailer 500 | 500 | 801 | 99.7% | 88.5% |
| Retailer 1,000 | 1,000 | 655 | 100.0% | 72.6% |
| General internet assistant | 10,000 | 329 | 99.6% | 56.6% |
| **All eleven catalogs** |  | **7,973** | **99.9%** | **91.8%** |

### Non-consensus requests

| Catalog | Agents | Requests | Right when search returns an agent | Right when search says there is no match |
|---|---|---|---|---|
| Campus | 50 | 124 | 97.4% | 82.4% |
| Clinic | 50 | 207 | 100.0% | 89.0% |
| Large corporation | 100 | 226 | 85.4% | 86.0% |
| Retailer 100 | 100 | 190 | 92.6% | 82.2% |
| Hospital group | 100 | 197 | 100.0% | 85.6% |
| Software company | 100 | 239 | 100.0% | 92.0% |
| Supply chain | 100 | 354 | 100.0% | 93.6% |
| State human services | 100 | 275 | 100.0% | 67.8% |
| Retailer 500 | 500 | 199 | 96.2% | 76.7% |
| Retailer 1,000 | 1,000 | 345 | 100.0% | 83.7% |
| General internet assistant | 10,000 | 671 | 98.4% | 84.8% |
| **All eleven catalogs** |  | **3,027** | **97.5%** | **84.7%** |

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

## Other languages

We translated the Large corporation catalog into Spanish, German, French, Chinese and Japanese: every agent's title and description, and 1,000 requests, each written for one agent. We searched each catalog with requests in its own language, and across languages in both directions. A result is right when search returned the agent the request was written for, or another agent that the judge found able to handle the request.

With the catalog and the requests in the same language, search was right for 96.5% to 97.5% of the requests in the five languages, against 97.3% in English. Across languages it was right for 93.0% to 96.2%, with one exception: a Spanish or German catalog asked in English was right for about 89%, because search returned no agent for about 10% of those requests. An English catalog asked in Spanish or German was right for 95.2%. We also sent each catalog 41 requests that no agent handles, and search returned no agent for all of them but one.

> NOTE, NOT ON THE PAGE. 2026-12-19 (Ram): the page was redone from content/search_testing_llm.md, the tests of search against two frontier models (GPT 6.2 Sol and Gemini 4 Hydrogen read the catalog; Claude Opus 5.5 judges; GPT 5.2 wrote the requests; Gemini Decision checked them). His instructions: the headline is the two numbers over all eleven catalogs; latency stays (the search method did not change); the cost and response-time sections are removed (that argument goes elsewhere); everything not in the new file is dropped except Other languages and Speed. The two headline figures are not in the file: "more than 99%" and "89%" are bounds worked out from its tables (99.5 to 99.6%, and 89.2 to 89.3%); exact figures are to come from Ram. The page before this change is saved at /private/tmp/claude-501/s/649716813935/scratchpad/search-quality_before_2026-12-19.html; older data is in content/search_tests2.md.

> NOTE, NOT ON THE PAGE. 2026-12-19 (Ram, edits in this file): new lead; headline figures 99.6% and 89.2% (his); "says there is no match" replaces "returns no agent" in the two numbers and the table headers; removed the Scale bullet and section, the Gemini Decision paragraph and the two bullets on how answers count as wrong; new sentences on the catalogs, on requests that match no agent, and on what Opus reported.

> NOTE, NOT ON THE PAGE. 2026-12-19 (Ram): totals are over all eleven catalogs, from the updated content/search_testing_llm.md (all 11,000: 99.6% / 89.2%; consensus 7,973: 99.9% / 91.8%; non-consensus 3,027: 97.5% / 84.7%). The ten-catalog totals are no longer reported.

> NOTE, NOT ON THE PAGE. 2026-12-19 (Ram): order is Summary, Catalogs, Methodology, Results, Other languages. Speed sits inside Results (my placement; he did not name it).
